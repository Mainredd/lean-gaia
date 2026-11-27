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
INV = MAQ.parent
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
    shutil.copytree(INV, trabajo / C.CARPETA,
                    ignore=shutil.ignore_patterns("__pycache__", "*.pyc", "*.tmp"))
    # estado de prueba: sin compuerta, con clones dentro del directorio temporal
    ruta_estado = trabajo / C.CARPETA / "estado.toml"
    est = C.leer_toml(ruta_estado)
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
    def test_estado_real_valido_y_compuerta(self):
        est = C.cargar_estado(INV / "estado.toml")
        self.assertEqual(est["programa"]["concurrencia_max"], 2)
        self.assertEqual(est["programa"]["commit_base"], "52e9c8a")
        por = {t["id"]: t for t in est["tarea"]}
        self.assertEqual(por["F2-L1"]["modelo"], "gpt-6.2-astra")
        self.assertEqual(por["F2-L2"]["modelo"], "claude-opus-5-5")
        self.assertEqual(por["V2-L1"]["agente"], "claude")
        self.assertEqual(por["V4-L5"]["agente"], "codex")
        self.assertEqual([por[f"F2-L{k}"]["lote"] for k in (1, 2, 3, 4)], [1, 1, 2, 2])
        # Con la compuerta abierta, el precheck no despierta a nadie.
        p = py(MAQ / "precheck.py", "--estado", INV / "estado.toml")
        self.assertEqual(p.returncode, 1, p.stdout)

    def test_ida_y_vuelta_toml(self):
        est = C.leer_toml(INV / "estado.toml")
        with tempfile.TemporaryDirectory() as d:
            r = Path(d) / "estado.toml"
            est["tarea"][0]["nota"] = 'comillas "y" barras \\ y ñ'
            C.escribir_estado(est, r)
            self.assertEqual(C.leer_toml(r), est)

    def test_validar_estado_detecta_errores(self):
        est = C.leer_toml(INV / "estado.toml")
        est["tarea"][0]["estado"] = "inventado"
        est["tarea"][1]["depende_de"] = ["NO-EXISTE"]
        errores = C.validar_estado(est)
        self.assertTrue(any("estado inválido" in e for e in errores))
        self.assertTrue(any("inexistente" in e for e in errores))

    def test_checkpoint_regenerado_coincide(self):
        import checkpoint
        est = C.cargar_estado(INV / "estado.toml")
        self.assertEqual(checkpoint.generar(est), (INV / "CHECKPOINT.md").read_text(encoding="utf-8"))


class TestPrecheck(unittest.TestCase):
    def setUp(self):
        self.d = Path(tempfile.mkdtemp(dir=_TMP))
        self.ruta = self.d / "estado.toml"
        self.est = C.leer_toml(INV / "estado.toml")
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
        # Tocar el propio informe congelado: lo detecta el manifiesto.
        f = c3 / C.carpeta_rol("L2") / "INFORME_INDEPENDIENTE.md"
        f.write_text(f.read_text() + "\nretoque\n")
        git(c3, "commit", "-q", "-am", "retoque")
        p = verificar(c3, "L2", 3)
        self.assertEqual(p.returncode, 1)
        self.assertIn("cambió desde el congelamiento de la fase 2", p.stdout)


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
