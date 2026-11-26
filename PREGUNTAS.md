<!-- Generado por scripts/hoja_de_ruta.py; no editar a mano. -->

# Preguntas abiertas

**29 preguntas** · ❓ 28 abierta · 🔄 1 en curso · ✅ 0 resuelta · ✖️ 0 descartada.

Salen de [`preguntas-abiertas.toml`](preguntas-abiertas.toml). Las de origen *informe* las formularon Leonardo y Carina (reconstruidas en el informe de `fuentes/`); las de origen *agente* las propuso un agente y no se trabajan hasta que una persona las aprueba. Cuando la cola de objetivos se vacía, el agente investigador toma la pregunta aprobada de mayor prioridad y la desarma en objetivos (los «pasos»), que entran al ciclo normal.

## Learners como coalgebras (§5.1)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| 🔄 | **P1** | Establecer una correspondencia precisa entre sistemas de aprendizaje (Fong–Spivak–Tuyéras) y coalgebras de un endofuntor adecuado, por ejemplo $F(X) = X^{A \times B}$ con $c_U(p)(a,b) = U(p,a,b)$, identificando qué noción de morfismo corresponde a cada lado.<br>*Desarmada en Q1.1 (aprendices ↔ coálgebras de $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$: biyección, morfismos que preservan $I$, $U$, $r$, y equivalencia de Fong–Spivak–Tuyéras = isomorfismo de coálgebras), Q1.2 (coálgebra de actualización $X^{A \times B}$: morfismos, y no determina ni $I$ ni $r$) y Q1.3 (bisimilitud = equivalencia de comportamiento bajo entrenamiento). Con las tres probadas, P1 queda respondida: la segunda construcción del informe es una correspondencia exacta y la primera pierde $I$ y $r$.* | alta | construccion | informe | ✅ Q1.1, ✅ Q1.2, 📝 Q1.3 | [#77](https://github.com/Mainredd/lean-gaia/issues/77) |
| ❓ | **P2** | ¿La traducción de learners a coalgebras preserva composición, productos o estructura monoidal? | media | formal | informe | — | — |
| ❓ | **P3** | ¿Existe una construcción inversa (de coalgebras a learners), aunque sea bajo hipótesis restrictivas? | media | formal | informe | — | — |
| ❓ | **P4** | ¿Qué información se pierde al representar un learner como coalgebra? Con $F(X) = (A \to B) \times (X \times A)^{A \times B}$, ¿una coalgebra codifica exactamente implementación, actualización y solicitud? | media | formal | informe | — | — |
| ❓ | **P5** | ¿Qué hipótesis son necesarias para obtener un funtor de retropropagación? | baja | bibliografica | informe | — | — |
| ❓ | **P29** | Contrastar la traducción de aprendices a coálgebras con la literatura sobre máquinas de Mealy, lentes y coálgebras de interfaz: ¿los morfismos de coálgebras de $F(X) = (A \to B) \times (X \times A)^{A \times B}$ y la equivalencia de Fong–Spivak–Tuyéras coinciden con nociones ya estudiadas (por ejemplo, aprendices como lentes parametrizadas, Fong–Johnson 2019)? | media | bibliografica | agente (sin aprobar) | — | — |

## Simplicial y coalgebraico (§5.2–5.3)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ❓ | **P6** | ¿Bajo qué condiciones se relacionan los objetos simpliciales en $\mathrm{Coalg}(F)$ y los diagramas $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ (una coalgebra por grado frente a una por símplice)? | alta | formal | informe | — | — |
| ❓ | **P7** | ¿Puede la construcción por símplices reconstruirse a partir de la de objetos simpliciales mediante fibras? ¿Hay una formulación natural mediante fibraciones de Grothendieck? | media | formal | informe | — | — |
| ❓ | **P8** | ¿Qué ocurre si diferentes símplices requieren diferentes endofuntores? ¿Cómo se representan las actualizaciones descendentes y ascendentes? | baja | conceptual | informe | — | — |
| ❓ | **P9** | ¿Es demasiado restrictiva la conmutatividad estricta para sistemas reales? Formular una compatibilidad laxa, enriquecida o aproximada. | media | conceptual | informe | — | — |

## Horn filling y aprendizaje (§5.4)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ❓ | **P10** | Construir un ejemplo concreto de aprendizaje en el que el filler de un horn pueda calcularse explícitamente y demostrar que corresponde a una actualización conocida. | alta | construccion | informe | — | — |
| ❓ | **P11** | Separar existencia, unicidad, selección, computabilidad y optimización de fillers: ¿qué hipótesis dan cada una en un problema de aprendizaje? | media | formal | informe | — | — |
| ❓ | **P12** | ¿Existe un teorema que relacione horns internos con mecanismos tradicionales de aprendizaje y horns externos con mecanismos más generales, o es una interpretación conceptual? | baja | bibliografica | informe | — | — |

## Levantamientos compatibles con coalgebras (§5.5)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ❓ | **P13** | ¿Cuándo un filler de los conjuntos simpliciales subyacentes se levanta a un filler que preserve la estructura coalgebraica ($c_B \circ \ell = F(\ell) \circ c_A$)? Condiciones sobre $F$, los morfismos y las coalgebras que garanticen existencia, unicidad o computabilidad. | alta | formal | informe | — | — |
| ❓ | **P14** | ¿Existen ya resultados de levantamiento compatibles con coalgebras (sistemas de factorización débil, categorías de modelos, fibraciones en categorías de coalgebras o de diagramas)? | media | bibliografica | informe | — | — |

## Compatibilidad local y ensamblaje global (§5.6)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ❓ | **P15** | Aplicar el levantamiento a límites al ensamblaje de módulos: para $P_1 \to P_{12} \leftarrow P_2$ y $F$ que preserva el pullback, la estructura coalgebraica en $P_1 \times_{P_{12}} P_2$ compatible con las proyecciones; identificar cuándo las hipótesis son razonables para aprendizaje. | alta | formal | informe | — | — |
| ❓ | **P16** | ¿La compatibilidad por pares es suficiente para la compatibilidad global? Si no, construir un contraejemplo. | alta | formal | informe | — | — |
| ❓ | **P17** | ¿Qué obstrucciones al ensamblaje aparecen en dimensiones superiores, y qué papel juegan los ciclos del complejo simplicial? | media | formal | informe | — | — |
| ❓ | **P18** | ¿Puede medirse la incompatibilidad mediante cohomología de Čech? ¿Puede usarse esa medida como regularización durante el entrenamiento? | baja | conceptual | informe | — | — |

## Homotopía y equivalencia de modelos (§5.7)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ❓ | **P19** | ¿Dos parametrizaciones que implementan la misma función son bisimilares? | media | formal | informe | — | — |
| ❓ | **P20** | ¿Dos modelos bisimilares determinan objetos simpliciales homotópicamente equivalentes? ¿Puede construirse una homotopía compatible con las estructuras coalgebraicas? | baja | formal | informe | — | — |
| ❓ | **P21** | ¿Puede interpretarse una trayectoria de entrenamiento como una homotopía simplicial? (No asumirlo: construir el objeto y demostrar la relación.) | baja | conceptual | informe | — | — |

## Extensiones de Kan y generalización (§5.8)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ❓ | **P22** | ¿Bajo qué condiciones es estable una extensión de Kan en categorías enriquecidas métricas? ¿Preserva condiciones de Lipschitz? | media | formal | informe | — | — |
| ❓ | **P23** | ¿Existe una relación cuantitativa entre la propiedad universal de una extensión de Kan y el riesgo de predicción? | baja | conceptual | informe | — | — |

## El 2-símplice con pérdidas cuadráticas (§6–§7)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ❓ | **P24** | En el 2-símplice con pérdidas cuadráticas: ¿cuándo existen funciones de pérdida locales compatibles con las restricciones? | alta | formal | informe | — | — |
| ❓ | **P25** | ¿Puede reconstruirse una función de pérdida global a partir de pérdidas locales compatibles? | alta | formal | informe | — | — |
| ❓ | **P26** | Recíproco de T4: ¿bajo qué hipótesis de compatibilidad y reconstrucción los equilibrios locales provienen de un equilibrio global? | alta | formal | informe | — | — |
| ❓ | **P27** | A partir de puntos fijos locales compatibles (T7), ¿existe un estado global? ¿Con qué límite o hipótesis de ensamblaje? | alta | formal | informe | — | — |
| ❓ | **P28** | Convergencia simultánea de los módulos del 2-símplice y estabilidad bajo perturbaciones de las restricciones. | media | formal | informe | — | — |
