#!/usr/bin/env python3
"""Recoge la entrega de un clon, la integra en la rama del programa y la congela.

Uso:
  python3 congelar.py --fase <2|3|4|5> --rol <Lk> --clon <ruta> [--repo <ruta>]
                      [--sin-veredicto] [--push]

Pasos (se corta en el primer error, sin tocar nada después):
  1. El repo de la coordinadora está en la rama del programa (inv/prog-01) y sin
     cambios versionados pendientes.
  2. La tarea está en `verificando` y su verificación cruzada tiene
     veredicto = "aprobado" (salvo --sin-veredicto).
  3. verificar_investigacion.py pasa sobre el clon.
  4. `git fetch <clon> inv/<prog>/fase<N>-<rol>` (a FETCH_HEAD, sin crear ramas: una
     rama inv/<prog>/... no puede convivir con la rama inv/<prog>); se comprueba
     de nuevo, en este repo, que la entrega desciende del tag de la fase anterior
     y sólo cambia la carpeta del rol.
  5. Tag anotado inv/<prog>/<rol>-independiente (fase 2; revision, dictamen, final
     en las fases 3, 4, 5) sobre el commit del investigador.
  6. `git merge --no-ff` de ese commit.
  7. estado.toml: tarea -> congelado (commit y tag), verificación -> cerrado;
     se regenera CHECKPOINT.md y se commitea.
  8. Si ya están todos los roles de la fase: escribe
     verificacion/MANIFEST_FASE<N>.sha256, lo commitea y crea el tag
     inv/<prog>-fase<N>-congelada (base de la fase siguiente).

Con --push empuja la rama y los tags, pero sólo cuando la fase quedó completa:
mientras falte algún informe de la fase 2, nada de ella sale a GitHub (un clon
de otro investigador podría traerlo con un fetch explícito).
"""

from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import comun as C  # noqa: E402
import estado as E  # noqa: E402
import verificar_investigacion as V  # noqa: E402


class Error(Exception):
    pass


def existe_ref(repo: Path, ref: str) -> str | None:
    p = subprocess.run(["git", "-C", str(repo), "rev-parse", "--verify", "-q", ref + "^{commit}"],
                       capture_output=True, text=True)
    return p.stdout.strip() if p.returncode == 0 else None


def congelar(fase: int, rol: str, clon: Path, repo: Path, sin_veredicto=False, push=False) -> list[str]:
    log: list[str] = []
    ruta_estado = repo / C.CARPETA / "estado.toml"
    estado = C.cargar_estado(ruta_estado)
    prog = estado["programa"]["id"]
    rama_int = estado["programa"]["rama"]

    # 1. Repo de la coordinadora
    actual = C.git(repo, "symbolic-ref", "-q", "--short", "HEAD", ok=(0, 1)).strip()
    if actual != rama_int:
        raise Error(f"el repo está en {actual or 'un commit suelto'}, no en {rama_int}")
    sucio = [x for x in C.git_lista_z(repo, "status", "--porcelain=v1", "-z", "--untracked-files=no") if x]
    if sucio:
        raise Error("el repo tiene cambios sin commit: " + ", ".join(s[3:] for s in sucio))

    # 2. Tarea y verificación cruzada
    tareas = [t for t in estado["tarea"] if t["fase"] == fase and t["rol"] == rol and not C.es_verificacion(t)]
    if len(tareas) != 1:
        raise Error(f"no hay una única tarea de fase {fase} y rol {rol} en estado.toml")
    t = tareas[0]
    verifs = [v for v in estado["tarea"] if t["id"] in C.objetivos_verificacion(v) and v["tipo"] == "verificacion"]
    tag_r = C.tag_rol(prog, rol, fase)
    ya_tag = existe_ref(repo, f"refs/tags/{tag_r}")
    if t["estado"] != "verificando" and not (t["estado"] == "congelado" and ya_tag):
        raise Error(f"{t['id']} está en `{t['estado']}`; se congela desde `verificando`")
    if not sin_veredicto:
        for v in verifs:
            if len(C.objetivos_verificacion(v)) > 1 and v.get("sin_rondas"):
                if (v["estado"] not in {"entregado", "cerrado"} or
                        v.get("veredicto") not in {"aprobado", "observaciones"} or
                        not (repo / v["salida"]).is_file()):
                    raise Error(f"falta la auditoría consolidada {v['id']} con su veredicto")
                continue
            if v.get("veredicto") != "aprobado":
                raise Error(f"la verificación {v['id']} no tiene veredicto = \"aprobado\" "
                            f"(tiene {v.get('veredicto')!r}); usar --sin-veredicto para saltearlo")

    # 3. Verificación mecánica sobre el clon
    inf = V.verificar(fase, rol, clon)
    log.append(inf.texto())
    if inf.errores:
        raise Error("verificar_investigacion.py rechazó la entrega")

    # 4. Fetch y comprobación en este repo
    rama = C.rama_trabajo(prog, fase, rol)
    sha = C.git(clon, "rev-parse", f"refs/heads/{rama}").strip()
    C.git(repo, "fetch", "--quiet", "--no-tags", str(Path(clon).resolve()), f"refs/heads/{rama}")
    if C.git(repo, "rev-parse", "FETCH_HEAD").strip() != sha:
        raise Error("FETCH_HEAD no coincide con la rama del clon")
    tag_base = C.tag_fase(prog, fase - 1)
    base = existe_ref(repo, f"refs/tags/{tag_base}")
    if not base:
        raise Error(f"no existe el tag {tag_base} en este repo")
    base_clon = C.git(clon, "config", "--get", "inv.base", ok=(0, 1)).strip()
    if base_clon and existe_ref(repo, base_clon) != base:
        b2 = existe_ref(repo, base_clon)
        # Se admite una base posterior (p. ej. inv/<prog>-fase3-base) si desciende del cierre de la fase anterior.
        if not b2 or not C.es_ancestro(repo, base, b2):
            raise Error(f"el clon nació de {base_clon}, no de {tag_base} ({base}) ni de un descendiente")
        base = b2
    if not C.es_ancestro(repo, base, sha):
        raise Error(f"la entrega no desciende de {tag_base}")
    errores = V.problemas_de_rutas(V.rutas_cambiadas(repo, base, sha), fase, rol)
    if errores:
        raise Error("la entrega toca lo que no debe:\n  " + "\n  ".join(errores))
    log.append(f"Entrega {sha[:12]} traída de {clon}")

    # 5. Tag del rol
    if ya_tag:
        if ya_tag != sha:
            raise Error(f"{tag_r} ya existe y apunta a otro commit ({ya_tag[:12]})")
        log.append(f"{tag_r} ya existía")
    else:
        C.git(repo, "tag", "-a", tag_r, sha, "-m", f"{prog}: {rol}, entrega de la fase {fase} congelada")
        log.append(f"Tag {tag_r} -> {sha[:12]}")

    # 6. Merge sin fast-forward
    if C.es_ancestro(repo, sha, "HEAD"):
        log.append("la entrega ya estaba integrada")
    else:
        p = subprocess.run(["git", "-C", str(repo), "merge", "--no-ff", "--no-edit", "-m",
                            f"{prog}: integrar {rol} (fase {fase}, {tag_r})", sha],
                           capture_output=True, text=True)
        if p.returncode != 0:
            subprocess.run(["git", "-C", str(repo), "merge", "--abort"], capture_output=True)
            raise Error("el merge falló y se abortó:\n" + p.stdout + p.stderr)
        log.append(f"Merge --no-ff en {rama_int}")

    # 7. estado.toml y CHECKPOINT.md
    if t["estado"] != "congelado":
        estado = C.cargar_estado(ruta_estado)  # releer: el merge no lo toca, pero por las dudas
        t = C.tarea(estado, t["id"])
        E.marcar(estado, t["id"], "congelado", commit=sha)
        t["tag"] = tag_r
        for v in [v for v in estado["tarea"] if t["id"] in C.objetivos_verificacion(v) and v["tipo"] == "verificacion"]:
            if (v["estado"] in ("entregado", "pendiente", "en_curso") and
                    all(C.tarea(estado, d)["estado"] == "congelado" for d in C.objetivos_verificacion(v))):
                E.marcar(estado, v["id"], "cerrado")
        E.guardar(estado, ruta_estado)
        C.git(repo, "add", str(ruta_estado), str(ruta_estado.parent / "CHECKPOINT.md"))
        C.git(repo, "commit", "--quiet", "--no-verify", "-m", f"{prog}: congelar {t['id']} ({tag_r})")
        log.append(f"estado.toml: {t['id']} congelado")

    # 8. Cierre de la fase
    faltan = [r for r in C.ROLES_FASE[fase] if not existe_ref(repo, f"refs/tags/{C.tag_rol(prog, r, fase)}")]
    tag_f = C.tag_fase(prog, fase)
    completa = not faltan
    if faltan:
        log.append(f"Faltan para cerrar la fase {fase}: {', '.join(faltan)}")
    elif existe_ref(repo, f"refs/tags/{tag_f}"):
        log.append(f"La fase {fase} ya estaba congelada en {tag_f}")
    else:
        for f in range(2, fase):
            e = C.comprobar_manifiesto(repo, f)
            if e:
                raise Error("un manifiesto anterior no coincide:\n  " + "\n  ".join(e))
        m = C.escribir_manifiesto(repo, fase)
        C.git(repo, "add", str(m))
        C.git(repo, "commit", "--quiet", "--no-verify", "-m", f"{prog}: manifiesto de la fase {fase}")
        C.git(repo, "tag", "-a", tag_f, "HEAD", "-m", f"{prog}: fase {fase} congelada")
        log.append(f"MANIFEST_FASE{fase}.sha256 escrito; tag {tag_f}")

    if push:
        if not completa:
            log.append("--push: no se empuja hasta que la fase esté completa")
        else:
            tags = [C.tag_rol(prog, r, fase) for r in C.ROLES_FASE[fase]] + [tag_f]
            C.git(repo, "push", "origin", rama_int, *[f"refs/tags/{x}" for x in tags])
            log.append(f"Empujados {rama_int} y {', '.join(tags)}")
    return log


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--fase", type=int, required=True, choices=[2, 3, 4, 5])
    ap.add_argument("--rol", required=True)
    ap.add_argument("--clon", type=Path, required=True)
    ap.add_argument("--repo", type=Path, help="repo de la coordinadora (por defecto, el de este script)")
    ap.add_argument("--sin-veredicto", action="store_true", help="no exigir verificación cruzada aprobada")
    ap.add_argument("--push", action="store_true")
    a = ap.parse_args(argv)
    repo = a.repo or Path(C.git(C.MAQUINARIA, "rev-parse", "--show-toplevel").strip())
    try:
        for linea in congelar(a.fase, a.rol, a.clon, repo.resolve(), a.sin_veredicto, a.push):
            print(linea)
    except (Error, C.ErrorGit, ValueError, KeyError) as e:
        print(f"ERROR: {e}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
