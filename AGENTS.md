# lean-gaia — reglas para personas y agentes

Formalización en Lean 4 de resultados vinculados a GAIA (Mahadevan 2024), al
libro *Categories for AGI* (Mahadevan 2026) y al Transformer.

## Principio

Lean garantiza que una prueba cierra, no que el enunciado diga lo que se quiere.
El enunciado lo aprueban personas; la prueba puede escribirla un agente.

## Estructura

- `LeanGaia/Enunciados/`: definiciones y enunciados. Cada objetivo es una
  `def Nombre : Prop := ...` con docstring que da el enunciado informal y la
  fuente (autor, obra, sección o página).
- `LeanGaia/Pruebas/`: `theorem nombre : Nombre := ...`. Nada de definiciones
  matemáticas nuevas acá.
- Versiones: `lean-toolchain` y `lake-manifest.json` están fijados. Mathlib se
  actualiza sólo por acuerdo, en un cambio aparte.

## Flujo de un resultado

1. Issue con el enunciado informal, la fuente y las hipótesis. Etiqueta
   `enunciado en discusión`.
2. Pull request que agrega el enunciado en `Enunciados/`. Lo aprueban las dos
   personas del proyecto. Al integrarse, etiqueta `enunciado aprobado`.
3. Pull request con la prueba en `Pruebas/`. Lo revisa quien no la escribió.
   Mientras está abierto, etiqueta `en prueba`.
4. Se integra sólo si la compilación automática pasa. Etiqueta `probado` y se
   cierra el issue.

Si el enunciado resulta falso o mal planteado, etiqueta `bloqueado` y se
discute en el issue.

Nada va directo a `main`: una rama por intento, nombrada con el número del
issue (`3-softmax-permutacion`), y un pull request. Los agentes abren pull
requests; no los aprueban ni los integran.

## Reglas

- No modificar `Enunciados/` dentro de un cambio de prueba. Si el enunciado es
  falso, mal tipado o demasiado fuerte, frenar y reportarlo en el issue con el
  contraejemplo o el obstáculo; no debilitarlo, no agregar hipótesis y no
  cambiar definiciones para que cierre.
- Sin `sorry`, `axiom` ni `native_decide` en `main`.
- Antes de definir algo, buscarlo en Mathlib y usarlo si existe. Si se define
  igual, justificar por qué en el docstring.
- Un enunciado debe tener contenido: no reemplazar una estructura por un tipo
  arbitrario, ni una igualdad por `True`, ni probar sólo un caso particular
  bajo el nombre del resultado general.
- Si lo probado es más débil que la fuente, decirlo en el docstring y en el
  pull request, con la diferencia exacta.
- Distinguir en los docstrings lo que afirma la fuente de lo que es
  reconstrucción propia.
- «Probado» significa que `lake build` pasó; pegar la salida en el pull request.
- No hacer `git push --force` sobre `main` ni cambiar la configuración del
  repositorio.

## Comandos

```
lake exe cache get   # baja Mathlib ya compilado
lake build
```
