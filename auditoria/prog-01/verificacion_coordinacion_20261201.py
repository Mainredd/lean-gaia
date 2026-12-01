"""Control de integridad y de una discrepancia nueva; no ejecuta fuentes auditadas."""
from pathlib import Path
from fractions import Fraction as F
import ast
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[2]
AREA = ROOT / "auditoria/prog-01"
X = "82d21e897ca16466c0068a2c84b87e0ed24f5c55"

def literal(node):
    if isinstance(node, ast.Constant) and isinstance(node.value, int):
        return node.value
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
        return -literal(node.operand)
    if isinstance(node, (ast.List, ast.Tuple)):
        return [literal(item) for item in node.elts]
    if isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and node.func.id == "F" and not node.keywords:
        return F(*[literal(arg) for arg in node.args])
    raise ValueError("unsupported literal")

def main():
    assert subprocess.check_output(["git", "branch", "--show-current"], cwd=ROOT, text=True).strip() == "audit/codex"
    recovered = json.loads((AREA / "RECUPERACION_2026-12-01.json").read_text(encoding="utf-8"))
    originals = [item for item in recovered["artefactos_historicos"]
                 if Path(item["archivo"]).name.startswith(("A1", "A2", "A3", "A4", "A5", "A6"))]
    assert all(hashlib.sha256((ROOT / item["archivo"]).read_bytes()).hexdigest() == item["sha256_archivo_local_al_recuperar"]
               for item in originals)
    frozen = json.loads((AREA / "CONGELACION_ENTREGAS_2026-12-01.json").read_text(encoding="utf-8"))
    assert all(hashlib.sha256((ROOT / item["archivo"]).read_bytes()).hexdigest() == item["sha256"] for item in frozen["entregas"])
    path = "exploracion_categorica/comprobaciones/c6_invariancia_optimizadores.py"
    raw = subprocess.check_output(["git", "show", X + ":" + path], cwd=ROOT)
    tree = ast.parse(raw.decode("utf-8"))
    values = {}
    for node in tree.body:
        if isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name):
            if node.targets[0].id in {"data", "p0"}:
                values[node.targets[0].id] = literal(node.value)
    data, p0 = values["data"], values["p0"]
    residuals = [sum(a[j] * p0[j] for j in range(2)) - b for a, b in data]
    gradient = [sum(a[j] * r for (a, _), r in zip(data, residuals)) for j in range(2)]
    assert gradient == [F(-14), F(-11, 2)]
    a = [[F(3, 5), F(-4, 5)], [F(4, 5), F(3, 5)]]
    pulled = [sum(a[i][j] * gradient[i] for i in range(2)) for j in range(2)]
    signs = [F((value > 0) - (value < 0)) for value in pulled]
    mapped = [sum(a[i][j] * signs[j] for j in range(2)) for i in range(2)]
    assert mapped == [F(-7, 5), F(-1, 5)]
    assert mapped != [F((value > 0) - (value < 0)) for value in gradient]
    result = {"originales_a1_a6_y_auxiliares_intactos": len(originals),
              "entregas_nuevas_congeladas_intactas": len(frozen["entregas"]),
              "fuente": X + ":" + path, "literales_leidos": ["data", "p0"],
              "gradiente_real_en_p0": [str(x) for x in gradient],
              "direccion_signsgd_transportada": [str(x) for x in mapped],
              "rectificacion_numerica_A4_no_cambia_contraejemplo": True,
              "fuente_ejecutada": False, "lean_ejecutado": False}
    print(json.dumps(result, ensure_ascii=True))

if __name__ == "__main__":
    main()
