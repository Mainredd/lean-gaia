---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Deep URL with Geometric Transformers"
parte: "V — Universal Decision Models"
paginas: "427–434"
estado: "extracción asistida; sin revisión del tesista"
---

# Deep URL with Geometric Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 427–434. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Propone aprender representaciones latentes guiadas por un objetivo de conmutación coalgebraica. Geometric Transformers (GT) incorporan geometría de transición y Diagrammatic Backpropagation (DB) aporta una penalización derivada de una relación de transición declarada. En el experimento, esa penalización solo mide suavidad en aristas; no mide el cuadrado de morfismo de coálgebras.

## Estructura

- From Coalgebra Morphisms to Deep URL (427); Algorithm: Deep URL with GT+DB; Loss Decomposition as Coalgebraic Constraint (428–429).
- Setup (429–430); Diagrammatic Backpropagation as Coalgebraic Regularization (430–431).
- Connections to PVFs and successor representations (431–432); Results; Empirical Evidence for Structural Inductive Bias (432).
- Interpretation; Deep URL as Relational Geometry in Control (433–434); Outlook: Toward Topological Planning; Suggested Reading (434).

## Definiciones

- **(sin número, pp. 427–429) — Coalgebraic environment.** $\gamma:X\to T(X)$, con portador de estados $X$ y funtor de transición $T$. Para una transición determinista sin etiquetas se puede usar $T(X)=X$; en el caso estocástico, un funtor de distribuciones. Un MDP necesita registrar además acciones y recompensas. En *Setup* se escribe $\gamma:X\to F(X)$, donde $F$ empaqueta las salidas pertinentes para la transición.
- **(sin número, p. 427) — Approximate coalgebra morphism como objetivo de Deep URL.** Se busca $F:(X,\gamma)\longrightarrow(Z,\widehat\gamma)$ con $\widehat\gamma\circ F\approx T(F)\circ\gamma$. El cuadrado tiene flechas horizontales $F:X\to Z$ y $T(F):T(X)\to T(Z)$; verticales $\gamma$ y $\widehat\gamma$. Se parametrizan el *state encoder* $F_\theta:X\to Z$ y el *latent transition predictor* $\widehat\gamma_\phi:Z\to T(Z)$. No se fija una métrica o tolerancia general para $\approx$. En p. 429 se escribe $\widehat\gamma\circ F\approx\widehat F\circ\gamma$.

## Resultados

**Proposición 8 (p. 433) — Structural hypothesis restriction.** Sean $\mathcal H_{GT}$ la clase de hipótesis inducida por GT y $\mathcal C_{DB}$ el conjunto de restricciones diagramáticas derivadas de la estructura coalgebraica declarada. Si
$$
\mathcal H_{GT+DB}=\{h\in\mathcal H_{GT}:h\text{ satisface aproximadamente }\mathcal C_{DB}\},
$$
entonces $\mathcal H_{GT+DB}\subseteq\mathcal H_{GT}$. La inclusión es estricta solo si alguna hipótesis de $\mathcal H_{GT}$ viola la restricción declarada a la tolerancia elegida.

**Prueba en el libro:** ausente. Las Remarks 30–31 aclaran el alcance de la inclusión, no demuestran que la optimización penalizada produzca hipótesis que satisfagan esa tolerancia.

## Construcciones y ejemplos clave

- **Algoritmo GT+DB (p. 428).** Inicializa $\theta$ (encoder), $\phi$ (transición latente) y $\psi$ (cabezal de valor/Q). Por paso, muestrea $(x,a,r,x')$, calcula $z=F_\theta(x)$ y $z'=F_\theta(x')$, obtiene $\mathcal L_{\mathrm{TD}}$ y $\mathcal L_{\mathrm{struct}}=\sum_{(x_i,x_j)\in E}\|F_\theta(x_i)-F_\theta(x_j)\|^2$. Puede calcular residuos $\mathcal L_\triangle,\mathcal L_\square$; la actualización impresa usa $\mathcal L=\mathcal L_{\mathrm{TD}}+\lambda_{\mathrm{struct}}\mathcal L_{\mathrm{struct}}+\lambda_\triangle\mathcal L_\triangle$. La descomposición general de esa página usa $\mathcal L=\mathcal L_{\mathrm{TD}}+\lambda_{\mathrm{struct}}\mathcal L_{\mathrm{graph}}+\lambda_{\mathrm{diag}}\mathcal L_{\mathrm{diagram}}$.
- **Especificación e implementación (pp. 429–431).** A nivel del lenguaje, $\mathcal L_{\mathrm{total}}=\mathcal L_{\mathrm{task}}+\lambda_{\mathrm{struct}}\mathcal L_{\mathrm{struct}}+\lambda_{\mathrm{dyn}}\mathcal L_{\mathrm{dyn}}$. En el experimento, `Transition` $\subseteq X\times X$ da $A\in\{0,1\}^{|X|\times|X|}$ y GT produce $H=[h_1,\ldots,h_{|X|}]^\top\in\mathbb R^{|X|\times d}$. Las aristas dirigidas $(s,s-1)$ y $(s,s+1)$ válidas alimentan tanto *message passing* de GT como el regularizador DB:
  $$
  \mathcal L_{\mathrm{struct}}=\frac{1}{|E|}\sum_{(i,j)\in E}\|h_i-h_j\|_2^2,\qquad E=\{(i,j):A_{ij}=1\}.
  $$
  La fuente presenta como forma laplaciana equivalente $\mathcal L_{\mathrm{struct}}=|E|^{-1}\operatorname{tr}(H^\top LH)$, $L=D-A$. La pérdida implementada es $\mathcal L_{\mathrm{total}}=\mathcal L_{\mathrm{TD}}+\lambda_{\mathrm{struct}}\mathcal L_{\mathrm{struct}}$: GT usa $\lambda_{\mathrm{struct}}=0$ y GT+DB usa $\lambda_{\mathrm{struct}}>0$.
- **Figura 69 (p. 430).** *Line-world* sintético: estados 0 a 31, flechas left/right entre vecinos y recompensa de meta en 31; inicio aleatorio, *action slip* de probabilidad 0.10, ruido gaussiano en recompensas ($\sigma=0.05$). MLP es la referencia state-to-Q sin geometría explícita; GT y GT+DB comparten la arquitectura sensible a transiciones.

## Afirmaciones programáticas y evidencia empírica

**Programa (pp. 431–434).** Las *proto-value functions* (PVF) extraen bases espectrales de la geometría de 0-formas; *successor representations* (SR) codifican ocupaciones futuras descontadas bajo una política. GT+DB aprende geometría con la tarea y no subsume PVF ni SR. Extender del 1-esqueleto a motivos tipados, caminos conmutativos, transiciones reversibles o submetas mediante 2-símplices y restricciones superiores queda como propuesta de planificación topológica.

**Evidencia (p. 432, tabla 56).** 30 corridas, diez por modelo; meta: tasa de éxito móvil $\ge 0.80$ en ventana de 20 episodios. IC al 95% tal como los informa la fuente.

| Modelo | AUC Return | Final Success | Episodes-to-Target | Reach Rate |
|---|---|---|---|---|
| GT | 57.055 [41.767, 71.145] | 0.665 [0.585, 0.725] | 196.4 [160.5, 234.8] | 0.900 |
| GT+DB | 165.078 [155.904, 175.013] | 0.882 [0.868, 0.897] | 55.6 [46.5, 65.3] | 1.000 |
| MLP | 123.398 [109.843, 137.357] | 0.807 [0.743, 0.863] | 60.9 [28.5, 97.8] | 1.000 |

## Cautelas del propio autor

Una pérdida sobre aristas no comprueba conmutación: para ello harían falta una dinámica latente explícita y un residual de conmutación medido (pp. 427–430). La regularización depende de que la proximidad latente sea válida para la tarea; la inclusión de clases no implica mejores retornos o generalización (pp. 431, 433). El experimento no reporta test de hipótesis, no mide sobreajuste y no establece ventajas generales de RL (pp. 432–434).

## Referencias a trabajos previos

Mahadevan (2005), *Proto-value functions* (pp. 431, 434); Dayan (1993), *successor representation* (pp. 431, 434); Sutton y Barto (1998), RL, y Mahadevan (2025h), formulación coalgebraica (p. 434).

## Observaciones de extracción

- **POSIBLE ERROR (p. 429):** la segunda versión del cuadrado usa $\widehat F$ sin definirla ni tiparla y llama *functor* a $F$, que en p. 427 figura como flecha del portador. *Setup* reutiliza $F$ para el funtor de transición. Se conservan los tres usos.
- **POSIBLE ERROR (p. 430):** con la adyacencia simétrica de los vecinos izquierda/derecha y $E$ de pares dirigidos, la suma en $E$ cuenta cada arista no dirigida dos veces, mientras que la traza con el Laplaciano usual $D-A$ la cuenta una vez. Las dos fórmulas impresas difieren por un factor 2 bajo esa convención. Además, p. 428 usa la suma sin la normalización de p. 430.
