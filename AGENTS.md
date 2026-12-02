# lean-gaia — Reglas del Repositorio (`fabrica-inv`)

Formalización en Lean 4 de resultados vinculados a GAIA (Mahadevan 2024), *Categories for AGI* (Mahadevan 2026) y Transformers, orquestada por **`fabrica-inv`**.

## Estructura
- `LeanGaia/Enunciados/`: `def Nombre : Prop := ...` con docstring (enunciado informal, fuente y diferencias o reconstrucción propia). Sanity B1: `<Mod>Sanity.lean` con dos teoremas distintos (`habitabilityDeclaration` + `nonTrivialityDeclaration`).
- `LeanGaia/Pruebas/`: `theorem nombre : Nombre := ...` (o `: ¬ Nombre` si `DISPROVED`). Todo lema auxiliar `private`; importar archivos nuevos en `LeanGaia.lean`.
- `research/dossiers/<slug>/`: dossiers, `decisions.tsv` y laboratorios (`research/experiments/<slug>/`) de Pipeline A (`explorar`).
- `hoja-de-ruta.toml`, `CONTENTS.md`, `formalization.yaml`, `history.md`, `paper/`, `fuentes/`, `notas/`: regenerar vistas con `python3 scripts/hoja_de_ruta.py` (no editar vistas derivadas a mano).

## Flujo (`fabrica-inv`)
- **Pipeline A (`explorar`):** Investigador + Auditor cross-family → PR de dossier y promoción a issues `listo`.
- **Pipeline B (`listo`):** B1 (enunciado + sanity dual → gate 0-tokens `SANITY` → Puerta Humana 1 o B1V con `autonomo`) → B2 (máx. 2 rondas: `PROVED` / `DISPROVED` / `STUCK_WITH_MAP`; opcional `chico`, `duro`, `arena`) → B3 (`fabrica-inv verify` + CI) → B4 (`Interrogate` cross-family) → B5 (síntesis ≤ 80 líneas). Si el issue declara `statementFile:` + `statementDeclaration:` en `main`, salta directo a B2.

## Tabla de reglas y quién las enforza
| Regla | Mecanismo que la enforza (0 tokens) |
|---|---|
| Sin `sorry`/`admit`/`axiom`/`native_decide`/`unsafe`/`@[implemented_by]`/`@[extern]`/`@[csimp]` | `lean.yml` + `scripts/Verificar.lean` + `fabrica-inv verify` |
| Sin `partial`/`opaque` en `LeanGaia/Enunciados/` | `lean.yml` + `fabrica-inv verify` |
| Statement Lock (no mutar enunciado, imports, `lakefile.toml`, `lean-toolchain`, `lake-manifest.json`) | `fabrica-inv verify` (SHA-256 + `Meta.isDefEq`) |
| Sanity B1 dual no trivial, separado de B2 y conectado a defs propias | `formalizer.schema.json` + `fabrica-inv verify` (`SANITY`) |
| Pruebas públicas apuntan exactamente a `Enunciados` o `¬ Enunciados` | `scripts/Verificar.lean` + `fabrica-inv verify` |
| `AGENTS.md` ≤ 50 líneas | `lean.yml` |
| Fidelidad a la fuente y Mathlib primero (criterio humano/semántico) | Auditor B1V / B4 + Puerta Humana |

## Comandos
```bash
lake exe cache get
lake build
lake env lean scripts/Verificar.lean
python3 scripts/hoja_de_ruta.py
```
