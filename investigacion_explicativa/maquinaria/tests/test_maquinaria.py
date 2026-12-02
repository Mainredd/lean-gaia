"""Tests de la maquinaria con repositorios git temporales.

Correr desde investigacion_explicativa/maquinaria:  python3 -m unittest -v
"""

from __future__ import annotations

import datetime as dt
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
import unittest
from pathlib import Path

MAQ = Path(__file__).resolve().parents[1]
FIXTURE = MAQ / "tests/fixtures/estado.toml"
sys.path.insert(0, str(MAQ))
import comun as C  # noqa: E402
import motor  # noqa: E402
import verificar_referencias as VR  # noqa: E402

PROG = "prog-01"
TAG_BASE = "inv/prog-01-fase1-base"
_TMP = None


def setUpModule():
    global _TMP
    _TMP = tempfile.mkdtemp(prefix="maq-test-")
    cfg = Path(_TMP) / "gitconfig"
    cfg.write_text("[user]\n\tname = Test\n\temail = test@localhost.invalid\n"
                   "[init]\n\tdefaultBranch = main\n[advice]\n\tdetachedHead = false\n")
    os.environ["GIT_CONFIG_GLOBAL"] = str(cfg)
    os.environ["GIT_CONFIG_NOSYSTEM"] = "1"


def tearDownModule():
    shutil.rmtree(_TMP, ignore_errors=True)


def sh(*args, cwd=None, ok=True) -> subprocess.CompletedProcess:
    p = subprocess.run(list(map(str, args)), cwd=cwd, capture_output=True, text=True)
    if ok and p.returncode != 0:
        raise AssertionError(f"{args} -> {p.returncode}\n{p.stdout}\n{p.stderr}")
    return p


def git(repo, *args, ok=True):
    return sh("git", "-C", repo, *args, ok=ok)


def py(script, *args, cwd=None, ok=False):
    return sh(sys.executable, script, *args, cwd=cwd, ok=ok)


def crear_origen(dirbase: Path) -> tuple[Path, Path]:
    """Repo de trabajo (rama inv/prog-01, tag base) y un origen bare con lo mismo."""
    trabajo = dirbase / "coordinadora"
    trabajo.mkdir()
    git(trabajo, "init", "-q", "-b", "main")
    (trabajo / "AGENTS.md").write_text("ciclo lean\n")
    (trabajo / "LeanGaia").mkdir()
    (trabajo / "LeanGaia" / "A.lean").write_text("-- lean\n")
    (trabajo / "fuentes").mkdir()
    (trabajo / "fuentes" / "libro.pdf").write_bytes(b"%PDF-1.4 prueba")
    git(trabajo, "add", "-A")
    git(trabajo, "commit", "-q", "-m", "main")
    git(trabajo, "switch", "-q", "-c", "inv/prog-01")
    inv = trabajo / C.CARPETA
    shutil.copytree(MAQ, inv / "maquinaria", ignore=shutil.ignore_patterns("__pycache__", "*.pyc"))
    (inv / "verificacion").mkdir()
    for rol in C.ROLES_FASE[2]:
        carpeta = trabajo / C.carpeta_rol(rol)
        carpeta.mkdir()
        for nombre in ("CLAIMS.toml", "REFERENCIAS.toml", "PROTOCOLO.md", "FUENTES.md",
                       "INFORME_INDEPENDIENTE.md", *C.ARCHIVOS_FASE3):
            (carpeta / nombre).touch()
        (carpeta / "CHECKPOINT.toml").write_text(
            'fase = 2\nestado = "en_progreso"\nbloques_completos = []\nbloque_actual = ""\npendientes = []\n')
    ruta_estado = inv / "estado.toml"
    est = C.leer_toml(FIXTURE)
    est["programa"]["compuerta"] = ""
    est["rutas"]["clones"] = str(dirbase / "clones")
    C.escribir_estado(est, ruta_estado)
    git(trabajo, "add", "-A")
    git(trabajo, "commit", "-q", "-m", "fase 1")
    git(trabajo, "tag", "-a", TAG_BASE, "-m", "base")
    origen = dirbase / "origen.git"
    git(dirbase, "clone", "-q", "--bare", trabajo, origen)
    git(trabajo, "remote", "add", "origin", origen)
    git(trabajo, "push", "-q", "origin", "--tags")
    return trabajo, origen


def crear_espacio(origen: Path, rol: str, destino: Path, fase: int = 2):
    return sh("bash", MAQ / "crear_espacio.sh", rol, destino, "--fase", fase, "--url", f"file://{origen}")


def formato_propuesta():
    criterios = ("Novedad potencial", "Profundidad", "Solidez", "Generalización", "Fertilidad",
                 "Capacidad explicativa", "Capacidad predictiva", "Independencia de GAIA", "Viabilidad")
    return ("\n## Propuestas\n### P1. Ejemplo\n" +
            "".join(f"**{i}. Apartado.** Desarrollo.\n" for i in range(2, 18)) +
            "\n## Evaluación de las propuestas\n| Propuesta | " + " | ".join(criterios) + " |\n" +
            "|---" * 10 + "|\n| P1 |" + " media — caso acotado |" * 9 + "\n")


def escribir_entrega(clon: Path, rol: str, fase: int = 2, completado: bool = True, commit: bool = True):
    """Simula a un investigador con datos de relleno (sin contenido matemático)."""
    c = clon / C.carpeta_rol(rol)
    letra = "R" if fase == 3 else "C"
    nc, nr = C.CLAIMS_FASE[fase], C.REFERENCIAS_FASE[fase]
    ni, nv = C.INFORME_FASE[fase], C.VISTA_FUENTES_FASE[fase]
    (c / nr).write_text(
        '[[referencia]]\nclave = "prueba2024"\nautores = ["Apellido, N."]\n'
        'titulo = "Titulo de prueba"\nanio = 2024\narchivo = "fuentes/libro.pdf"\n'
        'ubicacion = "p. 1"\nverificacion = "verificada"\n')
    dep = '["L1-C01"]' if fase == 3 else "[]"
    (c / nc).write_text(
        f'[[claim]]\nid = "{rol}-{letra}01"\nresumen = "relleno"\nestatus = "establecido"\n'
        f'madurez = "M1"\ndepende_de = []\nseccion = "S1"\nreferencias = ["prueba2024"]\n\n'
        f'[[claim]]\nid = "{rol}-{letra}02"\nresumen = "relleno"\nestatus = "conjetura"\n'
        f'madurez = "M0"\ndepende_de = {dep}\nseccion = "S1"\nreferencias = []\n')
    (c / ni).write_text(f"# informe\n\n[ESTABLECIDO · {rol}-{letra}01] [CONJETURA · {rol}-{letra}02]\n"
                        + (formato_propuesta() if fase == 2 else "")
                        + ("\n## Fuentes\n\n- prueba2024\n" if fase == 3 else ""))
    if fase != 3:
        (c / nv).write_text("# Fuentes\n\n| prueba2024 | x | p. 1 | fuentes/libro.pdf |\n")
    (c / "CHECKPOINT.toml").write_text(
        f'fase = {fase}\nestado = "{"completado" if completado else "en_progreso"}"\n'
        'bloques_completos = ["B1"]\nbloque_actual = ""\npendientes = []\n')
    if commit:
        git(clon, "add", "-A")
        git(clon, "commit", "-q", "-m", f"{rol}: entrega")


def verificar(clon: Path, rol: str, fase: int = 2, *extra):
    return py(MAQ / "verificar_investigacion.py", "--fase", fase, "--rol", rol, "--clon", clon, *extra)


class TestEstado(unittest.TestCase):
    def test_estado_inicial_y_compuerta(self):
        est = C.cargar_estado(FIXTURE)
        self.assertEqual(est["programa"]["concurrencia_max"], 2)
        self.assertEqual(est["programa"]["commit_base"], "52e9c8a")
        por = {t["id"]: t for t in est["tarea"]}
        self.assertEqual(por["F2-L1"]["modelo"], "gpt-6.2-astra")
        self.assertEqual(por["F2-L2"]["modelo"], "claude-opus-5-5")
        self.assertEqual(por["V2-L1"]["agente"], "claude")
        self.assertEqual([por[f"F2-L{k}"]["lote"] for k in (1, 2, 3, 4)], [1, 1, 2, 2])
        # Con la compuerta abierta, el precheck no despierta a nadie.
        p = py(MAQ / "precheck.py", "--estado", FIXTURE)
        self.assertEqual(p.returncode, 1, p.stdout)

    def test_ida_y_vuelta_toml(self):
        est = C.leer_toml(FIXTURE)
        with tempfile.TemporaryDirectory() as d:
            r = Path(d) / "estado.toml"
            est["tarea"][0]["nota"] = 'comillas "y" barras \\ y ñ'
            C.escribir_estado(est, r)
            self.assertEqual(C.leer_toml(r), est)

    def test_validar_estado_detecta_errores(self):
        est = C.leer_toml(FIXTURE)
        est["tarea"][0]["estado"] = "inventado"
        est["tarea"][1]["depende_de"] = ["NO-EXISTE"]
        errores = C.validar_estado(est)
        self.assertTrue(any("estado inválido" in e for e in errores))
        self.assertTrue(any("inexistente" in e for e in errores))

    def test_checkpoint_regenerado_coincide(self):
        import checkpoint
        est = C.cargar_estado(FIXTURE)
        with tempfile.TemporaryDirectory() as d:
            salida = Path(d) / "CHECKPOINT.md"
            py(MAQ / "checkpoint.py", "--estado", FIXTURE, "--salida", salida, ok=True)
            self.assertEqual(checkpoint.generar(est), salida.read_text())


class TestPrecheck(unittest.TestCase):
    def setUp(self):
        self.d = Path(tempfile.mkdtemp(dir=_TMP))
        self.ruta = self.d / "estado.toml"
        self.est = C.leer_toml(FIXTURE)
        self.est["programa"]["compuerta"] = ""
        self.est["rutas"]["clones"] = str(self.d / "clones")

    def correr(self):
        C.escribir_estado(self.est, self.ruta)
        t0 = time.monotonic()
        p = py(MAQ / "precheck.py", "--estado", self.ruta, "--json")
        self.assertLess(time.monotonic() - t0, 10)
        return p.returncode, json.loads(p.stdout) if p.stdout.strip().startswith("{") else p.stdout

    def t(self, tid):
        return C.tarea(self.est, tid)

    def clon_falso(self, tid, minutos_atras=0, ck_estado=None):
        c = self.d / "clones" / tid
        c.mkdir(parents=True)
        git(c, "init", "-q")
        fecha = (dt.datetime.now() - dt.timedelta(minutes=minutos_atras)).isoformat()
        env = dict(os.environ, GIT_AUTHOR_DATE=fecha, GIT_COMMITTER_DATE=fecha)
        if ck_estado:
            rol = self.t(tid)["rol"]
            (c / C.carpeta_rol(rol)).mkdir(parents=True)
            (c / C.carpeta_rol(rol) / "CHECKPOINT.toml").write_text(
                f'fase = 2\nestado = "{ck_estado}"\nbloques_completos = []\nbloque_actual = ""\npendientes = []\n')
            git(c, "add", "-A")
        subprocess.run(["git", "-C", str(c), "commit", "-q", "--allow-empty", "-m", "x"], env=env, check=True)
        return c

    def iniciar(self, tid, minutos_atras):
        t = self.t(tid)
        t["estado"] = "en_curso"
        t["inicio"] = (dt.datetime.now().astimezone() - dt.timedelta(minutes=minutos_atras)).isoformat()

    def test_pendientes_con_hueco(self):
        rc, out = self.correr()
        self.assertEqual(rc, 0)
        lanzar = [a["tarea"] for a in out["acciones"] if a["motivo"] == "lanzar"]
        self.assertEqual(lanzar, ["F2-L1", "F2-L2"])  # lote 1 primero, de a 2

    def test_sin_hueco_y_todo_al_dia(self):
        for tid in ("F2-L1", "F2-L2"):
            self.iniciar(tid, 5)
            self.clon_falso(tid, minutos_atras=3)
        rc, out = self.correr()
        self.assertEqual(rc, 1, out)

    def test_estancada(self):
        for tid in ("F2-L1", "F2-L2"):
            self.iniciar(tid, 120)
        self.clon_falso("F2-L1", minutos_atras=90)
        self.clon_falso("F2-L2", minutos_atras=10)
        rc, out = self.correr()
        self.assertEqual(rc, 0)
        self.assertEqual([(a["motivo"], a["tarea"]) for a in out["acciones"]], [("estancada", "F2-L1")])

    def test_clon_completado_o_inexistente(self):
        self.iniciar("F2-L1", 10)
        self.iniciar("F2-L2", 10)
        self.clon_falso("F2-L1", 5, ck_estado="completado")
        rc, out = self.correr()
        motivos = {(a["motivo"], a["tarea"]) for a in out["acciones"]}
        self.assertEqual(motivos, {("terminada", "F2-L1"), ("sin_clon", "F2-L2")})

    def test_entregado(self):
        for tid in ("F2-L1", "F2-L2"):
            self.iniciar(tid, 5)
            self.clon_falso(tid, 3)
        self.t("F2-L3")["estado"] = "entregado"
        rc, out = self.correr()
        self.assertEqual(rc, 0)
        self.assertEqual(out["acciones"][0]["motivo"], "entregado")

    def test_verificacion_lista_cuando_el_autor_esta_verificando(self):
        self.t("F2-L1")["estado"] = "verificando"
        rc, out = self.correr()
        lanzar = [a["tarea"] for a in out["acciones"] if a["motivo"] == "lanzar"]
        self.assertEqual(lanzar, ["V2-L1", "F2-L2"])

    def test_fase_completa(self):
        for t in self.est["tarea"]:
            if t["fase"] == 2:
                t["estado"] = "cerrado" if t["tipo"] == "verificacion" else "congelado"
        rc, out = self.correr()
        self.assertEqual(rc, 0)
        self.assertIn("fase", [a["motivo"] for a in out["acciones"]])
        # Las tareas de fase 3 no se lanzan antes de avanzar la fase.
        self.assertNotIn("lanzar", [a["motivo"] for a in out["acciones"]])

    def test_estado_roto_despierta(self):
        self.ruta.write_text("esto no es toml = = \n")
        p = py(MAQ / "precheck.py", "--estado", self.ruta)
        self.assertEqual(p.returncode, 0)
        self.assertIn("ERROR", p.stdout)

    def test_prioridad_y_limite_de_correccion(self):
        import estado
        autor = self.t("F2-L3")
        auditor = self.t("V2-L3")
        autor.update(estado="verificando", intentos=3)
        auditor.update(estado="entregado", veredicto="aprobado")
        with self.assertRaisesRegex(SystemExit, "sólo los errores"):
            estado.marcar(self.est, autor["id"], "corregir")
        auditor["veredicto"] = "observaciones"
        estado.marcar(self.est, autor["id"], "corregir")
        self.t("F2-L4")["estado"] = "verificando"
        self.assertEqual([t["id"] for t in motor.listas(self.est)[:2]], ["F2-L3", "V2-L4"])
        estado.marcar(self.est, autor["id"], "en_curso")
        self.assertEqual((autor["rondas_correccion"], auditor["veredicto"]), (1, ""))
        estado.marcar(self.est, autor["id"], "entregado")
        estado.marcar(self.est, autor["id"], "corregir")
        self.assertEqual(autor["estado"], "bloqueado")
        autor["estado"] = "verificando"
        estado.marcar(self.est, auditor["id"], "entregado", veredicto="observaciones")
        self.assertEqual(autor["estado"], "bloqueado")
        rc, datos = self.correr()
        self.assertTrue(any(a["motivo"] == "bloqueada" and "coordinadora" in a["mensaje"]
                            for a in datos["acciones"]))

    def test_lotes_y_verificacion_consolidada(self):
        import estado
        self.est["programa"]["fase_actual"] = 3
        revisiones = []
        for k in (1, 2, 3, 4):
            t = dict(self.t(f"F2-L{k}"), id=f"F3-L{k}", fase=3, tipo="revision")
            revisiones.append(t)
        ids = [t["id"] for t in revisiones]
        v = dict(self.t("V2-L1"), id="V3-consolidada", verifica=ids, depende_de=ids,
                 fase=3, sin_rondas=True)
        self.est["tarea"] = revisiones + [v]
        self.assertFalse(C.validar_estado(self.est))
        self.assertEqual([t["id"] for t in motor.listas(self.est)], ids[:2])
        revisiones[0]["estado"] = "verificando"
        self.assertEqual(motor.listas(self.est), [revisiones[1]])
        revisiones[1]["estado"] = "verificando"
        self.assertEqual(motor.listas(self.est), revisiones[2:])
        for t in revisiones[2:]:
            t["estado"] = "verificando"
        self.assertEqual(motor.listas(self.est), [v])
        estado.marcar(self.est, v["id"], "entregado", veredicto="observaciones")
        for tid in (ids[0], v["id"]):
            with self.assertRaisesRegex(SystemExit, "no abre rondas"):
                estado.marcar(self.est, tid, "corregir")

    def test_auditoria_secundaria(self):
        t = self.t("V2-L1")
        t.update(tipo="verificacion_secundaria", depende_de=["F2-L2"])
        self.t("F2-L1")["estado"] = "congelado"
        self.assertFalse(motor.lista(self.est, t))
        self.t("F2-L2")["estado"] = "congelado"
        self.assertTrue(motor.lista(self.est, t))

    def test_registrar_lanzamiento_y_reintento(self):
        c = self.clon_falso("F2-L1")
        C.escribir_estado(self.est, self.ruta)
        args = (MAQ / "estado.py", "--estado", self.ruta, "marcar", "F2-L1")
        for _ in range(2):
            py(*args, "en_curso", "--nota", "dispatch ctx_test", "--clon", c, ok=True)
        registro = self.d / "PROVENIENCIA.md"
        sha = git(c, "rev-parse", "HEAD").stdout.strip()
        self.assertEqual(registro.read_text().count(f"| ctx_test | {sha} |"), 1)
        self.assertIn("F2-L1 | codex | gpt-6.2-astra | high", registro.read_text())
        py(*args, "en_curso", "--dispatch", "ctx_reinicio", "--base", sha, ok=True)
        self.assertEqual(registro.read_text().count(f"| ctx_reinicio | {sha} |"), 1)
        t = C.tarea(C.cargar_estado(self.ruta), "F2-L1")
        self.assertEqual((t["intentos"], t.get("rondas_correccion", 0)), (2, 0))


class TestFlujo(unittest.TestCase):
    """De punta a punta: espacio, verificación, congelamiento, fase 3."""

    @classmethod
    def setUpClass(cls):
        cls.d = Path(tempfile.mkdtemp(dir=_TMP))
        cls.trabajo, cls.origen = crear_origen(cls.d)

    def nuevo(self, rol, nombre, fase=2):
        destino = self.d / "clones" / nombre
        crear_espacio(self.origen, rol, destino, fase)
        return destino

    def test_1_espacio_aislado(self):
        c = self.nuevo("L1", "aislado")
        refs = git(c, "for-each-ref", "--format=%(refname)").stdout.split()
        self.assertEqual(sorted(refs), sorted(["refs/heads/inv/prog-01/fase2-L1", f"refs/tags/{TAG_BASE}"]))
        self.assertEqual(git(c, "remote", "get-url", "--push", "origin").stdout.strip(), "no-push")
        self.assertEqual(git(c, "config", "--get-all", "remote.origin.fetch", ok=False).stdout.strip(), "")
        self.assertEqual(git(c, "config", "inv.rol").stdout.strip(), "L1")
        # Sin entrega, falla sólo por el checkpoint; con --parcial pasa.
        self.assertEqual(verificar(c, "L1").returncode, 1)
        p = verificar(c, "L1", 2, "--parcial")
        self.assertEqual(p.returncode, 0, p.stdout)
        # Push desactivado.
        self.assertNotEqual(git(c, "push", "origin", "HEAD", ok=False).returncode, 0)

    def test_2_entrega_valida(self):
        c = self.nuevo("L2", "valida")
        escribir_entrega(c, "L2")
        p = verificar(c, "L2")
        self.assertEqual(p.returncode, 0, p.stdout)
        self.assertIn("RESULTADO: OK", p.stdout)

    def assertRechaza(self, c, rol, texto, fase=2):
        p = verificar(c, rol, fase)
        self.assertEqual(p.returncode, 1, p.stdout)
        self.assertIn(texto, p.stdout)

    def test_3_rechazos(self):
        casos = {
            "lean": (lambda c, k: (c / k / "x.lean").write_text("x"), "archivo Lean"),
            "fuera": (lambda c, k: (c / "AGENTS.md").write_text("otra cosa"), "fuera de la carpeta del rol"),
            "fase3": (lambda c, k: (c / k / "INFORME_REVISION.md").write_text("x"), "archivo de la fase 3"),
            "mandato": (lambda c, k: (c / k / "PROTOCOLO.md").write_text("x"), "el mandato no se modifica"),
            "ref": (lambda c, k: (c / k / "CLAIMS.toml").write_text(
                (c / k / "CLAIMS.toml").read_text().replace('["prueba2024"]', '["fantasma"]')), "fantasma"),
            "traza": (lambda c, k: (c / k / "INFORME_INDEPENDIENTE.md").write_text("# vacío\n"),
                      "L3-C01 no aparece"),
            "esquema": (lambda c, k: (c / k / "CLAIMS.toml").write_text(
                (c / k / "CLAIMS.toml").read_text().replace('"M1"', '"M4"')), "madurez"),
            "ajeno": (lambda c, k: (c / k / "CLAIMS.toml").write_text(
                (c / k / "CLAIMS.toml").read_text().replace("depende_de = []", 'depende_de = ["L1-C01"]', 1)),
                "ajeno"),
        }
        for nombre, (romper, texto) in casos.items():
            with self.subTest(nombre):
                c = self.nuevo("L3", f"rechazo-{nombre}")
                escribir_entrega(c, "L3", commit=False)
                romper(c, C.carpeta_rol("L3"))
                git(c, "add", "-A")
                git(c, "commit", "-q", "-m", "x")
                self.assertRechaza(c, "L3", texto)
        with self.subTest("sin commit"):
            c = self.nuevo("L3", "rechazo-sucio")
            escribir_entrega(c, "L3")
            (c / C.carpeta_rol("L3") / "nota.md").write_text("x")
            self.assertRechaza(c, "L3", "cambios sin commit")
        with self.subTest("refs ajenas"):
            c = self.nuevo("L3", "rechazo-refs")
            escribir_entrega(c, "L3")
            git(c, "fetch", "-q", f"file://{self.origen}", "inv/prog-01:refs/remotes/x/inv")
            self.assertRechaza(c, "L3", "refs ajenas")

    def test_4_congelar_fase2_y_fase3(self):
        M = self.trabajo / C.CARPETA / "maquinaria"
        clones = {}
        for rol in ("L1", "L2", "L3", "L4"):
            clones[rol] = self.nuevo(rol, f"F2-{rol}")
            escribir_entrega(clones[rol], rol)
        # Sin pasar por verificando, congelar se niega.
        p = py(M / "congelar.py", "--fase", 2, "--rol", "L1", "--clon", clones["L1"])
        self.assertEqual(p.returncode, 1)
        self.assertIn("se congela desde `verificando`", p.stderr)
        for rol in ("L1", "L2", "L3", "L4"):
            py(M / "estado.py", "marcar", f"F2-{rol}", "verificando", ok=True)
            py(M / "estado.py", "marcar", f"V2-{rol}", "entregado", ok=True)
        git(self.trabajo, "commit", "-q", "-am", "estado")
        # Sin veredicto aprobado, tampoco.
        p = py(M / "congelar.py", "--fase", 2, "--rol", "L1", "--clon", clones["L1"])
        self.assertEqual(p.returncode, 1)
        self.assertIn("veredicto", p.stderr)
        for rol in ("L1", "L2", "L3", "L4"):
            py(M / "estado.py", "marcar", f"V2-{rol}", "entregado", "--veredicto", "aprobado", ok=True)
        git(self.trabajo, "commit", "-q", "-am", "veredictos")
        for i, rol in enumerate(("L2", "L1", "L4", "L3")):
            p = py(M / "congelar.py", "--fase", 2, "--rol", rol, "--clon", clones[rol], "--push")
            self.assertEqual(p.returncode, 0, p.stdout + p.stderr)
            if i < 3:
                self.assertIn("no se empuja", p.stdout)
                self.assertEqual(git(self.origen, "tag", "-l", "inv/prog-01/*").stdout.strip(), "")
        tags = git(self.trabajo, "tag", "-l").stdout.split()
        for rol in ("L1", "L2", "L3", "L4"):
            self.assertIn(f"inv/prog-01/{rol}-independiente", tags)
            sha_tag = git(self.trabajo, "rev-parse", f"inv/prog-01/{rol}-independiente^{{commit}}").stdout
            self.assertEqual(sha_tag, git(clones[rol], "rev-parse", "HEAD").stdout)
        self.assertIn("inv/prog-01-fase2-congelada", tags)
        self.assertIn("inv/prog-01-fase2-congelada", git(self.origen, "tag", "-l").stdout)
        # El manifiesto se comprueba con sha256sum -c y no incluye los archivos de la fase 3.
        man = C.ruta_manifiesto(2)
        self.assertEqual(sh("sha256sum", "--quiet", "-c", man, cwd=self.trabajo, ok=False).returncode, 0)
        texto = (self.trabajo / man).read_text()
        self.assertIn("L1_fundamentos_categoricos/INFORME_INDEPENDIENTE.md", texto)
        self.assertNotIn("INFORME_REVISION.md", texto)
        self.assertNotIn("CHECKPOINT.toml", texto)
        est = C.cargar_estado(self.trabajo / C.CARPETA / "estado.toml")
        self.assertEqual(C.tarea(est, "F2-L1")["estado"], "congelado")
        self.assertEqual(C.tarea(est, "V2-L1")["estado"], "cerrado")
        self.assertTrue(motor.fase_completa(est))
        # Merges sin fast-forward
        padres = git(self.trabajo, "log", "--merges", "--format=%s").stdout
        self.assertEqual(padres.count("integrar"), 4)

        # Fase 3: clon desde el tag de la fase 2 congelada.
        c3 = self.nuevo("L2", "F3-L2", fase=3)
        self.assertTrue((c3 / C.carpeta_rol("L1") / "INFORME_INDEPENDIENTE.md").read_text().startswith("# informe"))
        escribir_entrega(c3, "L2", fase=3)
        p = verificar(c3, "L2", 3)
        self.assertEqual(p.returncode, 0, p.stdout)
        self.assertIn("MANIFEST_FASE2.sha256 intacto", p.stdout)
        # La consolidada cubre cuatro entregas. Ni la primera puede congelarse
        # sin auditoría, ni las anteriores a la cuarta pueden cerrar V3.
        revisiones = {"L2": c3}
        for rol in ("L1", "L3", "L4"):
            revisiones[rol] = self.nuevo(rol, "F3-" + rol, fase=3)
            escribir_entrega(revisiones[rol], rol, fase=3)
        for rol in revisiones:
            py(M / "estado.py", "marcar", f"F3-{rol}", "verificando", ok=True)
        git(self.trabajo, "commit", "-q", "-am", "revisiones verificadas")
        def congelar_revision(rol):
            return py(M / "congelar.py", "--fase", 3, "--rol", rol, "--clon", revisiones[rol])
        self.assertIn("falta la auditoría consolidada", congelar_revision("L1").stderr)
        informe = self.trabajo / C.CARPETA / "verificacion/F3-consolidada.md"
        informe.write_text("Veredicto: observaciones\nHallazgo para L5.\n")
        py(M / "estado.py", "marcar", "V3-consolidada", "entregado", "--veredicto", "observaciones", ok=True)
        git(self.trabajo, "add", "-A")
        git(self.trabajo, "commit", "-q", "-m", "auditoría conjunta")
        for i, rol in enumerate(revisiones):
            cierre = congelar_revision(rol)
            self.assertEqual(cierre.returncode, 0, cierre.stderr)
            est = C.cargar_estado(self.trabajo / C.CARPETA / "estado.toml")
            self.assertEqual(C.tarea(est, "V3-consolidada")["estado"], "entregado" if i < 3 else "cerrado")
        self.assertFalse(C.comprobar_manifiesto(self.trabajo, 3))
        # Tocar el propio informe congelado: lo detecta el manifiesto.
        f = c3 / C.carpeta_rol("L2") / "INFORME_INDEPENDIENTE.md"
        f.write_text(f.read_text() + "\nretoque\n")
        git(c3, "commit", "-q", "-am", "retoque")
        p = verificar(c3, "L2", 3)
        self.assertEqual(p.returncode, 1)
        self.assertIn("cambió desde el congelamiento de la fase 2", p.stdout)

    def test_verificador_clona_la_entrega_y_acota_excepciones(self):
        autor = self.nuevo("L1", "autor-verificado")
        escribir_entrega(autor, "L1")
        c = self.d / "verificador"
        sh("bash", MAQ / "crear_espacio.sh", "L1", c, "--verificador", autor)
        self.assertEqual(git(c, "rev-parse", "HEAD").stdout, git(autor, "rev-parse", "HEAD").stdout)
        self.assertEqual(git(c, "for-each-ref", "refs/remotes").stdout, "")
        self.assertEqual(git(c, "config", "inv.base").stdout, git(autor, "config", "inv.base").stdout)
        (c / "borrador.md").write_text("notas")
        git(c, "update-ref", "refs/remotes/origin/prueba", "HEAD")
        self.assertRechaza(c, "L1", "refs ajenas")
        self.assertEqual(verificar(c, "L1", 2, "--verificador").returncode, 0)
        (c / C.carpeta_rol("L1") / "borrador.md").touch()
        self.assertIn("cambios sin commit", verificar(c, "L1", 2, "--verificador").stdout)
        (c / C.carpeta_rol("L1") / "borrador.md").unlink()
        (c / "AGENTS.md").write_text("cambio versionado")
        self.assertIn("cambios sin commit", verificar(c, "L1", 2, "--verificador").stdout)

    def test_etiquetas_referencias_dependencias_y_estructura(self):
        import verificar_investigacion as V
        c = self.nuevo("L3", "controles")
        escribir_entrega(c, "L3")
        carpeta = c / C.carpeta_rol("L3")
        informe = carpeta / C.INFORME_FASE[2]
        informe.write_text(informe.read_text().replace("[ESTABLECIDO", "[INTUICIÓN")
                           .replace("[CONJETURA · L3-C02]", "L3-C02 [CONJETURA · L3-C99]")
                           .replace("**12. Apartado.**", "**Apartado.**")
                           .replace("media — caso acotado", "alta", 1))
        ref = carpeta / C.REFERENCIAS_FASE[2]
        ref.write_text(ref.read_text().replace('"verificada"', '"pendiente"'))
        def controles():
            inf = V.Informe(2, "L3", c)
            V.verificar_registro(inf, c, 2, "L3", False)
            return "\n".join(inf.errores)
        errores = controles()
        for diagnostico in ("inexistente L3-C99", "L3-C02 no aparece con etiqueta", "difiere del estatus",
                            "sólo con referencias pendientes", "faltan puntos de la propuesta: [12]",
                            "novedad sin calificación y justificación"):
            self.assertIn(diagnostico, errores)
        f = carpeta / C.CLAIMS_FASE[2]
        f.write_text(f.read_text().replace('estatus = "establecido"', 'estatus = "demostrado_aqui"')
                     .replace('"M1"', '"M3"').replace('depende_de = []', 'depende_de = ["L3-C02"]', 1))
        self.assertIn("dependencia L3-C02", controles())
        with informe.open("a") as archivo:
            archivo.write("\nDependencia declarada: L3-C01 <- L3-C02 — Sólo bajo esta conjetura.\n")
        self.assertNotIn("dependencia L3-C02", controles())

    def test_formas_de_numerar_y_justificar(self):
        import formato
        texto = formato_propuesta().replace("**2. Apartado.** Desarrollo.\n**3. Apartado.**",
                                             "**2–3. Dos apartados.**").replace("**9. Apartado.**", "**Resultado (9a).**")
        self.assertFalse(formato.propuestas(texto, True))
        self.assertTrue(formato.propuestas(texto.replace("| Viabilidad |", "| Costo |"), True))
        self.assertTrue(formato.propuestas(texto.replace("| P1 |", "| P2 |"), True))
        self.assertTrue(formato.propuestas(texto.split("## Evaluación")[0], True))

    def test_sintesis_con_registros_de_todas_las_fases(self):
        import csv
        import verificar_investigacion as V
        with tempfile.TemporaryDirectory() as d:
            raiz = Path(d)
            carpeta = raiz / C.carpeta_rol("sintesis")
            carpeta.mkdir(parents=True)
            for nombre in ("CONJETURAS", "DISCREPANCIAS", "PROBLEMAS_ABIERTOS", "PROGRAMA_INVESTIGACION",
                           "RESULTADOS_NEGATIVOS", "RESUMEN_EJECUTIVO"):
                (carpeta / f"{nombre}.md").write_text("# Documento\n<!-- ejemplo -->\n## Sección\n- Origen:\n")
            (carpeta / "CHECKPOINT.toml").write_text(
                'fase = 5\nestado = "en_progreso"\nbloques_completos = []\nbloque_actual = "B1"\npendientes = []\n')
            (carpeta / "MATRIZ_PROPUESTAS.csv").write_text(",".join(V.COLUMNAS_MATRIZ) + "\n")
            def revisar():
                inf = V.Informe(5, "sintesis", raiz)
                V.verificar_registro(inf, raiz, 5, "sintesis", False)
                return "\n".join(inf.errores)
            errores = revisar()
            for md in carpeta.glob("*.md"):
                self.assertIn(md.name, errores)
                md.write_text(md.read_text() + "\nUn resultado con su alcance.\n")
            self.assertIn("la entrega no está completada", errores)
            self.assertIn("falta al menos una propuesta", errores)
            ck = carpeta / "CHECKPOINT.toml"
            ck.write_text(ck.read_text().replace("en_progreso", "completado"))
            ids = []
            for fase, rol in ((2, "L1"), (3, "L2"), (4, "L5")):
                reg = raiz / C.carpeta_rol(rol) / C.CLAIMS_FASE[fase]
                reg.parent.mkdir(parents=True)
                ids.append(rol + ("-R01" if fase == 3 else "-C01"))
                reg.write_text(f'[[claim]]\nid = "{ids[-1]}"\n')
            fila = dict.fromkeys(V.COLUMNAS_MATRIZ, "texto")
            fila.update(claims="; ".join(ids), madurez="M3", nivel_explicativo="E0", antecedentes_verificados="parcial")
            matriz = carpeta / "MATRIZ_PROPUESTAS.csv"
            def matriz_con_fila():
                with matriz.open("w", newline="") as f:
                    w = csv.DictWriter(f, fieldnames=V.COLUMNAS_MATRIZ)
                    w.writeheader()
                    w.writerow(fila)
            matriz_con_fila()
            self.assertEqual(revisar(), "")
            fila.update(claims="L4-R99", madurez="M5", nivel_explicativo="E5", antecedentes_verificados="")
            matriz_con_fila()
            (carpeta / "DISCREPANCIAS.md").unlink()
            ck.unlink()
            errores = revisar()
            for diagnostico in ("L4-R99", "madurez inválido", "nivel_explicativo inválido",
                                "antecedentes_verificados inválido", "falta DISCREPANCIAS.md", "falta CHECKPOINT.toml"):
                self.assertIn(diagnostico, errores)


class TestReferencias(unittest.TestCase):
    def setUp(self):
        self.d = Path(tempfile.mkdtemp(dir=_TMP))
        (self.d / "fuentes").mkdir()
        (self.d / "fuentes" / "a.pdf").write_bytes(b"x")
        self.refs = [
            {"clave": "a", "titulo": "Un título", "anio": 2024, "arxiv": "2402.18732v1"},
            {"clave": "b", "titulo": "Otro título", "anio": 2020, "doi": "10.1000/xyz"},
            {"clave": "c", "titulo": "Libro", "anio": 2026, "archivo": "fuentes/a.pdf"},
            {"clave": "d", "titulo": "Falta", "anio": 2026, "archivo": "fuentes/no.pdf"},
            {"clave": "e", "titulo": "Sólo isbn", "anio": 1998, "isbn": "978-0"},
        ]

    def test_sin_red(self):
        r = {x["clave"]: x["resultado"] for x in VR.verificar(self.refs, self.d, True, 1)}
        self.assertEqual(r, {"a": "sin_verificar", "b": "sin_verificar", "c": "encontrada",
                             "d": "no_encontrada", "e": "sin_verificar"})

    def test_con_respuestas_simuladas(self):
        orig_a, orig_c = VR.consultar_arxiv, VR.consultar_crossref
        try:
            VR.consultar_arxiv = lambda ids, t: {"2402.18732": {"titulo": "Un  Título.", "anios": [2024]}}
            VR.consultar_crossref = lambda doi, t: {"titulo": "Otro título distinto por completo", "anios": [2021]}
            r = {x["clave"]: x for x in VR.verificar(self.refs, self.d, False, 1)}
            self.assertEqual(r["a"]["resultado"], "encontrada")
            self.assertEqual(r["b"]["resultado"], "discrepancia")
            VR.consultar_arxiv = lambda ids, t: {}

            def no_hay(doi, t):
                raise VR.NoEncontrado(doi)
            VR.consultar_crossref = no_hay
            r = {x["clave"]: x["resultado"] for x in VR.verificar(self.refs, self.d, False, 1)}
            self.assertEqual((r["a"], r["b"]), ("no_encontrada", "no_encontrada"))

            def sin_red(*a):
                raise VR.SinRed("caída")
            VR.consultar_arxiv = sin_red
            VR.consultar_crossref = sin_red
            r = {x["clave"]: x["resultado"] for x in VR.verificar(self.refs, self.d, False, 1)}
            self.assertEqual((r["a"], r["b"]), ("sin_verificar", "sin_verificar"))
        finally:
            VR.consultar_arxiv, VR.consultar_crossref = orig_a, orig_c

    def test_cli_codigo_de_salida(self):
        f = self.d / "R.toml"
        f.write_text('[[referencia]]\nclave = "c"\nautores = ["X"]\ntitulo = "L"\nanio = 2026\n'
                     'archivo = "fuentes/a.pdf"\nverificacion = "pendiente"\n')
        p = py(MAQ / "verificar_referencias.py", f, "--raiz", self.d, "--sin-red")
        self.assertEqual(p.returncode, 0, p.stdout)
        self.assertEqual(json.loads(p.stdout)["resumen"]["encontrada"], 1)
        f.write_text(f.read_text().replace("a.pdf", "no.pdf"))
        self.assertEqual(py(MAQ / "verificar_referencias.py", f, "--raiz", self.d, "--sin-red").returncode, 1)


if __name__ == "__main__":
    unittest.main()
