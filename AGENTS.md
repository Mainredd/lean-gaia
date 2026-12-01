# lean-gaia — Reglas del Repositorio (`fabrica-inv`)

Formalización en Lean 4 de resultados vinculados a GAIA (Mahadevan 2024), *Categories for AGI* (Mahadevan 2026) y Transformers, orquestada por **`fabrica-inv`**.

## Estructura
- `LeanGaia/Enunciados/`: definiciones y objetivos (`def Nombre : Prop := ...`) con docstring (enunciado informal, fuente y si difiere o es reconstrucción propia). Testigos de habitabilidad B1: `LeanGaia/Enunciados/<Mod>Sanity.lean`.
- `LeanGaia/Pruebas/`: `theorem nombre : Nombre := ...` (o `: ¬ Nombre` si `DISPROVED`). Sin definiciones matemáticas nuevas; todo lema auxiliar debe ser `private`. Importar archivos nuevos en `LeanGaia.lean`.
- `research/dossiers/<slug>/`: dossiers, `decisions.tsv` y laboratorios reproducibles (`research/experiments/<slug>/`) de Pipeline A (`explorar`).
- `hoja-de-ruta.toml`, `CONTENTS.md`, `formalization.yaml`, `history.md`, `paper/`, `fuentes/`, `notas/`: catálogo y paper. Regenerar vistas con `python3 scripts/hoja_de_ruta.py` (no editar a mano `README.md`, `CONTENTS.md`, `formalization.yaml` ni `paper/generado/`).
- Versiones: `lean-toolchain` y `lake-manifest.json` están fijados; Mathlib no se actualiza dentro de PRs de prueba.

## Flujo (`fabrica-inv`)
- **Pipeline A (`explorar`):** 1 Investigador (literatura sin citas inventadas, 3–5 conjeturas falsables, lab Python/SymPy/Z3, `decisions.tsv`) + 1 Auditor cross-family → PR de dossier y promoción de candidatas a issues `listo`.
- **Pipeline B (`listo`):**
  1. **B1 (`Statement Lock`):** formaliza `LeanGaia/Enunciados/<Mod>.lean` + testigo `<Mod>Sanity.lean` → compuerta 0-tokens (`SANITY`) → aprobación humana (`[🔒 Congelar y atacar]`) o auditor B1V con `autonomo`. Si el issue ya declara `statementFile:` + `statementDeclaration:` en `main`, salta directo a B2.
  2. **B2 (Ataque dual, máx. 2 rondas):** `PROVED`, `DISPROVED` (contraejemplo en Lean) o `STUCK_WITH_MAP` (lemas verificados + obstrucción). Ronda 2 aplica *Attack the Premise* (`xhigh`). Etiquetas opcionales: `chico`, `duro`, `autonomo`, `arena` (opt-in).
  3. **B3–B5:** compuerta determinista del kernel (`fabrica-inv verify`: Statement Lock SHA-256 + `lake build` + `Meta.isDefEq` + `Lean.collectAxioms` + grafo `lemmas.mmd`) + CI (`lean.yml`) + `Interrogate` cross-family + síntesis ≤ 80 líneas.

## Reglas inviolables
- **Statement Lock:** prohibido modificar archivos en `LeanGaia/Enunciados/`, `lakefile.toml`, `lean-toolchain` o `lake-manifest.json` durante un ataque. Si el enunciado es falso, refutarlo (`DISPROVED`) o reportarlo; nunca debilitarlo.
- **Pureza formal:** prohibidos `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `@[implemented_by]`, `@[csimp]` y `partial`/`opaque` en enunciados. Axiomas permitidos: `propext`, `Classical.choice`, `Quot.sound`.
- **Mathlib primero:** buscar en Mathlib antes de definir; si se define igual, justificar en el docstring.
- **Higiene Git:** nunca `git push --force` sobre `main`; no modificar `.github/workflows/` ni `scripts/` en PRs de pruebas.

## Comandos
```bash
lake exe cache get
lake build
lake env lean scripts/Verificar.lean
python3 scripts/hoja_de_ruta.py
```
