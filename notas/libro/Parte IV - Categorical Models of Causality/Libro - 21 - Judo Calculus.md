---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Judo Calculus"
parte: "IV — Categorical Models of Causality"
paginas: "269–304"
estado: "extracción asistida; sin revisión del tesista"
---

# Judo Calculus

> Fuente: Mahadevan, *Categories for AGI*, pp. 269–304. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Extiende los *Topos Causal Models*: los regímenes y refinamientos forman un sitio, y las afirmaciones causales se interpretan en la lógica interna de un topos de haces. La topología de Lawvere–Tierney $j$ determina qué afirmaciones verificadas en una cubierta valen en el contexto ambiente. El capítulo enuncia las tres reglas de *j-do-calculus*, remite su justificación al trabajo teórico y propone algoritmos descentralizados de descubrimiento causal.

## Estructura

- *From Classical Do-Calculus to j-Do-Calculus* (269–271): *Classical Do-Calculus* (270–271); *j-do-Calculus: A Birds-Eye View* (271).
- *Causal Models Over a Topos of Sheaves* (271–276): *Lawvere-Tierney Topologies on a Topos* (271–272); *Kripke-Joyal Semantics for Sheaves* (272–274); *j-do-Calculus on Sites* (274–276).
- *Algorithms for Judo Calculus* (277–303): *Judo Calculus Model of Causal Inference under Interference* (278–280); *Computational and Statistical Efficiency of j-Stable Discovery* (281–282); *Experimental Validation of Judo Calculus Efficiency* (282–283); *The j-stable do-operator (practical form)* (283–284); *Relation to transportability (Pearl–Bareinboim)* (284–285).
- *Experimental Validation of j−Stable Causal Discovery* (285–288); *Experimental Design* (288–289); *Experimental Setup* (289–291: Questions, Datasets, Methods, Metrics, Experimental protocol, Computational efficiency).
- *Experimental Results* (291–303): *Why j-stable discovery works: an ensemble view (bagging & boosting)* (292–293); *Synthetic DAGs and data generation* (293–294); *Synthetic DAG: GES vs. j-stable GES* (294–296); *DCDI synthetic setups (perfect interventions)* (296–297); *Sachs protein signaling (11 nodes, multiintervention)* (298–300); *Empirical summary and limitations* (300–301); *LINCS L1000 perturbation signatures (cell line × dose × time)* (301–302); *OECD PISA ESCS Dataset (Countries as Regimes)* (302–303).
- *Summary* y *Suggested Reading* (304).

## Definiciones

**Def. 56 (p. 270) — Structural causal model (SCM).** Terna $\langle U,V,F\rangle$, con $V=\{V_1,\ldots,V_n\}$ variables endógenas, $U$ variables exógenas y $F=\{f_1,\ldots,f_n\}$ funciones locales $f_i:U\cup(V\setminus V_i)\to V_i$ cuya composición induce una única función $F$ de $U$ a $V$.

**Def. 57 (p. 270) — Submodel.** Para un SCM $M=\langle U,V,F\rangle$, $X\subseteq V$ y una realización $x$ de $X$, se define $M_x=\langle U,V,F_x\rangle$ con $F_x=\{f_i:V_i\notin X\}\cup\{X=x\}$.

**Def. 58 (p. 270) — Effect of an action.** Dados el SCM $M$, $X\subseteq V$ y una realización $x$ de $X$, el efecto de $\mathrm{do}(X=x)$ sobre $M$ viene dado por $M_x$.

**Def. 59 (p. 270) — Potential outcome.** Para $Y\in V$ y $X\subseteq V$, el *potential outcome* de $Y$ bajo $\mathrm{do}(X=x)$ es $Y_x(u)$, la solución para $Y$ de las ecuaciones de $F_x$.

**Def. 60 (p. 270) — Counterfactual sentence.** Para $Y\in V$ y $X\subseteq V$, «el valor que habría tomado $Y$ si se hubiera fijado $X$ en $x$» se define como $Y_x(u)$.

**Def. 61 (p. 272) — Lawvere–Tierney causal topology.** En un topos elemental $\mathbb E$ con clasificador de subobjetos $\Omega$ y mónada de distribuciones $\mathrm{Dist}_{\mathbb E}$, es una topología de Lawvere–Tierney $j:\Omega\to\Omega$ que satisface
$$j(\top)=\top,\qquad j(p\wedge q)=j(p)\wedge j(q),\qquad j(j(p))=j(p),$$
donde $\top=\mathrm{true}$.

**(sin número, p. 270) — Graph surgery.** $G_{\bar X}$ corta las flechas entrantes a $X$; $G_{\underline Z}$, las salientes de $Z$. $Z(W)$ son los nodos de $Z$ que no son ancestros de ningún nodo de $W$ en $G_{\bar X}$; $G_{\bar X,\overline{Z(W)}}$ añade el corte de las flechas entrantes a esos nodos de $Z$.

**(sin número, pp. 269, 272–273) — Judo calculus y admisibilidad.** Inferencia causal $j$-estable en $\mathbf{Sh}_j(\mathbf C)$: las afirmaciones de independencia condicional (CI) o de intervención se cierran bajo $j$. Sólo se admiten subobjetos que preservan estructura y codifican el reemplazo de mecanismo declarado. $a_j:\mathbf{Sets}^{\mathbf C^{\mathrm{op}}}\to\mathbf{Sh}_j(\mathbf C)$ es el reflector exacto a izquierda (*j-sheafification*); $P(\cdot)$ denota probabilidad interna y $\mathcal U\Vdash_j\varphi$ expresa verdad $j$-estable en $\mathcal U$ (tabla 24).

**(sin número, pp. 273–274) — Kripke–Joyal semantics.** Para $\alpha\in X(C)$, $C\Vdash\phi(\alpha)\wedge\psi(\alpha)$ exige ambas fórmulas en $C$; la disyunción exige una cubierta $\{f_i:C_i\to C\}$ con algún disyunto forzado en cada $C_i$. La implicación exige que para todo $f:D\to C$, $D\Vdash\phi(\alpha\circ f)$ implique $D\Vdash\psi(\alpha\circ f)$; la negación exige que cada tal $D$ donde se fuerza $\phi(\alpha\circ f)$ esté cubierto por la familia vacía. Para $C\Vdash\exists y\,\phi(x,y)$ se requieren una cubierta y testigos $\beta_i\in Y(C_i)$ tales que $C_i\Vdash\phi(\alpha\circ f_i,\beta_i)$. Para $C\Vdash\forall y\,\phi(x,y)$ se requiere $D\Vdash\phi(\alpha\circ f,\beta)$ para todo $f:D\to C$ y $\beta\in Y(D)$.

**(sin número, p. 274) — Stages and generalized elements.** En el sitio $(\mathcal C,J)$, un elemento generalizado de $A\in\mathrm{Ob}(\mathcal C)$ en $V$ es $f:V\to A$, o un elemento de $yA(V)=\mathrm{Hom}_{\mathcal C}(V,A)$. Si $1$ es terminal, $1\to A$ es un elemento global. Para un contexto ambiente $\mathcal U$, un *local stage* o *chart* es $f:V\to\mathcal U$.

**(sin número, pp. 274–275) — Sieves and J-covers.** Un *sieve* es cerrado por precomposición. El generado por $\{f_i:V_i\to\mathcal U\}_{i\in I}$ es $\langle f_i\rangle=\{h:W\to\mathcal U\mid\exists i,\exists g:W\to V_i,\ h=f_i\circ g\}$. Un sieve $S$ es $J$-cubriente si $S\in J(\mathcal U)$; la familia es una $J$-cover si $\langle f_i\rangle\in J(\mathcal U)$. La $j$-clausura de subobjetos corresponde a saturación por sieves $J$-cubrientes.

**(sin número, p. 274) — Forcing at stage $\mathcal U$.** Para una fórmula interna $\varphi$, $\mathcal U\Vdash_J\varphi$ si y sólo si existe $S\in J(\mathcal U)$ tal que $V\Vdash_J\varphi|_f$ para toda $f:V\to\mathcal U$ en $S$.

**(sin número, p. 275) — Site of causal contexts.** Fijado un conjunto finito $\mathcal V$ de variables y un DAG $G$ sobre él, un stage es $\mathcal U=(G,\sigma)$, donde $\sigma$ registra nodos observados/condicionados, intervenidos (se cortan flechas entrantes), etc. Una flecha $u:(G',\sigma')\to(G,\sigma)$ preserva nombres de nodos y es monótona en el estado: puede agregar condicionamientos o intervenciones, no quitarlos. Estos contextos y refinamientos forman $\mathbf C$.

**(sin número, p. 275) — Open paths, satisfaction and CI sieve.** Para $X,Y,Z\subseteq\mathcal V$ disjuntos, $\mathrm{OpenPaths}_{\mathcal U}(X,Y\mid Z)$ son los caminos de $X$ a $Y$ d-abiertos según las reglas de *colliders* y *non-colliders*, tras las cirugías en $\sigma$. Para $\varphi\equiv(X\perp\!\!\!\perp Y\mid Z)$:
$$\mathcal U\models\varphi\iff\mathrm{OpenPaths}_{\mathcal U}(X,Y\mid Z)=\varnothing,\qquad S_\varphi(\mathcal U):=\{u:V\to\mathcal U\text{ en }\mathbf C\mid V\models\varphi\}.$$

**(sin número, pp. 275–276) — Grothendieck topologies from admissible charts.** Para cada $\mathcal U$ se fija una base de charts admisibles $\{\rho_k:V_k\to\mathcal U\}_{k\in K}$ para poner a prueba CI. En $J$, un sieve cubre $\mathcal U$ si contiene una familia conjuntamente epimórfica que refina la base. $J_{\mathrm{id}}$ tiene base $\{\mathrm{id}_{\mathcal U}\}$; $J_{\mathrm{mix}}$ combina charts observacionales e intervencionales especificados.

**(sin número, p. 276) — j-stability y CI interna.** $\mathcal U\Vdash_J(X\perp\!\!\!\perp Y\mid Z)$ se define por $S_\varphi(\mathcal U)\in J(\mathcal U)$. Para un DAG con cirugía $G$ representado en $\mathbf C$, $\perp\!\!\!\perp_G(X;Y\mid Z)$ es la fórmula interna de CI en $G$. CI «en el grafo operado sobre una $J$-cover de $\mathcal U$» significa que existe un sieve cubriente en el que toda $f:V\to\mathcal U$ fuerza la fórmula para el grafo restringido y operado.

**(sin número, pp. 279–280) — Regimes, cover y prueba operacional bajo interferencia.** Un régimen $e$ es un subconjunto de tiempos con *exposure mapping* comparable; $\mathcal R$ tiene regímenes como objetos e inclusiones como flechas. $\mathcal F:\mathcal R^{\mathrm{op}}\to\mathbf{Set}$ asigna a $e$ sus modelos o resúmenes locales con restricciones por inclusión. Una verdad local es una propiedad $\varphi\in\mathcal F(e)$ construible a partir de datos de $e$; es $j$-estable si vale en cada miembro de una cubierta conjuntamente sobreyectiva $\mathcal J=\{e_i\to e\}$ y las secciones son compatibles. Operacionalmente, se parte $e$ en $K$ charts $e^{(k)}$ disjuntos, se ajusta OLS estandarizado $Y\sim E_1+E_2$ y se calcula $f_{E_p\to Y}(e)=\frac1K\sum_k\mathbf1\{|\widehat\beta_p^{(k)}(e)|\ge\tau_\beta\}$. La arista es $j$-estable en $\mathcal J$ si $f_{E_p\to Y}(e_i)\ge\pi$ para cada $e_i$, con $\pi\in[0,1]$.

**(sin número, pp. 283–284) — j-stable do-operator (practical form).** Elegida una cubierta $J$ de regímenes comparables, con modelos intervencionales $\{\mathbb P^e(\cdot)\}_{e\in J(w)}$ en la covariable $w$, se fija de antemano un agregador monótono (por ejemplo, *Fisher/Stouffer pooling* o media recortada):
$$\mathbb P_J(Y\in A\mid\mathrm{do}_J(X=x),W=w):=\mathrm{Agg}_{e\in J(w)}[\mathbb P^e(Y\in A\mid\mathrm{do}(X=x),W=w)].$$

**(sin número, p. 284) — Transportability.** Dados un dominio fuente $s$ y uno objetivo $t$, pregunta si $P_t(y\mid\mathrm{do}(x))$ se expresa mediante cantidades fuente $P_s(\cdot)$ y observables objetivo $P_t(\cdot)$, usando *selection diagrams* y *do-calculus* clásico.

**(sin número, pp. 281, 285, 292) — Aggregation, frequency map and π-stable skeleton.** En $E$ regímenes $\mathcal E$, $A^{(e)}\in\{0,1\}^{d\times d}$ registra las aristas (o adyacencias) del ajuste local. $C_{ij}:=\sum_{e\in\mathcal E}A^{(e)}_{ij}$, $s_{ij}:=C_{ij}/E$. Los agregados $A^\cap_{ij},A^\cup_{ij},A^{(k)}_{ij},A^{(\tau)}_{ij}$ indican, respectivamente, $C_{ij}=E$, $C_{ij}\ge1$, $C_{ij}\ge E-k$ y $s_{ij}\ge\tau$ ($\tau\in(0,1]$); en p. 281 el umbral $\tau$ de $\mathrm{Agg}_\tau$ es un conteo, no una proporción. Si $h_{ij}^{(e)}\in\{0,1\}$ es el voto local para $i\to j$, $F_{ij}=|\mathcal E|^{-1}\sum_{e\in\mathcal E}h_{ij}^{(e)}$ y $M_{ij}=F_{i\to j}-F_{j\to i}$. Se retiene $\{i,j\}$ si $\max(F_{i\to j},F_{j\to i})\ge\pi$; se orienta $i\to j$ cuando $M_{ij}\ge\delta$, con $\delta>0$ y posibles restricciones de dominio.

**(sin número, pp. 286, 288) — Evaluation metrics.** Respecto de $A^{\mathrm{true}}$, $\mathrm{TP}=\sum_{i\ne j}\mathbf1[A_{ij}=1,A_{ij}^{\mathrm{true}}=1]$; FP, FN y TN se cuentan análogamente. *Precision* $=\mathrm{TP}/(\mathrm{TP}+\mathrm{FP})$, *recall* $=\mathrm{TP}/(\mathrm{TP}+\mathrm{FN})$, F1 es su media armónica, y $\mathrm{SHD}=\Delta_{\mathrm{skeleton}}+\Delta_{\mathrm{orientation}}$ (se omiten inversiones para el esqueleto no dirigido). Para logits o scores de aristas, $\mathrm{Stab}=1-|E|^{-1}\sum_{(i,j)}\frac{\mathrm{Var}_{r}[s_r(i\to j)]}{\mathrm{Var}_{r,e}^{\max}+\varepsilon}$, reescalado a $[0,1]$. Se usa $\mathrm{NLL}_{\mathrm{held\text{-}out}}$ para generalización a otros regímenes y *violation count* para contar las marcas del veto de $j$-estabilidad.

## Resultados

**Teorema 14 (p. 272) — Correspondencia Grothendieck–Lawvere–Tierney.** Si $\mathcal C$ es pequeña, las topologías de Grothendieck $J$ en $\mathcal C$ corresponden exactamente a las topologías de Lawvere–Tierney en el topos de prehaces $\mathbf{Sets}^{\mathcal C^{\mathrm{op}}}$.

**Prueba en el libro:** ausente; la figura 40 ilustra la correspondencia mediante inclusiones de subtopoi.

**Lema (sin número, p. 275) — Sieve.** En el sitio causal descrito y para la fórmula $\varphi$ de CI, $S_\varphi(\mathcal U)$ es un sieve sobre $\mathcal U$.

**Prueba en el libro:** esbozo. Si $u:V\to\mathcal U$ valida $\varphi$, para $w:W\to V$ se alega que el refinamiento monótono sólo bloquea más caminos; entonces $W\models\varphi$ y $u\circ w\in S_\varphi(\mathcal U)$.

**Proposición (sin número, p. 276) — Conservativity.** Con $J_{\mathrm{id}}$, $\mathcal U\Vdash_{J_{\mathrm{id}}}(X\perp\!\!\!\perp Y\mid Z)$ si y sólo si $\mathcal U\models(X\perp\!\!\!\perp Y\mid Z)$.

**Prueba en el libro:** completa. Un sieve cubre para $J_{\mathrm{id}}$ si y sólo si contiene $\mathrm{id}_{\mathcal U}$, que pertenece a $S_\varphi(\mathcal U)$ exactamente cuando $\mathcal U\models\varphi$.

**Proposición (sin número, p. 276) — Soundness of j-stability.** Si $\{\rho_k:V_k\to\mathcal U\}$ genera $J$ en $\mathcal U$ y $V_k\models(X\perp\!\!\!\perp Y\mid Z)$ para todo $k$, entonces $\mathcal U\Vdash_J(X\perp\!\!\!\perp Y\mid Z)$.

**Prueba en el libro:** completa, sobre las premisas del sitio y del lema. Todos los $\rho_k$ pertenecen a $S_\varphi(\mathcal U)$; éste contiene el sieve generado, que es cubriente, y las cubiertas son cerradas hacia arriba.

**Reglas 1–3 (pp. 270–271) — Classical do-calculus.** Sea la premisa $(Y\perp Z\mid X,W)$ en el grafo indicado. Conclusiones:

1. En $G_{\bar X}$ (*Insertion/Deletion of Observations*): $P(Y\mid\mathrm{do}(X),Z,W)=P(Y\mid\mathrm{do}(X),W)$.
2. En $G_{\bar X,\underline Z}$ (*Action/Observation Exchange*): $P(Y\mid\mathrm{do}(X),\mathrm{do}(Z),W)=P(Y\mid\mathrm{do}(X),Z,W)$.
3. En $G_{\bar X,\overline{Z(W)}}$ (*Insertion/Deletion of Actions*): $P(Y\mid\mathrm{do}(X),\mathrm{do}(Z),W)=P(Y\mid\mathrm{do}(X),W)$.

**Prueba en el libro:** ausente; el marco se remite a Pearl (2009). El texto declara corrección y completitud para el problema estándar de identificación desde distribuciones observacionales en un DAG causal, no para identidades arbitrarias entre modelos.

**j-Rules 1–3 (pp. 269, 273, 276, 304) — Internal j-do-calculus.** Bajo las hipótesis internas de Markov, intervención admisible y *forcing* a las que remite el libro, la premisa en cada caso es que $Y\perp Z\mid X,W$ vale tras la cirugía indicada en cada chart $\mathcal S_i$ de alguna $j$-cover $\mathcal S=\{\mathcal S_i\to\mathcal U\}_i$. Las conclusiones son identidades internas en $\mathbf{Sh}_j(\mathbf C)$, forzadas en $\mathcal U$:

1. En $\mathcal G_{\bar X}$ (*insert/delete observations*): $P(y\mid\mathrm{do}(x),z,w)=P(y\mid\mathrm{do}(x),w)$.
2. En $\mathcal G_{\bar X,\underline Z}$ (*action/observation exchange*): $P(y\mid\mathrm{do}(x),\mathrm{do}(z),w)=P(y\mid\mathrm{do}(x),z,w)$.
3. En $G_{\bar X,\overline{Z(W)}}$ (*insert/delete actions*): $P(y\mid\mathrm{do}(x),\mathrm{do}(z),w)=P(y\mid\mathrm{do}(x),w)$.

**Prueba en el libro:** remite a Mahadevan (2025c); la figura 39 presenta los esquemas, no sus demostraciones ni el detalle completo de sus hipótesis. La modalidad identidad recupera las reglas internas sin modalidad, no directamente las booleanas.

## Construcciones y ejemplos clave

- **Envolvente categórica (pp. 271–273, fig. 40).** $\mathbf{Set}^{[1]}$ es la categoría de flechas de conjuntos; el *walking parallel pair* presenta grafos por prehaces, con mapas fuente y destino. Yoneda envía $c$ a $\mathcal C(-,c)$. El diagrama identifica $\mathbf{Sh}(\mathcal C,J)\simeq\mathcal E_j$ sobre $[\mathcal C^{\mathrm{op}},\mathbf{Set}]$, con inclusiones $i_J$ e $i_j$. El otro diagrama compone Yoneda $\mathcal C\to\mathcal P(\mathcal C)$ con $a:\mathcal P(\mathcal C)\to\mathbf{Sh}(\mathcal C,\mathcal J)$ y escribe $\mathbf{Sh}(\mathcal C,\mathcal J)\cong\mathcal C$.
- **Earthquake example (sin número, p. 276).** $B\to A\leftarrow E$, $A\to C$; $J_{\mathrm{mix}}$ se genera por $\rho_{\mathrm{obs}}$ y $\rho_{\mathrm{do}A}$, que corta las entradas a $A$. El texto reporta $B\perp\!\!\!\perp E$ y $B\perp\!\!\!\perp C\mid A$ como forzadas; $B\perp\!\!\!\perp E\mid A$ no, porque condicionar en $A$ abre el collider en el chart observacional.
- **Interference (pp. 278–280, fig. 41).** Dos plantas $P=\{1,2\}$ con tratamientos binarios $Z_p(t)$, meteorología $(\theta(t),M(t))$ y pesos $w_{rp}\ge0$. $E_r(t)=\sum_{p\in P}w_{rp}(\theta(t),M(t))Z_p(t)+\eta_r(t)$; $Y_r(t)=\beta_1E_{r1}(t)+\beta_2E_{r2}(t)+\varepsilon_r(t)$, con $E_{rp}$ atribuible a $p$. La dependencia de ambos tratamientos viola SUTVA. Cubiertas por regímenes $WL,WS,E,LM$ y sus intersecciones; en la simulación, $f_{E_1\to Y}\approx1$ al oeste y $f_{E_2\to Y}\approx1$ al este.
- **PISA ESCS (ejemplo, sin número, pp. 283–284).** $J$ reúne países comparables, $W$ incluye deciles SES, $X$ es tiempo de instrucción e $Y$ puntaje de matemática. Si $Z=\mathrm{ESCS}$ satisface *j-backdoor*, el ajuste propuesto es $\mathbb P_J(Y\le y\mid\mathrm{do}_J(X=x))=\mathrm{Agg}_{e\in J}\sum_z\mathbb P^e(Y\le y\mid X=x,Z=z)\mathbb P^e(Z=z)$. No es el experimento de pp. 302–303.
- **Transportability (ejemplo, sin número, p. 285).** $J=\{s=\mathrm{RCT},t=\mathrm{registry}\}$, $Z$ *J-admissible* (*stable backdoor*) y el agregador selecciona $t$: $\mathbb P_J(y\mid\mathrm{do}_J(x))=\sum_z\mathbb P^t(y\mid x,z)\mathbb P^t(z)=P_t(y\mid\mathrm{do}(x))$.
- **Map–reduce (pp. 281, 285–291; fig. 44, tabla 27).** Ajustar GES, $\psi$-FCI o DCDI por régimen (CPDAG, PAG o adyacencia ponderada, respectivamente), binarizar, compartir sólo adyacencias y agregar. Comparar con el ajuste *pooled* y puntuar. La intersección se corta al primer cero, la unión al primer uno. El reductor cuesta $O(Ep^2)$; con $E$ workers la estimación del tiempo de ajuste es $\max_{e\in\mathcal E}T_{\mathrm{base}}(n_e,p)$, más la agregación. Para FCI de profundidad cero el trabajo de ajuste secuencial es comparable al *pooled*: $\sum_i cp^2n_i=cp^2n$.
- **DAG sintético (pp. 293–294).** Se eligen $m=\lfloor ed\rfloor$ aristas de la parte triangular de un orden aleatorio $\pi$ y pesos $W_{ij}=S_{ij}U_{ij}$ con signo equiprobable y $U_{ij}\sim\mathrm{Unif}[0.5,2.0]$. El SEM usa $X_j=\sum_{i\in\mathrm{Pa}(j)}W_{ij}X_i+\varepsilon_j$, $\varepsilon_j\sim\mathcal N(0,1)$. En el régimen $e$ que interviene $t(e)$: $A^{(e)}_{it(e)}\leftarrow0$ y $X_{t(e)}\leftarrow\mu_e+\varepsilon_{t(e)}$; las demás ecuaciones no cambian.

## Afirmaciones programáticas y evidencia empírica

**Programa (pp. 277–292).** El autor propone tratar la estabilidad entre regímenes como *gluing* y como *stability selection*: la intersección elimina aristas frágiles a costa de recall; *all-but-k* tolera discrepancias. Vincula el umbral de frecuencias con *bagging* y presenta el transporte como caso de selección de la componente objetivo. Deja *J-Boost* —reponderar pares régimen/arista y corregir por etapas usando likelihood de validación— para trabajo futuro (p. 293).

**Evidencia reportada:**

- DAG sintético, $\psi$-FCI (pp. 294–295, tablas 28–30): a $\alpha=0.005$, intersección vs. *pooled*: F1 0.250 vs. 0.167 y SHD 6 vs. 20, con recall 0.500 vs. 1.000. Otro barrido de tres regímenes reporta F1 0.333 y SHD 4 para intersección frente a F1 0.267–0.286 y SHD 10–11 para *pooled*.
- GES sintético (p. 296, tabla 31): F1 0.462 → 1.00 y SHD 14 → 0 (esqueleto). DCDI lineal con intervenciones perfectas (p. 297, tabla 32): medianas de SHD dirigido 22.5 → 6.0, 100.5 → 13.5 y 106.0 → 76.0 para $(d,e)=(10,1),(20,1),(20,4)$; de esqueleto, 22.5 → 6.0, 100.5 → 12.5 y 102.0 → 72.5. Diez grafos independientes por condición. En el registro de tiempos CPU para $d=40$, 143.5 vs. 101.9 s por 10 000 iteraciones (p. 282, tabla 26).
- Sachs (pp. 298–301, tabla 33): con $\alpha=0.001$, $\psi$-FCI *pooled* obtuvo F1 0.514 frente a 0.370 para intersección y *all-but-1*, con SHD 17 en los tres. TCES reduce su propia penalización de estabilidad, no necesariamente el error estructural.
- LINCS L1000, A375 (pp. 301–302): 428 aristas por unión, 130 con *all-but-1* y 14 por intersección; Jaccard con la unión 0.304 y 0.033, respectivamente. PISA ESCS (pp. 302–303): las aristas de alta frecuencia reproducen la composición del índice; se prohíben las flechas inversas. El prototipo aparte *Kan–do/Radon–Nikodym* (pp. 291–292) reporta en sintético-10 SHD 37/F1 0.098, y en Sachs F1 ≈ 0.118/0.111, como casos límite.

## Cautelas del propio autor

- $j=\mathrm{id}$ y la topología trivial no vuelven booleano a un topos arbitrario de prehaces; para las reglas clásicas hace falta además una semántica booleana, por ejemplo la de conjuntos. Que la categoría de flechas de conjuntos sea un topos no prueba que una categoría restringida de SCMs lo sea (pp. 269–271). No se establece completitud de *j-do-calculus* (p. 304).
- Ni un umbral de frecuencias ni orientar por margen se deducen de la semántica de haces. Una arista verdadera puede no verse en toda la cubierta y un confusor compartido puede producir una falsa arista estable. Seleccionar por likelihood en regímenes reservados no garantiza evitar sobreajuste (pp. 292–293). La cubierta debe justificarse para cada dominio (p. 304).
- Las mediciones de tiempo no son un benchmark controlado ni prueban ventaja general sobre DCDI optimizado (pp. 282–283, 291). El repositorio público no incluye el backend completo de entrenamiento DCDI. Sólo el benchmark sintético DCDI de la tabla 32 respalda la comparación sobre diez grafos independientes; no extrapolar esa replicación a las demás tablas. Sachs es mixto; LINCS y PISA carecen de *causal ground truth*, y PISA sólo da un control de plausibilidad (pp. 287, 290–292, 300–304).

## Referencias a trabajos previos

- Mahadevan (2025c), [*Intuitionistic j-do-calculus in topos causal models*](https://arxiv.org/abs/2510.17944), fundamento de las reglas (pp. 269, 304); Mahadevan (2025b), [*Decentralized causal discovery using judo calculus*](https://arxiv.org/abs/2510.23942), detalle experimental (pp. 269, 277). Mahadevan (2026e), deformaciones tangentes y cierre por corchete de Lie, y Mahadevan (2026b), diagnóstico geométrico BRIDGE/SKFM (p. 304).
- Pearl (2009), SCM y *do-calculus* (pp. 270, 304); Pearl–Bareinboim, *transportability* (p. 284, sin año allí); Zanga y Stella (2023), revisión de métodos (pp. 277, 304). Chickering (2002), GES; Jaber et al. (2020), intervención suave y objetivos desconocidos (pp. 286, 304); Zheng et al. (2018) y Brouillard et al. (2020), métodos continuos e intervencionales (p. 304). Sachs et al. (2005), benchmark de señalización proteica (p. 298); Fritz (2020), *Markov kernels* y CI (p. 304). No hay mención explícita a GAIA 2024 en el capítulo.

## Observaciones de extracción

- **POSIBLE ERROR (p. 270).** La Def. 56 usa conjuntos de variables como si fueran dominios de valores y reutiliza $F$ como conjunto de funciones y función inducida. Escrita literalmente, $U\cup(V\setminus V_i)$ no especifica los espacios de asignaciones ni cómo se compone la familia; la unicidad figura como condición de la definición.
- **POSIBLE ERROR (pp. 273–274).** El diagrama imprime $\mathbf{Sh}(\mathcal C,\mathcal J)\cong\mathcal C$; que Yoneda sea plenamente fiel sólo identifica su imagen en los prehaces, no todo el topos de haces. Además, $X(C)=\mathbf{Sh}(\mathcal C,J)(\mathcal C(-,C),X)$ necesita que el representable sea un haz para tipar tal como está escrito. La cláusula de disyunción no indica la restricción de $\alpha$ a $C_i$, a diferencia de la cláusula existencial. En la fig. 39, la glosa de la tercera regla dice «parents of $Z$ not in $W$», no los nodos de $Z$ que no son ancestros de $W$ que define p. 270.
- **POSIBLE ERROR (pp. 275–276).** El lema del sieve usa que un refinamiento no puede abrir caminos; si refinar agrega condicionamiento efectivo, un *collider* puede abrirse, tal como muestra el ejemplo de p. 276. El esbozo no separa ese caso del de $Z$ fijo. Tampoco se explicitan las condiciones de base para que la familia de charts produzca la topología descrita ni, en el ejemplo, por qué no puede haber otra cubierta que fuerce la CI que falla en $\rho_{\mathrm{obs}}$.
- **POSIBLE ERROR (pp. 280, 283–285).** Un umbral $\pi<1$ no exige que la arista valga en todos los charts internos, pese a la glosa de p. 280. Descartar $k$ charts no asegura que los restantes cubran en el mismo $J$. La monotonía de $\mathrm{Agg}$, por sí sola, tampoco garantiza que al variar $A$ se obtenga una medida de probabilidad: el capítulo no demuestra esa propiedad para el operador práctico.
- **Notación sin desarrollar (p. 288).** En $\mathrm{Stab}$ no se precisan allí el normalizador $\mathrm{Var}_{r,e}^{\max}$, los índices de la suma ni el procedimiento de reescalado.
