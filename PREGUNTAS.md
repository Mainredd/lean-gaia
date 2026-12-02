<!-- Generado por scripts/hoja_de_ruta.py; no editar a mano. -->

# Preguntas abiertas

**30 preguntas** · ❓ 22 abierta · 🔄 0 en curso · ✅ 8 resuelta · ✖️ 0 descartada.

Salen de [`preguntas-abiertas.toml`](preguntas-abiertas.toml). Las de origen *informe* las formularon Leonardo y Carina (reconstruidas en el informe de `fuentes/`); las de origen *agente* las propuso un agente y no se trabajan hasta que una persona las aprueba. Cuando la cola de objetivos se vacía, el agente investigador toma la pregunta aprobada de mayor prioridad y la desarma en objetivos (los «pasos»), que entran al ciclo normal.

## Learners como coalgebras (§5.1)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ✅ | **P1** | Establecer una correspondencia precisa entre sistemas de aprendizaje (Fong–Spivak–Tuyéras) y coalgebras de un endofuntor adecuado, por ejemplo $F(X) = X^{A \times B}$ con $c_U(p)(a,b) = U(p,a,b)$, identificando qué noción de morfismo corresponde a cada lado.<br>*Resuelta con Q1.1, Q1.2 y Q1.3, probados. Con $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$ (segunda construcción del informe) la correspondencia es exacta: los aprendices con parámetros $P$ son exactamente las coálgebras sobre $P$, los morfismos de coálgebras son las funciones que preservan $I$, $U$ y $r$, y la equivalencia de Fong–Spivak–Tuyéras es el isomorfismo de coálgebras (Q1.1). Q1.2 caracteriza la pérdida al conservar sólo $U$. Hay aprendices inequivalentes con coálgebras de actualización isomorfas si y sólo si ($A$ es no vacío y $B$ no trivial) o ($A$ es no trivial y $B$ no vacío). En el primer caso pueden diferir sólo en $I$ y en el segundo sólo en $r$. Q1.3 identifica la mayor bisimulación con la igualdad de $I$ y $r$ tras toda lista finita de entrenamiento.* | alta | construccion | informe | ✅ Q1.1, ✅ Q1.2, ✅ Q1.3 | [#77](https://github.com/Mainredd/lean-gaia/issues/77) |
| ❓ | **P2** | ¿La traducción de learners a coalgebras preserva composición, productos o estructura monoidal? | media | formal | informe | — | — |
| ✅ | **P3** | ¿Existe una construcción inversa (de coalgebras a learners), aunque sea bajo hipótesis restrictivas?<br>*Q1.1 da la inversa para $F_{A,B}$ y cada portador $P$. Las proyecciones de $c(p)$ recuperan $I,U,r$. Para el funtor de sola actualización, Q1.2 caracteriza exactamente cuándo dos aprendices inequivalentes pueden inducir coálgebras isomorfas.* | media | formal | informe | — | — |
| ✅ | **P4** | ¿Qué información se pierde al representar un learner como coalgebra? Con $F(X) = (A \to B) \times (X \times A)^{A \times B}$, ¿una coalgebra codifica exactamente implementación, actualización y solicitud?<br>*Q1.1 recupera los tres campos y su equivalencia por biyecciones compatibles. Con $X^{A\times B}$ se conserva $U$. Q1.2 distingue la pérdida de $I$ ($A$ no vacío y $B$ no trivial) y de $r$ ($A$ no trivial y $B$ no vacío). La disyunción caracteriza la existencia de contraejemplos a la recíproca sobre isomorfismos.* | media | formal | informe | — | — |
| ❓ | **P5** | ¿Qué hipótesis son necesarias para obtener un funtor de retropropagación? | baja | bibliografica | informe | — | — |
| ❓ | **P29** | Contrastar la traducción de aprendices a coálgebras con la literatura sobre máquinas de Mealy, lentes y coálgebras de interfaz: ¿los morfismos de coálgebras de $F(X) = (A \to B) \times (X \times A)^{A \times B}$ y la equivalencia de Fong–Spivak–Tuyéras coinciden con nociones ya estudiadas (por ejemplo, aprendices como lentes parametrizadas, Fong–Johnson 2019)?<br>*Spivak, Learners’ Languages, Prop. 2.18, identifica la categoría de aprendices de $A$ a $B$ con coálgebras de un polinomio. Sus morfismos son funciones de parámetros compatibles con $I,U,r$, como en Q1.1. Fong–Johnson, Lenses and Learners, generan su equivalencia con suryecciones compatibles. A5 y Q1.1 usan biyecciones compatibles, que corresponden a isomorfismos de coálgebras.* | media | bibliografica | agente (sin aprobar) | — | — |

## Simplicial y coalgebraico (§5.2–5.3)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ✅ | **P6** | ¿Bajo qué condiciones se relacionan los objetos simpliciales en $\mathrm{Coalg}(F)$ y los diagramas $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ (una coalgebra por grado frente a una por símplice)?<br>*Resuelta con Q6.1, Q6.2 y Q6.3, probados. Pasos: Q6.1 (el olvido $\mathrm{Coalg}(F) \to C$ crea colímites, sin hipótesis sobre $F$), Q6.2 (todo diagrama $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ da un objeto simplicial en $\mathrm{Coalg}(F)$ por extensión de Kan izquierda a lo largo de la proyección, con $\coprod_{\sigma \in X_n} M(\sigma)$ en grado $n$, adjunta a izquierda de la restricción; para $X = \Delta^0$ las dos construcciones coinciden) y Q6.3 (en $\mathrm{Type}$, un objeto simplicial en $\mathrm{Coalg}(F)$ viene de un diagrama sobre $X$ si y sólo si se proyecta sobre $X$ con fibras que son subcoálgebras, y entonces el diagrama son las fibras). Q6.3 responde también la parte «mediante fibras» de P7. Respuesta: las dos construcciones se relacionan siempre, sin hipótesis sobre $F$, por la adjunción $\mathrm{Lan}_\pi \dashv \pi^*$ entre diagramas sobre $X$ y objetos simpliciales en $\mathrm{Coalg}(F)$ (basta que $C$ tenga los coproductos $\coprod_{\sigma \in X_n}$); la construcción por grado es el caso $X = \Delta^0$, donde $\pi^*$ es una equivalencia; y en $\mathrm{Type}$ la imagen de $\mathrm{Lan}_\pi$ son exactamente los objetos simpliciales que se proyectan sobre $X$ con fibras que son subcoálgebras, con el diagrama de fibras como preimagen. Queda abierto, y la pregunta no lo pide: si $\mathrm{Lan}_\pi$ da una equivalencia con los objetos simpliciales sobre $X$ con fibras subcoálgebras (la parte de fibraciones de Grothendieck de P7) y qué pasa fuera de $\mathrm{Type}$.* | alta | formal | informe | ✅ Q6.1, ✅ Q6.2, ✅ Q6.3 | [#89](https://github.com/Mainredd/lean-gaia/issues/89) |
| ❓ | **P7** | ¿Puede la construcción por símplices reconstruirse a partir de la de objetos simpliciales mediante fibras? ¿Hay una formulación natural mediante fibraciones de Grothendieck? | media | formal | informe | — | — |
| ❓ | **P8** | ¿Qué ocurre si diferentes símplices requieren diferentes endofuntores? ¿Cómo se representan las actualizaciones descendentes y ascendentes? | baja | conceptual | informe | — | — |
| ❓ | **P9** | ¿Es demasiado restrictiva la conmutatividad estricta para sistemas reales? Formular una compatibilidad laxa, enriquecida o aproximada. | media | conceptual | informe | — | — |

## Horn filling y aprendizaje (§5.4)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ✅ | **P10** | Construir un ejemplo concreto de aprendizaje en el que el filler de un horn pueda calcularse explícitamente y demostrar que corresponde a una actualización conocida.<br>*Q10.1–Q10.4 están probados sobre representantes de `Learn` módulo equivalencia. Q10.1 identifica la regla delta de una capa. Q10.2 calcula el filler interno de dos capas y verifica $I,U,r$ en las coordenadas canónicas $(W_1,W_2)$. El producto actualizado puede diferir del paso delta sobre $W_2W_1$. Q10.3 caracteriza el relleno del horn externo con $h=\mathrm{id}_A$ por la existencia de una inversa a izquierda. Q10.4 caracteriza los isomorfismos por el relleno único para todo $h$. Construir el nervio simplicial de la categoría cociente de `Learn` queda fuera de estos resultados.* | alta | construccion | informe | ✅ Q10.1, ✅ Q10.2, ✅ Q10.3, ✅ Q10.4 | [#96](https://github.com/Mainredd/lean-gaia/issues/96) |
| ❓ | **P11** | Separar existencia, unicidad, selección, computabilidad y optimización de fillers: ¿qué hipótesis dan cada una en un problema de aprendizaje? | media | formal | informe | — | — |
| ❓ | **P12** | ¿Existe un teorema que relacione horns internos con mecanismos tradicionales de aprendizaje y horns externos con mecanismos más generales, o es una interpretación conceptual? | baja | bibliografica | informe | — | — |
| ❓ | **P30** | GAIA interpreta el horn externo $\Lambda^2_0$ con $f$ y $h=\mathrm{id}_A$ como una inversa a izquierda a menos de homotopía. Q10.3 caracteriza la inversa en la categoría ordinaria de aprendices. Si se usan las 2-celdas de aprendices de Spivak, funciones entre parámetros que respetan $I,U,r$, ¿qué horns externos se llenan a menos de una 2-celda y qué actualización describen? | media | formal | agente (sin aprobar) | — | — |

## Levantamientos compatibles con coalgebras (§5.5)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ✅ | **P13** | ¿Bajo qué condiciones sobre $F$, los morfismos y las coálgebras se puede demostrar la existencia y unicidad de levantamientos que satisfagan $c_B\circ\ell=F(\ell)\circ c_A$?<br>*Q13.1 da una condición suficiente. Si $Ui$ admite a lo sumo un levantamiento contra $F(Up)$ en cada cuadrado, todo levantamiento subyacente de un cuadrado de coálgebras es compatible. La ortogonalidad adicional de $Ui$ y $Up$ da existencia y unicidad. Para $F=\mathrm{id}$ basta esa ortogonalidad. En Q13.2 los horns internos tienen relleno único para morfismos entre conjuntos simpliciales de Segal estrictos con endomorfismos. Un horn externo de dimensión dos puede tener rellenos simpliciales y ninguno compatible. Q13.3 usa el adjunto derecho colibre $R$ del olvido para $F=\mathrm{id}$ y productos numerables. La propiedad de levantamiento contra $R(q)$ equivale a la propiedad subyacente contra $q$. En particular, para $Z$ de Kan, los horns de dimensión positiva con dinámica compatible se extienden a $R(Z)$. La computabilidad planteada en el informe queda abierta.* | alta | formal | informe | ✅ Q13.1, ✅ Q13.2, ✅ Q13.3 | [#117](https://github.com/Mainredd/lean-gaia/issues/117) |
| ❓ | **P14** | ¿Existen ya resultados de levantamiento compatibles con coalgebras (sistemas de factorización débil, categorías de modelos, fibraciones en categorías de coalgebras o de diagramas)? | media | bibliografica | informe | — | — |

## Compatibilidad local y ensamblaje global (§5.6)

| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |
|---|---|---|---|---|---|---|---|
| ✅ | **P15** | Aplicar el levantamiento a límites al ensamblaje de módulos: para $P_1 \to P_{12} \leftarrow P_2$ y $F$ que preserva el pullback, la estructura coalgebraica en $P_1 \times_{P_{12}} P_2$ compatible con las proyecciones; identificar cuándo las hipótesis son razonables para aprendizaje.<br>*Q15.1–Q15.3 están probados. El funtor $F_{A,B}$ preserva todos los pullbacks. Si $A,B$ son no vacíos y alguno no trivial, falla la preservación de $1\times1$, de modo que T5 no garantiza en general el ensamblaje sobre un producto independiente. Q15.2 construye el aprendiz sobre el pullback de parámetros. En estados compatibles coinciden las implementaciones y los pedidos, y las actualizaciones se hacen por componentes. Q15.3 exhibe un pullback que $\mathrm{Sym}^2$ no preserva. Admite dos dinámicas compatibles distintas y ninguna estructura compatible satisface la propiedad universal.* | alta | formal | informe | ✅ Q15.1, ✅ Q15.2, ✅ Q15.3 | [#130](https://github.com/Mainredd/lean-gaia/issues/130) |
| ✅ | **P16** | ¿La compatibilidad por pares es suficiente para la compatibilidad global? Si no, construir un contraejemplo.<br>*Q16.1 prueba que las ecuaciones en las aristas bastan para comprobar una familia dada. Para la existencia, Q16.2 identifica por la diagonal los estados globales del triángulo torcido con los puntos fijos del automorfismo $s$. La inversión de un bit oculto carece de puntos fijos. Q16.3 prueba que un grafo simple conexo es un árbol si y sólo si, en todo diagrama compatible por pares, todo estado local se extiende a uno global. En presencia de un ciclo hay un contraejemplo booleano con restricciones biyectivas. Q16.4 trata la dinámica del límite. Si $C$ tiene objeto terminal y pullbacks y $F$ preserva todos los pullbacks de $C$, los límites conexos finitos tienen una única estructura compatible y el olvido los preserva.* | alta | formal | informe | ✅ Q16.1, ✅ Q16.2, ✅ Q16.3, ✅ Q16.4 | [#147](https://github.com/Mainredd/lean-gaia/issues/147) |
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
