# Protocolo común — Investigación explicativa

Programa `prog-01`. Este protocolo queda fijo en el tag `inv/prog-01-fase1-base`:
es lo que reciben todos los investigadores.

## Repositorio de referencia

- Repositorio: `lean-gaia` (GitHub `Mainredd/lean-gaia`).
- Commit de referencia: `52e9c8ab3ef370999918a6c45fe84c9dd0f8acb1` (`origin/main`, 2026-11-26, merge del PR #176).
- Rama de integración: `inv/prog-01`, creada desde ese commit. No se modifica `main`, ni `LeanGaia/`, ni `notas/`, ni `paper/`, ni otras auditorías.
- Cada investigador trabaja en un **clon propio** del tag de partida de su fase (`maquinaria/crear_espacio.sh`), en la rama local `inv/prog-01/fase<N>-<Lk>`. El clon contiene sólo esa historia: durante la Fase II, los informes de los demás no existen en tu copia.
- Las fases: I preparación; II informes independientes (L1–L4); III revisión cruzada (L1–L4); IV dictamen (L5); V síntesis.

## Contexto que reciben los investigadores (redacción neutral)

Existe un trabajo previo (repositorio `lean-gaia`) que formaliza en Lean 4 resultados vinculados a GAIA (Mahadevan 2024) y al libro *Categories for AGI* (Mahadevan 2026), con auditorías bibliográficas y propuestas alternativas, entre ellas el uso de 2-categorías. Todas las conclusiones de ese trabajo —el README, `PREGUNTAS.md`, `notas/consultas/`— son afirmaciones revisables, no premisas.

Una cosa es modelar matemáticamente el aprendizaje y otra es comprender por qué los sistemas aprenden. Esta investigación explora qué estructuras, principios y resultados matemáticos podrían contribuir a una teoría explicativa del aprendizaje automático. No se presupone ningún marco: ni GAIA, ni 2-categorías, ni categorías superiores, ni la teoría de categorías.

## Preguntas de partida (no limitan el espacio)

1. ¿Qué distingue una modelización matemática del aprendizaje de una teoría explicativa?
2. ¿Qué fenómenos del aprendizaje automático requieren una explicación matemática más profunda?
3. ¿Qué estructuras matemáticas permiten abordarlos?
4. ¿Qué resultados podrían explicar por qué ciertas arquitecturas aprenden?
5. ¿Cómo se relacionan arquitectura, parametrización, dinámica de entrenamiento, representación de los datos y generalización?
6. ¿Qué aporta la teoría de categorías que no aporten otros marcos?
7. ¿Cuál es la estructura categórica mínima necesaria para representar o explicar ciertos fenómenos?
8. ¿Hay fenómenos genuinamente superiores que no se capturen con estructuras de menor dimensión?
9. ¿Qué propiedades del aprendizaje podrían deducirse, predecirse o caracterizarse con una teoría alternativa?
10. ¿Qué preguntas importantes se dejan de formular al concentrarse en los marcos existentes?

Cada investigador puede reformularlas, reemplazarlas o cuestionar las premisas del programa.

## Reglas epistemológicas

- No asumir que GAIA es correcto ni incorrecto.
- No asumir que las 2-categorías son suficientes, ni que las categorías superiores son necesarias.
- No confundir: complejidad arquitectónica con dimensionalidad categórica; modelización con explicación; optimización con aprendizaje; ajuste de datos con generalización; reformulación con contribución explicativa; formalización en Lean con resultado original.
- No atribuir originalidad sólo porque no se encontraron antecedentes.
- No inventar referencias. Toda referencia va a `REFERENCIAS.toml` (vista legible: `FUENTES.md`) como **verificada** (se leyó la fuente primaria y se indica dónde: arXiv/DOI, sección o teorema) o **pendiente** de verificación.
- No forzar aplicaciones al aprendizaje automático; no descartar resultados negativos ni matemática interesante sin aplicación inmediata.
- **No iniciar formalizaciones en Lean.** No compilar ni editar `LeanGaia/`, ni crear archivos `.lean`.

Cada afirmación sustantiva lleva una etiqueta y el id de su claim (ver «Registro»), por ejemplo `[CONJETURA · L2-C07]`:

| Etiqueta en el informe | `estatus` en `CLAIMS.toml` | Exige |
|---|---|---|
| `[ESTABLECIDO]` | `establecido` | al menos una referencia |
| `[DEMOSTRADO-AQUÍ]` | `demostrado_aqui` | la demostración en el informe |
| `[ARGUMENTO-PARCIAL]` | `argumento_parcial` | decir qué falta |
| `[CONJETURA]` | `conjetura` | |
| `[HIPÓTESIS-DE-TRABAJO]` | `hipotesis_de_trabajo` | |
| `[INTUICIÓN]` | `intuicion` | |
| `[ANALOGÍA]` | `analogia` | |
| `[REFUTADO]` | `refutado` | el contraejemplo o la refutación |

Cuando se afirme que un marco explica un fenómeno, decir qué consecuencia, caracterización, predicción o principio nuevo permite obtener.

## Formato de cada propuesta de investigación

1. Título. 2. Fenómeno o problema de origen. 3. Motivación matemática. 4. Definiciones y estructuras. 5. Hipótesis. 6. Pregunta o conjetura formulada rigurosamente. 7. Resultados existentes relacionados. 8. Ejemplos y contraejemplos. 9. Resultados parciales obtenidos. 10. Dificultades. 11. Estrategias de demostración o refutación. 12. Consecuencias de una respuesta positiva. 13. Consecuencias de una respuesta negativa. 14. Relevancia matemática independiente. 15. Relevancia explicativa para el aprendizaje (si corresponde). 16. Referencias verificadas y pendientes. 17. Madurez (M0–M5).

Madurez: M0 intuición o analogía; M1 pregunta precisa; M2 conjetura con ejemplos no triviales; M3 resultados parciales demostrados; M4 demostración general revisada independientemente; M5 demostración formalizada y verificada. La madurez no mide importancia ni originalidad. En esta investigación los claims llevan M0–M3: M4 y M5 no los asigna ningún investigador.

No hay cantidad mínima de propuestas: calidad antes que cantidad.

Al final del informe, una tabla con cada propuesta evaluada por separado (sin puntaje global) en: novedad potencial, profundidad, solidez, generalización, fertilidad, capacidad explicativa, capacidad predictiva, independencia respecto de GAIA, viabilidad. Escala cualitativa: baja / media / alta / no evaluable, con una línea de justificación.

## Independencia (Fase II)

- No leer, buscar ni pedir los informes de los otros investigadores de esta investigación: ni ramas `inv/prog-01*` (locales o en GitHub), ni los clones de los demás en el disco, ni el chat de la coordinadora. No hacer `git fetch` de nada.
- No hay dirección preferida. No se premia coincidir con nadie. No es obligatorio llegar a una conclusión positiva.
- Las exploraciones no se restringen a los objetivos actuales de LeanGaia.
- Se pueden consultar las fuentes originales (`fuentes/`), el repositorio y bibliografía externa.

## Registro

Cada rol registra su trabajo en archivos que se verifican con scripts
(`maquinaria/verificar_investigacion.py`). Los nombres por fase:

| Fase | Informe | Claims | Referencias | Vista legible de las referencias |
|---|---|---|---|---|
| II (L1–L4) | `INFORME_INDEPENDIENTE.md` | `CLAIMS.toml` (`Lk-C01`) | `REFERENCIAS.toml` | `FUENTES.md` |
| III (L1–L4) | `INFORME_REVISION.md` | `CLAIMS_REVISION.toml` (`Lk-R01`) | `REFERENCIAS_REVISION.toml` | sección «Fuentes» de `INFORME_REVISION.md` |
| IV (L5) | `DICTAMEN.md` | `CLAIMS.toml` (`L5-C01`) | `REFERENCIAS.toml` | `FUENTES.md` |

**Claims.** Una entrada `[[claim]]` por afirmación sustantiva:
`id` (`L1-C01`), `resumen` (una línea), `estatus` (establecido |
demostrado_aqui | argumento_parcial | conjetura | hipotesis_de_trabajo |
intuicion | analogia | refutado), `madurez` (M0–M3), `depende_de` (ids de
claims), `seccion` (dónde está en el informe), `referencias` (claves). El id
aparece en el informe junto a la etiqueta. En la Fase II sólo se depende de
claims propios; desde la Fase III se puede depender de claims de otros informes.

**Referencias.** Una entrada `[[referencia]]` por referencia: `clave`,
`autores`, `titulo`, `anio`, al menos uno de `arxiv`, `doi` o `archivo` (ruta
relativa a la raíz del repositorio, normalmente `fuentes/…`; si una obra no
tiene ninguno, `isbn` o `url`, que no se verifican automáticamente),
`ubicacion` (sección, teorema o página; obligatoria si está verificada) y
`verificacion` (verificada | pendiente). Toda clave citada en un claim existe en
el archivo de referencias, y toda referencia aparece en su vista legible.
La existencia de arXiv y DOI se comprueba con `maquinaria/verificar_referencias.py`.

**Bloques.** Cada informe se escribe en 4 o 5 bloques (el plan va en
`CHECKPOINT.toml`; el sugerido: B1 mapa del terreno y fuentes, B2–B3
propuestas, B4 evaluación y negativos, B5 revisión interna). Al cerrar cada
bloque:
1. actualizar `CHECKPOINT.toml` (`fase`, `bloques_completos`, `bloque_actual`,
   `pendientes`, `estado` = en_progreso | completado | bloqueado);
2. `git commit` en la rama local, con mensaje `Lk: B<n> <qué>`.

Al terminar: correr
`python3 maquinaria/verificar_investigacion.py --fase <N> --rol <Lk> --clon ..`
desde `investigacion_explicativa/` hasta que pase, poner `estado = "completado"`
y commitear. Si algo impide seguir: `estado = "bloqueado"`, el motivo en
`pendientes`, y commit.

**No empujar.** Los investigadores commitean sólo en su clon local (el push está
desactivado). La coordinadora recoge la rama del clon (`maquinaria/congelar.py`).

## Persistencia

- Escribir sólo en el propio directorio `investigacion_explicativa/Lk_.../`.
- Guardar de forma incremental: un commit por bloque como mínimo. No esperar a terminar.
- Si se alcanza un límite de uso: commit inmediato de todo lo parcial, con `CHECKPOINT.toml` al día. Quien retome lee `CHECKPOINT.toml` y el informe parcial y sigue desde `bloque_actual`, sin reescribir los bloques cerrados.
- `INFORME_INDEPENDIENTE.md`, `CLAIMS.toml`, `REFERENCIAS.toml` y `FUENTES.md` quedan congelados al cerrar la Fase II (tag `inv/prog-01/Lk-independiente` y `verificacion/MANIFEST_FASE2.sha256`). Nunca se modifican después; la segunda evaluación va en `INFORME_REVISION.md`.
- Conservar propuestas abandonadas y resultados negativos en una sección `## Abandonado y negativo`, con el motivo.
