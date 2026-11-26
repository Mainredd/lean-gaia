# Notas

Material de trabajo. Nada de lo que está acá es un resultado verificado: lo
verificado es lo que compila en `LeanGaia/`.

## `libro/`

Una nota por capítulo de *Categories for AGI* (36 notas y un mapa). Empezar por
[`libro/Libro - Mapa del libro.md`](libro/Libro%20-%20Mapa%20del%20libro.md).

- **Estado:** extracción asistida por agentes el 2026-11-25, sin revisión humana.
  Sólo tres notas (capítulos 03, 06 y 08) fueron leídas enteras por el agente
  que coordinó la extracción.
- **Verificado por script:** toda definición, teorema, proposición, lema,
  corolario, ejemplo y observación numerados del texto figura en la nota de su
  capítulo. La fidelidad de cada fórmula no fue verificada.
- El libro no numera capítulos; el número del nombre de archivo (00–35) es
  editorial.
- Los «POSIBLE ERROR» de las notas son marcas de los agentes, sin auditar.
- Sin extraer: bibliografía (pp. 463–471) e índice temático (pp. 477–478).
- Son copias de las notas del vault de la tesis, con los enlaces internos
  convertidos a enlaces relativos. Los enlaces a notas que no están en este
  repositorio quedaron como texto entre «».

## `consultas/`

Respuestas a preguntas concretas surgidas durante el trabajo.

- [`01-libro-y-paper.md`](consultas/01-libro-y-paper.md): relación entre el
  libro y el paper GAIA; qué corrigió, qué retiró y qué reemplazó el autor.
- [`02-auditoria-catagi-y-mathlib.md`](consultas/02-auditoria-catagi-y-mathlib.md):
  qué prueba de verdad el repositorio `catagi` y qué existe ya en Mathlib.
- [`03-auditoria-literatura-independiente.md`](consultas/03-auditoria-literatura-independiente.md):
  auditoría bibliográfica independiente de GAIA (§8 y Fase 1 del informe) sobre
  las líneas `L1–L8` y `E6`.
