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
2. Pull request que agrega el enunciado en `Enunciados/`, en una rama que
   empieza con el número del issue. Integrarlo es aprobarlo: lo integra una
   de las dos personas del proyecto, nunca un agente. Al integrarse, el issue
   pasa solo a `enunciado aprobado`.
3. Esa etiqueta avisa a T3 Code, que abre un agente para escribir la prueba
   (ver «Cómo trabaja el agente de pruebas»). Al abrir el pull request de la
   prueba, el issue pasa solo a `en prueba`.
4. El pull request de la prueba se integra solo si la compilación automática
   pasa: compila, sin `sorry` ni axiomas fuera de los estándar, y cada teorema
   prueba un enunciado de `Enunciados/`. No necesita revisión humana. Al
   integrarse, el issue pasa a `probado` y se cierra.

Si el enunciado resulta falso o mal planteado, etiqueta `bloqueado` y se
discute en el issue. Si el agente no logra cerrar la prueba, etiqueta
`trabado`; para reintentar, sacar `trabado` y volver a poner
`enunciado aprobado`.

Nada va directo a `main`: una rama por intento, nombrada con el número del
issue (`3-softmax-permutacion`), y un pull request. Un pull request es de
enunciado o de prueba, nunca de las dos cosas (la compilación lo rechaza).

## Modo noche (temporal)

Mientras la tarea «Lean GAIA: turno noche» de T3 Code esté activa, un agente
redacta los enunciados de los issues en `enunciado en discusión` (hasta 4 a la
vez, sobre objetivos independientes; etiqueta candado `redactando`) e **integra
su propio pull request de enunciado** si la compilación pasa. Las pruebas
también corren en paralelo (etiqueta candado `probando`). Cada agente trabaja en
archivos propios; si su pull request choca con otro ya integrado, rebasea y
resuelve conservando los dos cambios. A
esos issues les pone `enunciado sin revisar`: las personas los revisan después
y sacan la etiqueta. Si un enunciado resulta mal planteado, se corrige en un
pull request nuevo (y la prueba, si ya existe, se rehace). Fuera del modo
noche vale el paso 2: sólo una persona integra enunciados.

## Modo proactivo: preguntas abiertas, auditoría y descomposición

`preguntas-abiertas.toml` (se ve en `PREGUNTAS.md`) es la lista de preguntas a
resolver. Estas tareas de T3 Code mantienen el trabajo en movimiento cuando la
cola se vacía:

1. **Auditor externo.** Un modelo de otro proveedor revisa cada enunciado con
   `enunciado sin revisar` contra su fuente: si es fiel, comenta y pone
   `auditado`; si no, comenta el problema, pone `auditoría: problema` y abre un
   issue «Corregir enunciado de <ID>» con la etiqueta `corregir`. La auditoría no reemplaza la revisión
   humana: `enunciado sin revisar` sólo lo saca una persona. Los issues
   «Corregir enunciado de <ID>» los toma una tarea propia, con el modelo más
   fuerte: primero decide si el auditor tiene razón (si no, cierra el issue y
   lo explica) y, si la tiene, corrige el enunciado en un PR de enunciado.
2. **Reintento.** Un objetivo `trabado` recibe primero un segundo intento de
   prueba con un modelo más fuerte. Si tampoco sale, queda con `trabado` y
   `reintentado`.
3. **Descomposición.** Un objetivo con `trabado` y `reintentado` se parte en lemas intermedios: cada
   lema es un objetivo nuevo en `hoja-de-ruta.toml` (id `<ID>.<n>`, misma
   etapa, `depende` entre ellos) con su issue en `enunciado en discusión`; el
   objetivo original pasa a depender de sus lemas y se le sacan `trabado` y
   `reintentado`.
4. **Investigador.** Si no hay objetivos esperando enunciado ni prueba, toma la
   pregunta **aprobada** de mayor prioridad (después, la de número más bajo),
   la pasa a `en curso` con un issue de seguimiento (etiqueta
   `pregunta abierta`) y la desarma en 1 a 4 objetivos concretos con
   `pregunta = "P<n>"` (ids `Q<n>.<m>`, etapa de la pregunta más cercana), cada
   uno con su issue en `enunciado en discusión`. Si la pregunta no cabe en un
   teorema (bibliográfica o conceptual), escribe lo encontrado en
   `notas/preguntas/P<n>.md` y lo resume en `notas`. Cuando todos sus pasos
   están probados, o la nota responde la pregunta, la marca `resuelta`.
   Puede **proponer** preguntas nuevas que encuentre en las fuentes (como mucho
   3 por noche) con `origen = "agente"` y `aprobada = false`: ésas no se
   trabajan hasta que una persona las aprueba.

Disparo: cada tarea de T3 arranca con un aviso de GitHub y trabaja sólo sobre
el issue o PR de ese aviso: `enunciado en discusión` → redactar; `corregir` →
corregir; `enunciado aprobado` → probar; `trabado` → reintentar; PR «Enunciado
#N» integrado → auditar; PR «Prueba #N» integrado → catálogo y paper; etiqueta
`pedir investigador` en el issue #155 → investigador (la pone quien ve la cola
por debajo de 4 o un objetivo `reintentado`). Los PR de prueba se titulan
«Prueba #N: <ID> <título>». Un vigía corre una vez por hora y sólo vuelve a
disparar lo que quedó varado.

Modelos (se configuran en cada tarea de T3, no en el proyecto): Fable 5.2
redacta enunciados (high), los corrige (xhigh), reintenta los trabados (high)
e investiga (high); Opus 5.5 high prueba y actualiza el catálogo; Sonnet 5.5
coordina la auditoría, y el auditor es GPT-6.2 Astra high, de otro proveedor.

Los cambios a `hoja-de-ruta.toml` y `preguntas-abiertas.toml` van en su propio
pull request (sin Lean), con integración automática.

## Cómo trabaja el agente de pruebas

1. Leer el issue y el enunciado aprobado en `Enunciados/`.
2. Rama `N-prueba-<nombre>` desde `main` actualizado. Escribir la prueba en
   `LeanGaia/Pruebas/`, como `theorem nombre : Nombre := ...`, y agregar el
   `import` en `LeanGaia.lean` si el archivo es nuevo.
3. Antes de abrir el pull request, correr `lake build` y
   `lake env lean scripts/Verificar.lean`; las dos tienen que pasar.
4. Abrir el pull request con `Closes #N`, la salida de `lake build` y, si lo
   probado es más débil que la fuente, la diferencia exacta. Activar la
   integración automática: `gh pr merge --auto --merge`.
5. Si el enunciado es falso: comentar el contraejemplo en el issue, etiqueta
   `bloqueado`, sin pull request. Si después de intentarlo en serio no cierra:
   comentar qué se intentó y dónde se traba, etiqueta `trabado`.

## Hoja de ruta

`hoja-de-ruta.toml` lista todos los objetivos; el README se genera con
`python3 scripts/hoja_de_ruta.py`. El estado no se escribe a mano: sale del
código Lean. Quien escribe un enunciado completa, en el mismo pull request, el campo `lean`
del objetivo con el nombre completo de la `Prop` (por ejemplo
`LeanGaia.Iteraciones.SemiconjIterado`). Nadie más edita el README a mano ni lo
regenera en un pull request de enunciado o de prueba (dos pull requests a la
vez chocarían): una tarea de T3 Code lo regenera cada hora en su propio pull
request, llamado «Hoja de ruta: actualizar».

## Biblioteca y paper

Inspirado en el esquema de [`openai/math`](https://github.com/openai/math).

- `CONTENTS.md`: catálogo navegable de resultados (enunciado, Lean, fuente,
  issue). `formalization.yaml`: catálogo formal (esquema mathlib-initiative
  v0.4). `history.md`: qué se integró y cuándo. Los tres, la hoja de ruta del
  README y `paper/generado/` salen de `python3 scripts/hoja_de_ruta.py`; no se
  editan a mano.
- `paper/`: un único paper acumulativo **en inglés** (`paper/paper.pdf`). Cada
  resultado probado tiene su sección en `paper/resultados/<ID>.tex`, con el
  formato de `T3.tex`: `\subsection`, `theorem` con el enunciado, una línea de
  interpretación, la prueba informal (fiel a la prueba en Lean, sin pasos que
  Lean no haga), un párrafo «Formalization» con `\leanref` al enunciado y a la
  prueba, y `\unreviewed` al final mientras ninguna persona la haya revisado. Los nombres de
  Lean y Mathlib van con `\lean{...}` (se cortan en los puntos), no con `\texttt`.
  Compilar con `cd paper && latexmk -pdf -jobname=paper main.tex`.
- La prosa del paper y la regeneración las hace la tarea horaria de T3 Code, en
  su propio pull request («Hoja de ruta: actualizar»): nadie las incluye en un
  pull request de enunciado o de prueba.
- Un resultado lleva paper propio sólo si lo deciden las personas del proyecto
  (por ejemplo T2, T8 o T9). Va en `preprints/<ID>-<slug>/` con `main.tex`,
  `article.pdf` y un `README.md` con la cita en BibTeX, como en `openai/math`.

## Reglas

- No modificar `Enunciados/` dentro de un cambio de prueba. Si el enunciado es
  falso, mal tipado o demasiado fuerte, frenar y reportarlo en el issue con el
  contraejemplo o el obstáculo; no debilitarlo, no agregar hipótesis y no
  cambiar definiciones para que cierre.
- Sin `sorry`, `axiom` ni `native_decide` en `main`.
- En `Pruebas/`, todo lema auxiliar es `private`: los teoremas públicos son sólo
  los que prueban un enunciado (`scripts/Verificar.lean` lo exige).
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
  repositorio, la compilación automática ni `scripts/`.

## Comandos

```
lake exe cache get   # baja Mathlib ya compilado
lake build
lake env lean scripts/Verificar.lean   # axiomas y enunciados de cada prueba
python3 scripts/hoja_de_ruta.py        # regenera la hoja de ruta del README
```
