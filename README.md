# lean-gaia

Formalización en Lean 4 de resultados vinculados a GAIA, *Categories for AGI* y
el Transformer. Las reglas de trabajo, para personas y agentes, están en
[AGENTS.md](AGENTS.md). Los objetivos y su estado se llevan en los issues.

## Uso

Instalar [elan](https://lean-lang.org/install/) y, en la carpeta del proyecto:

```
lake exe cache get
lake build
```

La versión de Lean está en `lean-toolchain` y la de Mathlib en
`lake-manifest.json`.
