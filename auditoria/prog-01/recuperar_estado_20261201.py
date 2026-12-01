"""Inventario recuperable de PROG-01; consulta solo esta auditoria y sus SHA fijados."""
from pathlib import Path
import datetime as dt
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[2]
AREA = Path("auditoria/prog-01")
BASE = "fc473c372cc55d0036e59cafb70fb5153219f151"
REMOTE_OBSERVED = BASE  # Consulta GitHub GET git/ref/heads/audit/codex de esta reanudacion.
SOURCES = {"programa": "c6237d4d9c65824610f57ca6c54c71ae4ea654c8",
           "exploracion": "82d21e897ca16466c0068a2c84b87e0ed24f5c55"}

def git(*args):
    return subprocess.check_output(["git", "-C", str(ROOT), *args])

def text(*args):
    return git(*args).decode("utf-8").strip()

def main():
    assert text("branch", "--show-current") == "audit/codex"
    for sha in SOURCES.values():
        assert text("cat-file", "-t", sha) == "commit"
    files = text("ls-tree", "-r", "--name-only", BASE, "--", AREA.as_posix()).splitlines()
    artifacts = []
    for path in files:
        content = git("show", BASE + ":" + path)
        last_commit = text("log", "-1", "--format=%H", BASE, "--", path)
        versions = text("log", "--format=%H", BASE, "--", path).splitlines()
        artifacts.append({"archivo": path, "blob_sha_en_corte": text("rev-parse", BASE + ":" + path),
                          "sha256_blob": hashlib.sha256(content).hexdigest(),
                          "sha256_archivo_local_al_recuperar": hashlib.sha256((ROOT / path).read_bytes()).hexdigest(),
                          "ultimo_commit_que_modifico": last_commit, "commits_de_version": versions,
                          "local_concuerda_con_blob_tras_filtros_git": text("hash-object", "--path=" + path, path) == text("rev-parse", BASE + ":" + path),
                          "publicado_en_corte_github_verificado": True})
    commits = text("log", "--reverse", "--format=%H\t%cI\t%s", BASE, "--", AREA.as_posix()).splitlines()
    checkpoint_history = []
    for sha in text("log", "--reverse", "--format=%H", BASE, "--", "auditoria/prog-01/CHECKPOINT.md").splitlines():
        content = git("show", sha + ":auditoria/prog-01/CHECKPOINT.md")
        checkpoint_history.append({"commit": sha, "sha256_blob_checkpoint": hashlib.sha256(content).hexdigest(),
                                   "bytes": len(content), "recuperable_con": "git show " + sha + ":auditoria/prog-01/CHECKPOINT.md"})
    record = {"generado_utc": dt.datetime.now(dt.timezone.utc).isoformat(), "rama": "audit/codex",
              "repositorio": "Mainredd/lean-gaia", "corte_recuperado": BASE,
              "head_github_verificado_por_conector": REMOTE_OBSERVED,
              "endpoint_github": "https://api.github.com/repos/Mainredd/lean-gaia/git/ref/heads/audit/codex",
              "observacion_github": "Ambos HEAD coincidieron antes de iniciar nuevas ediciones; no se usa origin/audit/codex como unica prueba de publicacion.",
              "fuentes_congeladas_disponibles": SOURCES,
              "commits_historicos_area": [{"sha": parts[0], "fecha_commit": parts[1], "asunto": parts[2]}
                                            for line in commits if len(parts := line.split("\t", 2)) == 3],
              "historia_checkpoint": checkpoint_history, "artefactos_historicos": artifacts,
              "restricciones": ["Solo escribir/publicar auditoria/prog-01 en audit/codex.",
                                "No consultar learning-foundations ni informes E1-E8.",
                                "A1-A6 originales se conservan; nuevas entregas se guardan en archivos de reanudacion separados.",
                                "No iniciar formalizaciones ni confundir ejemplos reproducidos con E4."]}
    out = ROOT / AREA / "RECUPERACION_2026-12-01.json"
    out.write_text(json.dumps(record, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"corte": BASE, "archivos_historicos": len(artifacts), "versiones_checkpoint": len(checkpoint_history),
                      "commits_area": len(commits), "todos_los_archivos_recuperados_concuerdan": all(a["local_concuerda_con_blob_tras_filtros_git"] for a in artifacts)}))

if __name__ == "__main__":
    main()
