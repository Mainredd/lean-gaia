---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Universal Decisions with Kan Extensions"
parte: "V — Universal Decision Models"
paginas: "409–422"
estado: "extracción asistida; sin revisión del tesista"
---

# Universal Decisions with Kan Extensions

> Fuente: Mahadevan, *Categories for AGI*, pp. 409–422. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Añade al Universal Decision Model (UDM) una capa semántica que extiende decisiones parciales a contextos nuevos. El Universal Decision Learner (UDL) separa la propagación a *probes* de su ensamblado en contextos globales. El capítulo realiza un *Bellman backup* como extensión de Kan puntual, formaliza un cociente por núcleo semántico y presenta por separado propuestas homotópicas y de haces.

## Estructura

- Introduction; Contexts and Partial Decision Models (409).
- Left Kan Extensions: Generalization by Aggregation; Right Kan Extensions: Consistency and Constraints (410–411); Incorporating Rewards (411).
- Universal Decision Learners; Connection to Classical Planning (412–413); Universality; Conceptual Summary (413).
- Decision Making as Kan Extension (413–416): Local Behavior and Extension; Planning as Left Kan Extension; Reinforcement Learning as Right Kan Extension (414); Coinduction and Right Kan Extensions; Unifying Perspective (415–416).
- Bisimulation as Kan Invariance (416–419): Quotient Morphisms and Abstraction; Behavioral Semantics via Kan Extensions (416); Kan Invariance; Semantic Kernels and Quotients (417–418); Homotopy and Observational Equivalence (418–419).
- Bellman Optimality and a Conditional Sheaf Analogy (419–421); Conceptual Summary; Online Learning as a Comparator Extension; Bridge to Reinforcement Learning; Suggested Reading (422).

## Definiciones

- **(sin número, p. 409) — Partial decision model.** $F:\mathcal D\to\mathcal E$ asigna objetos de decisión a contextos observados; $J:\mathcal D\to\mathcal C$ incluye los observados en todos los contextos.
- **Def. 96 (p. 410) — Left Kan Extension.** $\operatorname{Lan}_J F:\mathcal C\to\mathcal E$ con $(\operatorname{Lan}_J F)(c)=\operatorname{colim}_{(d\to c)} F(d)$, colímite sobre $(J\downarrow c)$.
- **Def. 97 (p. 410) — Right Kan Extension.** $\operatorname{Ran}_J F:\mathcal C\to\mathcal E$ con $(\operatorname{Ran}_J F)(c)=\lim_{(c\to d)} F(d)$, límite sobre $(c\downarrow J)$.
- **(sin número, p. 411) — Max-Plus Semiring.** $(\mathbb R\cup\{-\infty\},\oplus=\max,\otimes=+)$: $\oplus$ elige la mejor opción; $\otimes$ acumula recompensas.
- **Def. 98 (p. 412) — Universal Decision Learner.** Dados $J:\mathcal D\to\mathcal P$, $R:\mathcal P\to\mathcal C$ y $F:\mathcal D\to\mathcal E$, con $\mathcal D$ de contextos observados, $\mathcal P$ de probes de *rollout* o consistencia y $\mathcal C$ de contextos globales, si existen las extensiones requeridas:
  $$H=\operatorname{Lan}_J F:\mathcal P\to\mathcal E,\qquad \operatorname{UDL}_{J,R}(F)=\operatorname{Ran}_R H=\operatorname{Ran}_R(\operatorname{Lan}_J F):\mathcal C\to\mathcal E.$$
- **(sin número, p. 416) — Quotient morphism y global behavior.** $q:M\twoheadrightarrow M'$ consiste en sobreyecciones que preservan estructura sobre índices y espacios producto de decisiones. Para el comportamiento, a $M$ se le asocian la inclusión $J_M:\mathcal D_M\hookrightarrow\mathcal C_M$ de contextos observados y el funtor local $F_M:\mathcal D_M\to\mathcal E$; se toma $\widehat F_M:=\operatorname{Lan}_{J_M}F_M$ o $\widehat F_M:=\operatorname{Ran}_{J_M}F_M$.
- **Def. 99 (p. 417) — Kan Invariance.** Una propiedad de objetos UDM es Kan-invariante si depende solo de la extensión inducida $\widehat F_M$, no de la representación particular de $M$.
- **Def. 100 (p. 417) — Kan Bisimulation.** Dados objetos UDM $M,N$ con datos $(\mathcal D_M,\mathcal C_M,F_M)$ y $(\mathcal D_N,\mathcal C_N,F_N)$, son *left Kan bisimilar* si existe una equivalencia de categorías de contextos bajo la cual $\operatorname{Lan}_{J_M}F_M\cong\operatorname{Lan}_{J_N}F_N$ naturalmente; son *right Kan bisimilar* si $\operatorname{Ran}_{J_M}F_M\cong\operatorname{Ran}_{J_N}F_N$ naturalmente.
- **Def. 101 (pp. 417–418) — Semantic kernel congruence.** Para una semántica inducida especificada $H:\mathcal C\to\mathcal E$, $\sim_H$ identifica las distinciones de objetos y morfismos borradas por $H$. Para flechas paralelas, $f\sim_H g$ cuando $H(f)=H(g)$; hay una relación análoga en objetos y compatibilidad con dominios, codominios, identidades y composición.
- **(sin número, p. 418) — Homotopy of behavioral functors.** Para $F,G:\mathcal C\to\mathcal E$, $F\simeq G$ significa equivalencia en la estructura homotópica especificada (p. ej., categoría modelo o $\infty$-categoría), no una deformación informal.
- **Def. 102 (p. 419) — Homotopy Kan Equivalence.** Dos objetos UDM $M,N$ son equivalentes si $\widehat F_M\simeq\widehat F_N$, para extensiones de Kan inducidas izquierdas o derechas.

## Resultados

**Teorema 27 (p. 413) — Universal Property of Left Kan Extension.** Con $F:\mathcal D\to\mathcal E$, $J:\mathcal D\to\mathcal C$ y la extensión izquierda existente, para todo $G:\mathcal C\to\mathcal E$,
$$\operatorname{Nat}(\operatorname{Lan}_J F,G)\cong\operatorname{Nat}(F,G\circ J).$$

**Prueba en el libro:** esbozo. Invoca la propiedad universal de los colímites sobre $(J\downarrow c)$.

**Teorema 28 (p. 418) — Semantic kernel quotient.** Supuesto existente el cociente $q_H:\mathcal C\to\mathcal C/\!\sim_H$, la factorización $H=\overline H\circ q_H$ es única. Para todo otro cociente $q':\mathcal C\to\mathcal Q$ con $H=H'\circ q'$, se tiene $\ker(q')\subseteq\ker(H)$ y hay un único $u:\mathcal Q\to\mathcal C/\!\sim_H$ tal que $q_H=u\circ q'$. El cociente semántico es el más grueso que conserva las distinciones visibles para $H$.

**Prueba en el libro:** completa, bajo la hipótesis de cociente. Su propiedad universal da $\overline H$; igualdad bajo $q'$ implica igualdad bajo $H$, de modo que $q'(x)\mapsto q_H(x)$ y la asignación análoga en flechas están bien definidas y determinan $u$.

## Construcciones y ejemplos clave

- **Interpolación (p. 410):** $0\to q\leftarrow 1$. Obtener $(\operatorname{Lan}_J F)(q)=\alpha F(0)+(1-\alpha)F(1)$ exige pesos declarados y un entorno ponderado o enriquecido adecuado.
- **Planificación (pp. 411–414):** con enriquecimiento max-plus ordenado y pesos en el diagrama, la fórmula puede ser $(\operatorname{Lan}_J F)(c)=\max_{Jd\to c}(F(d)+w(Jd\to c))$. En $A\to B\to G$, meta 10 y costo $-1$ por flecha: $Q(A)=8$ hacia delante; $V(G)=10,V(B)=9,V(A)=8$ hacia atrás.
- **Variantes tipadas del UDL (p. 412):** si $J_0:\mathcal D\to\mathcal C$, se usa $\operatorname{Ran}_R(R^*\operatorname{Lan}_{J_0}F)$. Las adjunciones son $\operatorname{Lan}_J\dashv J^*$ y $R^*\dashv\operatorname{Ran}_R$. La composición $\operatorname{Ran}_J(\operatorname{Lan}_J F)$ con $J:\mathcal D\to\mathcal C$ no tipa.
- **Bellman (pp. 414–415, ecs. 44–46):** para $M=(S,\{A_s\}_{s\in S},P,r,\gamma)$ finito, recompensas acotadas y $0\le\gamma<1$, se agregan flechas $s\to q_{s,a}$ a los probes discretos $q_{s,a}$; $R$ incluye los probes. En reales extendidos con orden inverso, para $V:S\to\mathbb R$ se toma $F_V(q_{s,a})=r(s,a)+\gamma\sum_{s'\in S}P(s'\mid s,a)V(s')$. La coma discreta $(s\downarrow R)$ da $(\operatorname{Ran}_R F_V)(s)=\max_{a\in A_s}F_V(q_{s,a})=T(V)(s)$. El punto fijo $V^*=T(V^*)$ requiere contracción, aparte del cálculo puntual. Es un UDL con $\mathcal D=\mathcal P$, $J=\mathrm{id}_{\mathcal P}$.
- **Presheaf de políticas o valores y ejemplo de rutas (pp. 419–421):** se propone un sitio de subproblemas y $\mathcal V:\mathcal C^{\mathrm{op}}\to\mathcal E$ con $\rho_{c\to d}:\mathcal V(c)\to\mathcal V(d)$. La condición $\rho_{c\to d}(V^*(c))=V^*(d)$ usa reemplazo admisible preservando estado y frontera. En SF–Chicago–NY, si el sufijo fuera mejorable manteniendo admisibilidad, se podría mejorar la ruta global.
- **Comparator Extension (p. 422):** $L_T(a)=\sum_{t=1}^T\ell_t(a)$ y $\operatorname{Regret}_T=\sum_{t=1}^T\ell_t(a_t)-\min_{a\in A} L_T(a)$.

## Afirmaciones programáticas y evidencia empírica

La equivalencia observacional motiva una teoría homotópica de modelos, no construida aquí (pp. 418–419). La iteración de Bellman o una difusión pueden verse como esquemas de reparación local si se construye antes el haz pertinente (p. 421).

## Cautelas del propio autor

La propiedad universal no selecciona estimador ni implica convergencia con muestras, regret sublineal o una teoría de la inteligencia (pp. 413, 415, 422). El límite derecho no es siempre un mínimo numérico y no se afirma idempotencia de $\operatorname{Ran}_R R^*$ (pp. 411–412). Igualdad de $V^*$ no es bisimulación de MDP: hacen falta probes separadores de recompensas y transiciones (pp. 417, 422). La equivalencia homotópica requiere especificar equivalencias débiles y observables; un haz de políticas requiere probar localidad y pegado único separadamente (pp. 418–421).

## Referencias a trabajos previos

Witsenhausen (1975), decisión descentralizada; Mahadevan (2021), UDM; Kan (1958) y Riehl (2017), extensiones; Jacobs (2016) y Rutten (2000), coálgebras (p. 422).

## Observaciones de extracción

- **POSIBLE ERROR de tipado (pp. 417–419):** en Def. 100 la equivalencia de contextos se explicita solo a izquierda; sin un transporte, la comparación a derecha no tipa para dominios distintos. Lo mismo requiere atención en Def. 102. Además, p. 418 habla de «igualdad estricta» donde Def. 100 usa isomorfismo natural.
- **Ambigüedad de notación (p. 420):** el índice $c\to d$ de $\rho$ indica la dirección de la restricción; el texto no identifica explícitamente la flecha $d\to c$ en $\mathcal C$ que la induciría por contravarianza.
