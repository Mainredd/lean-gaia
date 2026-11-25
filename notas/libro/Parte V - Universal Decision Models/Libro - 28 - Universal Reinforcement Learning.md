---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Universal Reinforcement Learning"
parte: "V — Universal Decision Models"
paginas: "423–426"
estado: "extracción asistida; sin revisión del tesista"
---

# Universal Reinforcement Learning

> Fuente: Mahadevan, *Categories for AGI*, pp. 423–426. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Especializa Universal Decision Models al aprendizaje por refuerzo. Usa coálgebras para especificar la dinámica y da una construcción exacta de un *Bellman backup* como extensión de Kan derecha puntual para un MDP finito descontado. Separa esa identificación categórica del teorema métrico de punto fijo, de la equivalencia de comportamientos y de las garantías de los algoritmos con muestras.

## Estructura

- Coalgebraic Dynamics (423).
- The Bellman Backup as a Pointwise Right Kan Extension (423–424).
- Exact and Sample-Based Computation (424–425).
- Behavioral Equivalence and Abstraction; Final Coalgebras and Coinduction (425).
- Information Fields and URL (425–426); Summary; Suggested Reading (426).

## Definiciones

- **(sin número, p. 423) — $F$-coalgebra.** Para un endofuntor $F:\mathcal C\to\mathcal C$, es un par $(X,\alpha)$ con $\alpha:X\to F(X)$.
- **(sin número, p. 423) — Coalgebra morphism.** Un morfismo $h:(X,\alpha)\to(Y,\beta)$ es una flecha subyacente $h:X\to Y$ tal que $F(h)\circ\alpha=\beta\circ h$. Los dos recorridos del cuadrado van de $X$ a $F(Y)$. La estructura modela la observación y continuación de un paso; cambiar de tipo de sistema puede requerir cambiar $F$.
- **(sin número, p. 425) — Probabilistic MDP bisimulation.** Exige coincidencia de recompensas inmediatas y de probabilidades de transición agregadas por las clases de equivalencia. El capítulo no da ecuaciones más detalladas para el emparejamiento de acciones. Igualdad de $V^*$ es estrictamente más débil; el cociente por su núcleo solo conserva el valor óptimo. Recuperar un cociente de bisimulación mediante un *semantic kernel* exige probes que separen las observaciones de recompensa y transición pertinentes.
- **(sin número, p. 425) — Final $F$-coalgebra.** Objeto terminal de $\mathrm{Coalg}(F)$, si existe: cada $F$-coálgebra tiene un único morfismo hacia ella. Esos morfismos dan la semántica canónica de *unfolding*.
- **(sin número, pp. 425–426) — Information structure.** Especifica qué componente observa qué variables o mensajes y qué actualizaciones locales están permitidas.

## Resultados

**Teorema 29 (p. 424) — Discounted Bellman fixed point.** Para el MDP finito $M=(S,\{A_s\}_{s\in S},P,r,\gamma)$, con conjuntos de acciones finitos no vacíos, recompensas esperadas acotadas y $0\le\gamma<1$, el operador de optimalidad $T$ es una $\gamma$-contracción en norma supremo. Tiene un único punto fijo acotado $V^*$ y $T^nV_0\to V^*$ para todo $V_0$ acotado.

**Prueba en el libro:** completa. La desigualdad para máximos y la estocasticidad de $P$ dan $\|TV-TW\|_\infty\le\gamma\|V-W\|_\infty$. El espacio normado de funciones acotadas sobre $S$ es completo; se aplica el teorema de punto fijo de Banach. El libro identifica el argumento como el estándar de programación dinámica (Sutton y Barto, 1998).

**Lema de Lambek (sin número, p. 425).** El morfismo de estructura de una coálgebra final es un isomorfismo. El enunciado presupone que la coálgebra final existe.

**Prueba en el libro:** ausente. No se construye el inverso ni se da un criterio de existencia.

## Construcciones y ejemplos clave

- **MDP estocástico finito con conjunto de acciones común $A$ (p. 423):** $\alpha:S\longrightarrow(\mathcal D(\mathbb R\times S))^A$, con $\mathcal D$ un funtor de distribuciones finitas elegido. Codifica las leyes conjuntas de recompensa y sucesor indexadas por acción, no el criterio de optimalidad, el descuento, la política ni el algoritmo.
- **Probes y *backup* (pp. 423–424):** $\mathcal P$ es discreta con un objeto $q_{s,a}$ por par admisible. $\mathcal C$ contiene esos objetos, los estados $s$ y flechas $s\to q_{s,a}$ para $a\in A_s$; $R:\mathcal P\hookrightarrow\mathcal C$ es la inclusión. $\mathcal E$ es la categoría delgada de reales extendidos con orden numérico inverso (el límite de una familia finita no vacía es su máximo). Para $V$ acotada se define $F_V:\mathcal P\to\mathcal E$ por $F_V(q_{s,a})=r(s,a)+\gamma\sum_{s'}P(s'\mid s,a)V(s')$. Como $(s\downarrow R)$ es discreta con un objeto por acción,
  $$
  (\operatorname{Ran}_R F_V)(s)=\lim_{(s\to Rq)\in(s\downarrow R)}F_V(q)=\max_{a\in A_s}\left\{r(s,a)+\gamma\sum_{s'}P(s'\mid s,a)V(s')\right\}=T(V)(s).
  $$
  La optimalidad añade la ecuación $V^*=T(V^*)=\operatorname{Ran}_R F_{V^*}|_S$; no es parte de la propiedad universal del *backup*.
- **Cómputo (pp. 424–425):** *value iteration* exacta itera $T$; *policy iteration* exacta alcanza una política estacionaria óptima con las hipótesis finitas usuales y desempate apropiado. Ambas tienen el mismo $V^*$ por resultados clásicos. *Monte Carlo* de retornos completos puede ser insesgado para una política fija con muestreo adecuado; los blancos TD con *bootstrapping* no necesariamente. La convergencia tabular de Q-learning requiere hipótesis de visitas y tamaños de paso; la aproximación no lineal puede invalidarla.

## Afirmaciones programáticas y evidencia empírica

URL propone una secuencia de especificación: declarar dinámica coalgebraica, probes y estructura de información; fijar hipótesis analíticas de la aplicación; derivar semántica de valor o de comportamiento. La coinducción métrica da principios para conjuntos cerrados invariantes de aplicaciones contractivas; interpretar así la iteración descontada no reemplaza la prueba de Banach (pp. 425–426).

## Cautelas del propio autor

- La existencia de coálgebra final y su cálculo no son automáticos. Límites y colímites en $\mathrm{Coalg}(F)$ requieren hipótesis sobre $F$ y la base; para funtores probabilísticos, la preservación de *weak pullbacks* incide en los resultados de bisimulación (p. 425).
- Los homomorfismos MDP o PSR requieren identidades, composición y ecuaciones de preservación precisas; la sobreyectividad sola no garantiza preservar valor (p. 425).
- Un diagrama de dependencias no prueba solvencia ni convergencia descentralizada o asíncrona: hacen falta operadores y condiciones de retardo, cobertura, contracción o aproximación estocástica. No se afirma un nuevo teorema de rendimiento, ni se extiende el cálculo exacto a POMDP, PSR, historias no markovianas o sistemas distribuidos (pp. 423, 425–426).

## Referencias a trabajos previos

- Rutten (2000) y Jacobs (2016): coálgebras y coinducción (pp. 423, 425–426); Sokolova (2011): coálgebras estocásticas y bisimulación (pp. 425–426).
- Sutton y Barto (1998): programación dinámica y RL descontado (pp. 424, 426); Kozen y Ruozzi (2009): coinducción métrica (pp. 425–426).
