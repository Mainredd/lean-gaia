<!-- Generado por scripts/hoja_de_ruta.py; no editar a mano. -->

# Preguntas abiertas

**30 preguntas** · ❓ 25 abierta · 🔄 3 en curso · ✅ 2 resuelta · ✖️ 0 descartada.

Salen de [`preguntas-abiertas.toml`](preguntas-abiertas.toml). Las de origen *informe* las formularon Leonardo y Carina (reconstruidas en el informe de `fuentes/`); las de origen *agente* las propuso un agente y no se trabajan hasta que una persona las aprueba. Cuando la cola de objetivos se vacía, el agente investigador toma la pregunta aprobada de mayor prioridad y la desarma en objetivos (los «pasos»), que entran al ciclo normal.

## Learners como coalgebras (§5.1)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ✅ | **P1** | Establecer una correspondencia precisa entre sistemas de aprendizaje (Fong–Spivak–Tuyéras) y coalgebras de un endofuntor adecuado, por ejemplo $F(X) = X^{A \times B}$ con $c_U(p)(a,b) = U(p,a,b)$, identificando qué noción de morfismo corresponde a cada lado.<br>*Resuelta con Q1.1, Q1.2 y Q1.3, probados. Con $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$ (segunda construcción del informe) la correspondencia es exacta: los aprendices con parámetros $P$ son exactamente las coálgebras sobre $P$, los morfismos de coálgebras son las funciones que preservan $I$, $U$ y $r$, y la equivalencia de Fong–Spivak–Tuyéras es el isomorfismo de coálgebras (Q1.1). Con $X^{A \times B}$ (primera construcción) los morfismos son las funciones que conmutan con $U$, la equivalencia da isomorfismo pero no al revés, y la coálgebra no determina ni $I$ ni $r$ en cuanto $A$ y $B$ no son triviales (Q1.2). La bisimilitud (la mayor bisimulación de Aczel–Mendler) es la igualdad de $I$ y $r$ después de cualquier lista finita de entrenamiento, y los morfismos de coálgebras la preservan (Q1.3).* | alta | construccion | informe | ✅ Q1.1, ✅ Q1.2, ✅ Q1.3 | [#77](https://github.com/Mainredd/lean-gaia/issues/77) |
| ❓ | **P2** | ¿La traducción de learners a coalgebras preserva composición, productos o estructura monoidal? | media | formal | informe | — | — |
| ❓ | **P3** | ¿Existe una construcción inversa (de coalgebras a learners), aunque sea bajo hipótesis restrictivas? | media | formal | informe | — | — |
| ❓ | **P4** | ¿Qué información se pierde al representar un learner como coalgebra? Con $F(X) = (A \to B) \times (X \times A)^{A \times B}$, ¿una coalgebra codifica exactamente implementación, actualización y solicitud? | media | formal | informe | — | — |
| ❓ | **P5** | ¿Qué hipótesis son necesarias para obtener un funtor de retropropagación? | baja | bibliografica | informe | — | — |
| ❓ | **P29** | Contrastar la traducción de aprendices a coálgebras con la literatura sobre máquinas de Mealy, lentes y coálgebras de interfaz: ¿los morfismos de coálgebras de $F(X) = (A \to B) \times (X \times A)^{A \times B}$ y la equivalencia de Fong–Spivak–Tuyéras coinciden con nociones ya estudiadas (por ejemplo, aprendices como lentes parametrizadas, Fong–Johnson 2019)? | media | bibliografica | agente (sin aprobar) | — | — |

## Simplicial y coalgebraico (§5.2–5.3)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ✅ | **P6** | ¿Bajo qué condiciones se relacionan los objetos simpliciales en $\mathrm{Coalg}(F)$ y los diagramas $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ (una coalgebra por grado frente a una por símplice)?<br>*Resuelta con Q6.1, Q6.2 y Q6.3, probados. Pasos: Q6.1 (el olvido $\mathrm{Coalg}(F) \to C$ crea colímites, sin hipótesis sobre $F$), Q6.2 (todo diagrama $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ da un objeto simplicial en $\mathrm{Coalg}(F)$ por extensión de Kan izquierda a lo largo de la proyección, con $\coprod_{\sigma \in X_n} M(\sigma)$ en grado $n$, adjunta a izquierda de la restricción; para $X = \Delta^0$ las dos construcciones coinciden) y Q6.3 (en $\mathrm{Type}$, un objeto simplicial en $\mathrm{Coalg}(F)$ viene de un diagrama sobre $X$ si y sólo si se proyecta sobre $X$ con fibras que son subcoálgebras, y entonces el diagrama son las fibras). Q6.3 responde también la parte «mediante fibras» de P7. Respuesta: las dos construcciones se relacionan siempre, sin hipótesis sobre $F$, por la adjunción $\mathrm{Lan}_\pi \dashv \pi^*$ entre diagramas sobre $X$ y objetos simpliciales en $\mathrm{Coalg}(F)$ (basta que $C$ tenga los coproductos $\coprod_{\sigma \in X_n}$); la construcción por grado es el caso $X = \Delta^0$, donde $\pi^*$ es una equivalencia; y en $\mathrm{Type}$ la imagen de $\mathrm{Lan}_\pi$ son exactamente los objetos simpliciales que se proyectan sobre $X$ con fibras que son subcoálgebras, con el diagrama de fibras como preimagen. Queda abierto, y la pregunta no lo pide: si $\mathrm{Lan}_\pi$ da una equivalencia con los objetos simpliciales sobre $X$ con fibras subcoálgebras (la parte de fibraciones de Grothendieck de P7) y qué pasa fuera de $\mathrm{Type}$.* | alta | formal | informe | ✅ Q6.1, ✅ Q6.2, 📝 Q6.3 | [#89](https://github.com/Mainredd/lean-gaia/issues/89) |
| ❓ | **P7** | ¿Puede la construcción por símplices reconstruirse a partir de la de objetos simpliciales mediante fibras? ¿Hay una formulación natural mediante fibraciones de Grothendieck? | media | formal | informe | — | — |
| ❓ | **P8** | ¿Qué ocurre si diferentes símplices requieren diferentes endofuntores? ¿Cómo se representan las actualizaciones descendentes y ascendentes? | baja | conceptual | informe | — | — |
| ❓ | **P9** | ¿Es demasiado restrictiva la conmutatividad estricta para sistemas reales? Formular una compatibilidad laxa, enriquecida o aproximada. | media | conceptual | informe | — | — |

## Horn filling y aprendizaje (§5.4)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| 🔄 | **P10** | Construir un ejemplo concreto de aprendizaje en el que el filler de un horn pueda calcularse explícitamente y demostrar que corresponde a una actualización conocida.<br>*Desarmada en Q10.1–Q10.4, sobre `Learn` de A5 (GAIA, p. 7: los horns internos $\Lambda^2_1$ son la composición de aprendices de Fong–Spivak–Tuyéras; los externos piden inversas). Q10.1: con error cuadrático, la retropropagación de una capa lineal es la regla delta de Widrow–Hoff. Q10.2: el filler del horn interno de dos capas lineales es la composición, cuya actualización es explícitamente la retropropagación de una red lineal de dos capas, y no es la regla delta del producto. Q10.3: el horn externo $\Lambda^2_0$ con la identidad se llena sólo si el aprendiz no tiene parámetros que aprender (un único parámetro, implementación inyectiva, pedidos sobreyectivos); con aprendizaje real nunca, así que el nervio de `Learn` no es de Kan. Q10.4: los isomorfismos de `Learn` (que incluyen pedidos exóticos, no sólo biyecciones) son exactamente las aristas con las que todo horn $\Lambda^2_0$ se llena de forma única, la versión precisa de «si f es invertible, el horn externo se vuelve interno». Con los cuatro probados, P10 queda respondida: el ejemplo explícito es Q10.2.* | alta | construccion | informe | ✅ Q10.1, 📝 Q10.2, ✅ Q10.3, ✅ Q10.4 | [#96](https://github.com/Mainredd/lean-gaia/issues/96) |
| ❓ | **P11** | Separar existencia, unicidad, selección, computabilidad y optimización de fillers: ¿qué hipótesis dan cada una en un problema de aprendizaje? | media | formal | informe | — | — |
| ❓ | **P12** | ¿Existe un teorema que relacione horns internos con mecanismos tradicionales de aprendizaje y horns externos con mecanismos más generales, o es una interpretación conceptual? | baja | bibliografica | informe | — | — |
| ❓ | **P30** | GAIA dice que llenar el horn externo $\Lambda^2_0$ con $f$ y la identidad es hallar una inversa a izquierda de $f$ «a menos de homotopía». En `Learn`, una categoría ordinaria, esas inversas casi nunca existen (Q10.3). Si se considera la 2-categoría de aprendices (2-celdas: funciones entre parámetros compatibles con $I$, $U$ y $r$, como en `Para` de Fong–Spivak–Tuyéras) o una versión laxa, ¿qué horns externos se llenan a menos de 2-celda, y corresponden a algún mecanismo de aprendizaje (por ejemplo, aprender una inversa)? | media | formal | agente (sin aprobar) | — | — |

## Levantamientos compatibles con coalgebras (§5.5)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| 🔄 | **P13** | ¿Cuándo un filler de los conjuntos simpliciales subyacentes se levanta a un filler que preserve la estructura coalgebraica ($c_B \circ \ell = F(\ell) \circ c_A$)? Condiciones sobre $F$, los morfismos y las coalgebras que garanticen existencia, unicidad o computabilidad.<br>*Desarmada en Q13.1–Q13.3. Q13.1 (unicidad): si $Ui$ tiene levantamientos a lo sumo únicos contra $F(Up)$, todo levantamiento subyacente es morfismo de coálgebras; para $F = \mathrm{id}$, la ortogonalidad en $C$ pasa a $\mathrm{Coalg}(\mathrm{id})$. Q13.2 (aplicación): con $F = \mathrm{id}$ sobre $\mathrm{SSet}$ y nervios (Segal estrictos), todo horn interno con dinámica tiene un único filler de coálgebras, el simplicial; con el horn externo $\Lambda^2_0$ puede no haberlo aun entre nervios. Q13.3 (existencia): la coálgebra de trayectorias $R(Z) = (\prod_{\mathbb N} Z, \text{desplazamiento})$ es adjunta a derecha del olvido, así que levantar contra $R(q)$ en coálgebras equivale a levantar contra $q$ en $C$; en $\mathrm{SSet}$, todo horn con dinámica se llena en $R(Z)$ si $Z$ es de Kan. Junto con T9: la dinámica obstruye sólo cuando el filler no es único y el destino no es libre.* | alta | formal | informe | 📝 Q13.1, 💬 Q13.2, 💬 Q13.3 | [#117](https://github.com/Mainredd/lean-gaia/issues/117) |
| ❓ | **P14** | ¿Existen ya resultados de levantamiento compatibles con coalgebras (sistemas de factorización débil, categorías de modelos, fibraciones en categorías de coalgebras o de diagramas)? | media | bibliografica | informe | — | — |

## Compatibilidad local y ensamblaje global (§5.6)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| 🔄 | **P15** | Aplicar el levantamiento a límites al ensamblaje de módulos: para $P_1 \to P_{12} \leftarrow P_2$ y $F$ que preserva el pullback, la estructura coalgebraica en $P_1 \times_{P_{12}} P_2$ compatible con las proyecciones; identificar cuándo las hipótesis son razonables para aprendizaje.<br>*Desarmada en Q15.1–Q15.3. El hecho general (T5) ya está probado; lo que falta es aplicarlo a aprendices y ver cuándo valen las hipótesis. Q15.1: $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$ preserva pullbacks, así que todo cospan de aprendices se ensambla; no preserva el terminal ni los productos binarios salvo casos triviales, así que la yuxtaposición independiente de dos aprendices no sale de T5 (es el producto monoidal de P2). Q15.2: el ensamblado explícito, que actualiza por componentes; con un solo $F_{A,B}$ los módulos ensamblados implementan la misma función y piden lo mismo sobre los estados compatibles, una limitación que apunta a P8 (endofuntores distintos por símplice). Q15.3: con pares no ordenados ($\mathrm{Sym}^2$, actualización no determinista sin etiquetas) la estructura compatible existe pero no es única y no da el pullback en coálgebras: la hipótesis de preservación no se puede quitar.* | alta | formal | informe | 💬 Q15.1, 💬 Q15.2, 💬 Q15.3 | [#130](https://github.com/Mainredd/lean-gaia/issues/130) |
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
