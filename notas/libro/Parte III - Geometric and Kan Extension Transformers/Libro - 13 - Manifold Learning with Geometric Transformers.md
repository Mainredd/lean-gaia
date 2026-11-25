---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Manifold Learning with Geometric Transformers"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "183–189"
estado: "extracción asistida; sin revisión del tesista"
---

# Manifold Learning with Geometric Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 183–189. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Distingue qué información relacional recibe un modelo y qué operador la procesa. Presenta *Hodge Laplacians* y *message passing* sobre testigos triangulares, y contrasta una recuperación sintética favorable con un resultado negativo en recomendación. La ventaja de exponer testigos de orden superior se plantea como pregunta empírica bajo un presupuesto de representación dado.

## Estructura

- From Point Clouds to Witnessed Relations (p. 183).
- Classical Manifold Learning Is Not One Operator (pp. 183–184).
- Boundary Operators and Hodge Laplacians (p. 184).
- From a Typed Instance to a Simplicial Complex; What the Geometric Transformer Realizes (p. 185).
- Controlled Relational Recovery (pp. 186–187): World and preregistered endpoint; The decisive capacity diagnostic (p. 186).
- MovieLens: A Registered Negative Result (p. 187).
- Categorical and Coalgebraic Claim Boundaries (pp. 187–188).
- A Reproducible Comparison Contract (p. 188).
- Conclusion (pp. 188–189); Suggested Reading (p. 189).

## Definiciones

**(sin número, p. 184) — Boundary operators.** Para un complejo simplicial finito orientado $K$, $C_k(K;\mathbb R)$ denota sus $k$-cadenas y $B_k:C_k(K;\mathbb R)\to C_{k-1}(K;\mathbb R)$ es la matriz de borde. La identidad de cadenas es $B_kB_{k+1}=0$.

**(sin número, p. 184) — Hodge Laplacian.** En un complejo sin pesos y con productos internos estándar, actúa en $k$-cocadenas mediante $L_k=B_k^\top B_k+B_{k+1}B_{k+1}^\top$. En vértices $L_0=B_1B_1^\top$; en aristas $L_1=B_1^\top B_1+B_2B_2^\top$ combina adyacencia inferior por vértices y superior por triángulos. Con pesos se requieren los adjuntos correspondientes.

## Construcciones y ejemplos clave

- **Métodos clásicos (pp. 183–184).** ISOMAP estima distancias geodésicas por caminos mínimos y usa *multidimensional scaling*; LLE aprende pesos de reconstrucción local y procura preservarlos; Laplacian Eigenmaps usa autovectores de autovalor bajo; UMAP combina pertenencias difusas locales en un grafo ponderado y optimiza un grafo difuso de dimensión baja. No son el mismo operador.
- **Typed instance y testigos (fig. 30, p. 185).** Un *sketch* finito declara $A\xrightarrow{R}B$, $B\xrightarrow{S}C$ y $A\xrightarrow{T}C$. Una instancia asigna conjuntos a tipos y funciones o relaciones a flechas. Se pueden registrar triples $(a,b,c)$ donde se cumplen $R(a,b), S(b,c), T(a,c)$; tras elegir orientaciones, esos 2-símplices determinan las incidencias junto con las aristas. La figura enlaza vértices tipados, aristas tipadas y triángulos seleccionados; los tres alimentan una realización espectral, UMAP o neuronal. Un *simplicial set* o una construcción de eventos tipados puede retener testigos distintos con igual frontera, a diferencia de un complejo simplicial.
- **Capa triangle-aware (p. 185).** Una realización posible es
  $$
  h_v^{(\ell+1)}=h_v^{(\ell)}+\sum_{e\ni v}\phi_\ell(h_e^{(\ell)},\operatorname{type}(e))+\sum_{\tau\ni v}\psi_\ell(h_\tau^{(\ell)},\operatorname{type}(\tau)).
  $$
  La ablación *edge-only* elimina la última suma. Para *Diagrammatic Backpropagation* el capítulo propone registrar y medir residuos de caminos, por ejemplo $r_\triangle(a)=T(a)-(S\circ R)(a)$, en vez de identificar mensajes triangulares con penalizaciones de conmutatividad.

## Afirmaciones programáticas y evidencia empírica

**Recuperación controlada (tabla 12, p. 186).** Mundo de 400 objetos $A$, 120 $B$ y 120 $C$, en cuatro grupos; $R,S$ tienen grado ocho y 5% de ruido entre grupos. El modo oculto de cada $A$ fija el cierre de $T$ vía $S\circ R$: 0.95 en modo 0 y $p_{\mathrm{close},1}=0.15$ en el punto registrado. El objetivo es recuperar el modo en objetos reservados. DB+GT usa cuatro capas aleatorias no entrenadas de 64 coordenadas con semilla de modelo fija; solo se supervisa el *probe* logístico estratificado de cinco pliegues, sobre diez semillas de datos. DB+GT *triangle-aware* reducido a 2D por PCA obtuvo exactitud **0.906 ± 0.014**, ROC AUC **0.905 ± 0.015**; *edge-only* en 64D, **0.508 ± 0.027 / 0.509 ± 0.027**; UMAP con triángulos en 2D, **0.545 ± 0.060 / 0.568 ± 0.101**; *pooled Hodge* $L_1$, **0.519 ± 0.011 / 0.499 ± 0.051**. Las diferencias de exactitud frente a UMAP con solo $R$ y a UMAP con triángulos en 2D fueron 0.400 y 0.361, con intervalos *bootstrap* pareados al 95% $[0.380,0.421]$ y $[0.321,0.390]$. En el barrido posterior, UMAP con triángulos llegó a 0.839 ± 0.074 en 6D y 0.906 ± 0.014 en 8D.

**MovieLens 100K (tabla 13, p. 187).** 100.000 valoraciones, 943 usuarios y 1.682 películas; partición cronológica por usuario 80/10/10 para representación, selección de regularización y test. Cada `RatingEvent` de entrenamiento aporta un triángulo usuario–película–evento. *Probe* compartido con dos coordenadas de usuario y dos de película. En cinco semillas, DB+GT *triangle-aware* frente a *edge-only*: NDCG@10 **0.025 ± 0.011 / 0.025 ± 0.002**, Recall@10 **0.026 ± 0.013 / 0.029 ± 0.003**, RMSE **1.156 ± 0.001 / 1.159 ± 0.003**. Popularidad obtiene NDCG@10 0.069 y factorización matricial 2D, RMSE 1.000 ± 0.005. No se supera el criterio registrado de RMSE ni se conserva la estimación de una única corrida como evidencia de generalización.

**Programa (pp. 187–188).** Para una coálgebra $\gamma:X\to TX$ y dinámica representada $\widehat\gamma:FX\to\widehat T(FX)$, hace falta una comparación explícita entre $FT$ y $\widehat TF$ y un cuadrado conmutativo. Para comparaciones reproducibles, fijar esquema y regla de testigos, información de los *baselines*, grado y *readout*, dimensión y recursos, métricas fuera de entrenamiento con incertidumbre, auditorías de incidencia o de caminos y controles con testigos permutados, omitidos o irrelevantes.

## Cautelas del propio autor

- UMAP tiene motivación en *simplicial sets* pero su objetivo estándar compara 1-esqueletos ponderados. Un autoespacio de $L_1$ vive en aristas: no es un *embedding* de nodos sin *readout*, y un *pooling* fallido no invalida Hodge en general (pp. 184, 187).
- Tres aristas no declaran por sí solas un triángulo semántico, y un testigo no prueba $T=S\circ R$. Un GT tampoco garantiza un operador de Hodge, identidades simpliciales o universalidad (p. 185).
- La ventaja controlada se refiere al cuello de botella 2D del protocolo: también se pueden codificar testigos con nodos de evento o atributos de grafo. No se generaliza a MovieLens (pp. 183, 186–189).
- Entrenar sobre transiciones no prueba un *lifting*; la nube no se demuestra variedad suave ni el complejo su triangulación. La geometría no hace causales las *features* informadas por el futuro ni convierte la agregación KET en *Kan extension* (pp. 187–188).

## Referencias a trabajos previos

Belkin y Niyogi (2003), Laplacian Eigenmaps; McInnes et al. (2018) y Spivak (2009), UMAP y trasfondo simplicial difuso (pp. 184, 189). Belkin et al. (2006), regularización; Bengio et al. (2004), extensiones fuera de muestra; Ghrist (2014) y Edelsbrunner et al. (2002), topología simplicial y homología (p. 189).

## Observaciones de extracción

- **POSIBLE ERROR de tipos (p. 185).** El *sketch* admite relaciones y asignaciones a conjuntos; el residuo por resta solo se lee literalmente cuando ambas evaluaciones están definidas y tienen valores en un codominio con resta, o tras especificar una codificación. La fórmula se conserva tal como aparece.
