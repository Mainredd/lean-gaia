---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Categorical Deep Learning"
parte: "II — Compositional Learning"
paginas: "59–67"
estado: "extracción asistida; sin revisión del tesista"
---

# Categorical Deep Learning

> Fuente: Mahadevan, *Categories for AGI*, pp. 59–67. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Introduce las categorías monoidales simétricas como lenguaje para el aprendizaje supervisado composicional.
Distingue una categoría ambiente para bloques Transformer sin posición de las categorías de caminos para distribuciones de próximo token.
Presenta la construcción de Fong, Spivak y Tuyéras que lleva mapas parametrizados a *learners*; los objetivos diagramáticos se agregan en el capítulo siguiente.

## Estructura

- *Symmetric Monoidal Category* y *Symmetric Monoidal Categories* (pp. 59–60).
- *Attention in Transformers* (pp. 60–61); *Transformers as a Category* (pp. 61–62).
- *LLM Next-token Distributions as Categories* (pp. 62–63); *Synthetic Token Probabilities using Nearest-Neighbor Language Modeling* (pp. 63–64).
- *Backpropagation as a Functor: Compositional Learning* (p. 64); *Category of Supervised Learning* (pp. 64–66); *Backpropagation as a Functor* (pp. 66–67).
- *Summary* y *Suggested Reading* (p. 67).

## Definiciones

**Def. 23 (p. 59) — Monoidal category.** Categoría $\mathcal C$, funtor $\otimes:\mathcal C\times\mathcal C\to\mathcal C$, objeto unidad $e$ e isomorfismos naturales
$$\alpha_{C_1,C_2,C_3}:(C_1\otimes C_2)\otimes C_3\cong C_1\otimes(C_2\otimes C_3),\qquad \lambda_C:e\otimes C\cong C,\qquad\rho_C:C\otimes e\cong C,$$
con los axiomas de coherencia del pentágono y del triángulo.

**Def. 24 (p. 60) — Symmetric monoidal category.** A $(\mathcal C,\otimes,e,\alpha,\lambda,\rho)$ se agrega un isomorfismo natural $\tau_{C_1,C_2}:C_1\otimes C_2\cong C_2\otimes C_1$, involutivo ($\tau_{C_2,C_1}\circ\tau_{C_1,C_2}=1_{C_1\otimes C_2}$) y compatible con asociador y unitors mediante los axiomas del hexágono y de la unidad.

**(sin número, p. 60) — Markov category.** Categoría monoidal simétrica con un comonoide conmutativo en cada objeto, sujeto a los axiomas de compatibilidad de Markov. La unidad tensorial $I$ es terminal: cada $X$ tiene un único descarte $!_X:X\to I$.

**Def. 25 (p. 60) — $\mathcal V$-enriched category.** Para $(\mathcal V,\otimes,I)$ monoidal, asigna un hom-object $C(x,y)\in\mathcal V$ a cada par, con composición e identidades en $\mathcal V$ sujetas a asociatividad y unidad enriquecidas. Si $\mathcal V$ es un preorden monoidal conmutativo, las condiciones son $I\le C(x,x)$ y $C(y,z)\otimes C(x,y)\le C(x,z)$.

**(sin número, p. 61) — Permutation equivariance.** Fijado $n$, $f:\mathbb R^{n\times d}\to\mathbb R^{n\times e}$ es equivariante si $f(PX)=Pf(X)$ para toda matriz de permutación $P$ de tamaño $n\times n$.

**Def. 26 (pp. 61–62) — Position-free Transformer block.** Envía $X\in\mathbb R^{n\times d}$ a un array de igual forma. Por cabeza $i$:
$$Q_i=XW_Q^i,\qquad K_i=XW_K^i,\qquad V_i=XW_V^i,\qquad H_i=\operatorname{softmax}\!\left(\frac{Q_iK_i^{\mathrm T}}{\sqrt{d_h}}\right)V_i.$$
Con *softmax* por filas, la *multi-head attention* y la actualización *feed-forward* se escriben esquemáticamente
$$Y=X+\operatorname{Concat}(H_1,\ldots,H_h)W_O,\qquad Z=Y+\sigma(YW_1+b_1)W_2+b_2.$$
Se omiten normalización y *dropout*. Las operaciones compartidas por fila y la atención hacen equivariante al bloque en ausencia de términos dependientes de la posición.

**Def. 27 (p. 62) — Category $\mathcal C_T$ of Transformer models.** Objetos $\mathbb R^{n\times d}$ para $d$ admisibles y
$$\mathcal C_T(d,e)=\{f:\mathbb R^{n\times d}\to\mathbb R^{n\times e}\mid f(PX)=Pf(X)\}.$$
Identidades y composición de funciones ordinarias. Elegir número de cabezas y ancho interno parametriza subfamilias, no toda la clase de morfismos.

**Def. 28 (p. 62) — LLM path category.** Sea $\mathcal V=([0,1],\le,\cdot,1)$. Los objetos de $\mathcal L$ son strings. Si $y$ es una extensión permitida de $x$ por un token, hay una arista $x\to y$ de peso $w(x,y)=P(y\mid x)$. Se toma
$$\mathcal L(x,y)=\sup_{\pi:x\leadsto y}\prod_{e\in\pi}w(e),$$
con peso $1$ para el camino vacío. Por concatenación $\mathcal L(y,z)\mathcal L(x,y)\le\mathcal L(x,z)$: es una categoría enriquecida en $\mathcal V$.

**Def. 29 (p. 63) — Continuation profile category.** Categoría de funtores enriquecidos $[\mathcal L,\mathcal V]$: *copresheaves* enriquecidos y transformaciones naturales enriquecidas. Un perfil es la imagen de Yoneda enriquecida $\mathcal L(x,-)$ (p. 62).

**Def. 30 (p. 63) — k-NN LLM path category.** En $\mathcal L_{k\mathrm{NN}}$ los pesos de un paso son $p(y\mid x)=\lambda p_{\mathrm{KNN}}(y\mid x)+(1-\lambda)p_{\mathrm{LM}}(y\mid x)$. Se consulta el *datastore* $\langle K,V\rangle$ con la representación interna $f(x)$ del Transformer y se recuperan los $k$ vecinos $\mathcal N$ según $d(\cdot,\cdot)$:
$$p_{\mathrm{KNN}}(y\mid x)\propto\sum_{\langle k_i,v_i\rangle\in\mathcal N}1_{y=v_i}\exp(-d(k_i,f(x))).$$
Luego se aplica el mismo cierre enriquecido *max-product* de caminos; los perfiles forman $[\mathcal L_{k\mathrm{NN}},\mathcal V]$.

**Def. 31 (p. 65) — `Learn`.** Categoría monoidal simétrica con conjuntos como objetos. Un morfismo $A\to B$ es una clase de *learners* $(P,I,U,r)$: espacio de parámetros $P$, implementación $I:P\times A\to B$, actualización $U:P\times A\times B\to P$ y *request* $r:P\times A\times B\to A$. La equivalencia requiere una biyección $f:P\to P'$ tal que
$$I'(f(p),a)=I(p,a),\qquad U'(f(p),a,b)=f(U(p,a,b)),\qquad r'(f(p),a,b)=r(p,a,b).$$

**Def. 32 (p. 66) — `Para`.** Objetos: espacios euclídeos. Un morfismo $A\to B$ se representa por $P$ euclídeo e $I:P\times A\to B$ diferenciable. $(P,I)$ y $(P',I')$ son equivalentes si existe un difeomorfismo $f:P\to P'$ con $I'(f(p),a)=I(p,a)$. El compuesto de $(P,I):A\to B$ y $(Q,J):B\to C$ es $(P\times Q,I\cdot J)$, donde $(I\cdot J)(p,q,a)=J(q,I(p,a))$. Tensor de objetos: producto cartesiano, identificado con $\mathbb R^{n+m}$; para $(P,I):A\to B$ y $(Q,J):C\to D$, el producto paralelo $(P\times Q,I\parallel J):A\times C\to B\times D$ tiene $(I\parallel J)(p,q,a,c)=(I(p,a),J(q,c))$. Simetría sin parámetros: $\sigma:A\times B\to B\times A$, $\sigma(a,b)=(b,a)$.

## Resultados

**Teorema de coherencia de Mac Lane (sin número, pp. 59–60).** Conmutan los diagramas construidos solo con asociadores, unitors, identidades, tensores y sus inversos; no los diagramas arbitrarios.

**Prueba en el libro:** remite a Mac Lane (1971, cap. VII).

**Cierre y equivarianza (sin número, pp. 61–62).** Las identidades y compuestas de mapas equivariantes son equivariantes; los bloques de la Def. 26 pertenecen a la categoría ambiente.

**Prueba en el libro:** esbozo. El diagrama de dos cuadrados exhibe el cierre por composición; para el bloque se invocan las operaciones compartidas por fila y la atención, sin cálculo matricial detallado.

**Teorema III.2 (numeración de Fong et al., pp. 66–67) — Backpropagation as a Functor.** Si $\epsilon>0$ y $e:\mathbb R\times\mathbb R\to\mathbb R$ es diferenciable con $\frac{\partial e}{\partial x}(x_0,-)$ invertible para cada $x_0\in\mathbb R$, se presenta $L_{\epsilon,e}:\mathrm{Para}\to\mathrm{Learn}$ como funtor fiel, inyectivo en objetos y monoidal simétrico fuerte. Envía $I:P\times A\to B$ a $(P,I,U_I,r_I)$, con
$$E_I(p,a,b):=\sum_j e(I_j(p,a),b_j),\qquad U_I(p,a,b):=p-\epsilon\nabla_p E_I(p,a,b),\qquad r_I(p,a,b):=f_a(\nabla_a E_I(p,a,b)),$$
donde $f_a$ aplica por componente la inversa de $\frac{\partial e}{\partial x}(a_i,-)$.

**Prueba en el libro:** remite a Fong, Spivak y Tuyéras (2019, teorema III.2); el capítulo da las fórmulas, no la demostración.

## Construcciones y ejemplos clave

- **Atención y tabla 1 (pp. 60–61).** $A(q,K,V)=\sum_i\operatorname{softmax}_i(a(q,k_i))v_i$ normaliza sobre el índice de las keys. La tabla escribe $a(k_i,q)$ y da, en orden: *similarity* $\mathrm{sim}(k_i,q)$; *dot product* $q^{\mathrm T}k_i$; *scaled dot product* $q^{\mathrm T}k_i/\sqrt{d_k}$; *general* $q^{\mathrm T}Wk_i$; *biased general* $k_i(Wq+b)$; *activated general* $\mathrm{act}(q^{\mathrm T}Wk_i+b)$; *generalized kernel* $\phi(q)^{\mathrm T}\phi(k_i)$.
- **Diagrama de equivarianza (p. 61).** Arriba $X\xrightarrow{f}Y\xrightarrow{g}Z$, abajo $PX\xrightarrow{f}PY\xrightarrow{g}PZ$; tres flechas verticales descendentes $P$. Los cuadrados registran equivarianza de $f$ y $g$; el rectángulo, la de $g\circ f$.
- **Datastore (pp. 63–64).** $\langle K,V\rangle=\{(f(c_i),w_i)\mid(c_i,w_i)\in\mathcal D\}$; $c_i$ es un contexto, $w_i$ el token y $f(c_i)$ una representación de dimensión fija de un Transformer preentrenado.
- **Composición en `Learn` (pp. 65–66).** Para $A\xrightarrow{(P,I,U,r)}B\xrightarrow{(Q,J,V,s)}C$, el compuesto es $(P\times Q,I\cdot J,U\cdot V,r\cdot s)$:
  $$(I\cdot J)(p,q,a):=J(q,I(p,a)),$$
  $$(U\cdot V)(p,q,a,c):=\bigl(U(p,a,s(q,I(p,a),c)),V(q,I(p,a),c)\bigr),$$
  $$(r\cdot s)(p,q,a,c):=r(p,a,s(q,I(p,a),c)).$$
  El *request* del segundo learner viaja al primero. El libro menciona también la composición paralela por tensor y por *string diagrams*. En la Fig. 11 (p. 64), $P,A,B$ alimentan tanto a $U$ como a $r$, con salidas $P$ y $A$ respectivamente; no se dibuja $I$.
- **Factorización (p. 66).** El triángulo $\mathrm{NNet}\xrightarrow{F}\mathrm{Para}\xrightarrow{L_{\epsilon,e}}\mathrm{Learn}$ tiene una flecha directa $\mathrm{NNet}\to\mathrm{Learn}$: primero se interpreta la arquitectura como mapa parametrizado y luego como *learner*.

## Afirmaciones programáticas y evidencia empírica

- Se propone interpretar perfiles de continuación como representaciones semánticas (p. 62) y modelar entrenamientos con estados como objetos y programas finitos tipados como flechas, identidad vacía y composición secuencial (p. 63). RLHF sería una clase distinguida si sus interfaces son cerradas bajo composición.
- Se mencionan actualizaciones estocásticas de orden cero y un posible funtor para *deep reinforcement learning*, sin construirlos (p. 67). Se cita mejora del recuerdo factual en escenarios de k-NN LLM, sin métricas propias aquí (p. 63).

## Cautelas del propio autor

- Las categorías ambiente son elecciones: ni un Transformer entrenado ni su clase realizable constituyen automáticamente un topos, una categoría de presheaves o una categoría enriquecida; la simetría de componentes independientes no borra el orden de las palabras (pp. 59–60).
- No se supone simetría entre queries y keys. Posiciones y máscaras dependientes de posición modifican la equivarianza; no se garantiza cierre para una subfamilia de ancho o profundidad fijos (pp. 60–62).
- Las probabilidades crudas no garantizan identidades ni composición enriquecida; los perfiles registran continuaciones, no certifican significado (p. 62).
- El resultado de functorialidad no abarca todo optimizador o corrida ni fuerza acuerdo entre caminos elegidos independientemente; los residuos de [Libro - 07 - Diagrammatic Backpropagation](Libro%20-%2007%20-%20Diagrammatic%20Backpropagation.md) son objetivos adicionales (pp. 64, 67).

## Referencias a trabajos previos

Mac Lane (1971) y Fritz (2020), p. 60; Chaudhari et al. (2021), p. 60; Khandelwal et al. (2020), pp. 62–63; Fong, Spivak y Tuyéras (2019), pp. 59, 64–67 (Def. II.1 y Prop. II.4, p. 65; Def. III.1, p. 66; Teorema III.2, p. 67); Fong y Spivak (2018) y Fritz (2020), p. 67. Mahadevan (2024a), *GAIA: Categorical Foundations of Generative AI*, p. 67.

## Observaciones de extracción

- **POSIBLE ERROR (pp. 65–67).** La Def. 32 admite difeomorfismos arbitrarios y el texto afirma que la construcción no cambia. Una biyección que preserve $I$ no tiene por qué entrelazar los updates euclídeos de la Def. 31: el paso $p-\epsilon\nabla_p E_I$ no es invariante bajo un cambio arbitrario de coordenadas. Por ejemplo, con $I(p,a)=p$ e $I'(p',a)=p'/c$, $c>0$, $c\ne1$, la única biyección que preserva la implementación es $p'=cp$: el update transformado multiplica el gradiente por $c$, pero el gradiente en $p'$ lo multiplica por $1/c$. La dificultad corresponde a la formulación del capítulo, sin atribuirla aquí al artículo citado.
- **POSIBLE ERROR (pp. 60–61).** El orden de los argumentos de $a$ cambia de la ecuación a la tabla. En *biased general* se imprime $k_i(Wq+b)$ sin transpuesta, aunque la fila *dot product* trata $k_i$ como columna. Si no se cambia de convención, la expresión no tipa como score escalar.
- El libro usa `Para`, no `Param` (p. 66).
