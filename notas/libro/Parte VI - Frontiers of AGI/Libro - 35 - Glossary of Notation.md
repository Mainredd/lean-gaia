---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Glossary of Notation"
parte: "Apéndices"
paginas: "473–475"
estado: "extracción asistida; sin revisión del tesista"
---

# Glossary of Notation

> Fuente: Mahadevan, *Categories for AGI*, pp. 473–475. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

El apéndice reúne las convenciones principales del libro para categorías, construcciones universales, topología, causalidad y aprendizaje. Los símbolos no tienen un significado global único; prevalecen las definiciones locales de cada capítulo.

## Estructura

- *Categories, maps, and diagrams* (p. 473).
- *Universal constructions and representation*; *Geometry, topology, and local-to-global structure* (p. 474).
- *Probability and causality*; *Learning, decisions, and dynamics*; *Boundary: How to use this glossary* (p. 475).

## Construcciones y ejemplos clave

### Categories, maps, and diagrams (p. 473)

| Símbolo | Significado y uso en el libro |
|---|---|
| $\mathcal C,\mathcal D$ | Categorías: colecciones ambientes de objetos y morfismos tipados. La negrita, como en $\mathbf{Set}$, distingue categorías con nombre. |
| $\operatorname{Ob}(\mathcal C)$ | Objetos de $\mathcal C$: clase de objetos de la categoría. |
| $\mathcal C(X,Y)$, $\operatorname{Hom}_{\mathcal C}(X,Y)$ | Morfismos de $X$ a $Y$; forman un *hom-set* si la categoría es localmente pequeña. |
| $f:X\to Y$ | Morfismo con dominio $X$ y codominio $Y$: aplicación tipada, cómputo, traducción o proceso. |
| $g\circ f$ | Compuesto de $f:X\to Y$ y $g:Y\to Z$: primero $f$, después $g$. |
| $\mathrm{id}_X$ | Morfismo identidad de $X$; unidad para la composición en $X$. |
| $\mathcal C^{\mathrm{op}}$ | Categoría opuesta: se invierten los morfismos de $\mathcal C$. |
| $F:\mathcal C\to\mathcal D$ | Funtor: preserva identidades y composición. |
| $\eta:F\Rightarrow G$ | Transformación natural: familia coherente de aplicaciones $\eta_X:F(X)\to G(X)$. |
| $[\mathcal C,\mathcal D]$ | Categoría de funtores $\mathcal C\to\mathcal D$ y sus transformaciones naturales. |
| $D:J\to\mathcal C$ | Diagrama de forma $J$: funtor que codifica una familia estructurada de objetos y aplicaciones. |
| $\Delta X$ | Diagrama constante en $X$: envía a $X$ todo objeto de la categoría de índices. |

### Universal constructions and representation (p. 474)

| Símbolo | Significado y uso en el libro |
|---|---|
| $yX=\mathcal C(-,X)$ | *Yoneda embedding* de $X$: representa el objeto por la familia de morfismos con destino en él. |
| $\widehat{\mathcal C}=[\mathcal C^{\mathrm{op}},\mathbf{Set}]$ | Categoría de prehaces sobre $\mathcal C$; ambiente para sondas relacionales, contextos y datos locales. |
| $\lim D$ | Límite de $D$: ensamblaje compatible universal; incluye productos, ecualizadores y *pullbacks*. |
| $\operatorname{colim} D$ | Colímite de $D$: pegado o agregación universal; incluye coproductos, coecualizadores y *pushouts*. |
| $X\times_Z Y$ | *Pullback*: objeto universal para dos morfismos con codominio común. |
| $X\amalg_Z Y$ | *Pushout*: pegado universal de $X$ e $Y$ a lo largo de $Z$. |
| $F\dashv G$ | $F$ es adjunto izquierdo de $G$; correspondencia natural $\mathcal D(FX,Y)\cong\mathcal C(X,GY)$. |
| $\eta:\mathrm{Id}\Rightarrow GF$ | Unidad de una adjunción: aplicación canónica de un objeto al compuesto derecho después de izquierdo. |
| $\varepsilon:FG\Rightarrow\mathrm{Id}$ | Counidad de una adjunción: aplicación canónica desde el compuesto izquierdo después de derecho. |
| $\operatorname{Lan}_K F$ | Extensión de Kan izquierda de $F$ a lo largo de $K$: universal para morfismos salientes, a menudo realizada por colímites. |
| $\operatorname{Ran}_K F$ | Extensión de Kan derecha de $F$ a lo largo de $K$: universal para morfismos entrantes, a menudo realizada por límites. |
| $\int^c P(c,c)$ | *Coend*: agregación universal de tipo cociente usada en *attention* y en construcciones de *coends* topológicos. |
| $\int_c P(c,c)$ | *End*: objeto universal de compatibilidad dual de un *coend*. |

### Geometry, topology, and local-to-global structure (p. 474)

| Símbolo | Significado y uso en el libro |
|---|---|
| $K,X$ | Complejo simplicial o dominio geométrico; el contexto distingue complejo abstracto, espacio o geometría de datos. |
| $C_k(K)$ | $k$-cadenas sobre $K$: combinaciones lineales de $k$-símplices. |
| $\partial_k:C_k\to C_{k-1}$ | Operador de borde; satisface $\partial_{k-1}\partial_k=0$. |
| $H_k(K)$ | $k$-ésimo grupo de homología; detecta rasgos topológicos de dimensión $k$. |
| $\mathcal F$ | Prehaz o haz: asigna datos locales a contextos, con aplicaciones de restricción. |
| $\mathcal F(U)$ | Secciones sobre $U$: datos visibles en el contexto o abierto $U$. |
| $\rho^U_V$ | Restricción de $U$ a $V\subseteq U$: lleva secciones locales a un contexto menor. |
| $\mathbf{Sh}_j(\mathcal C)$ | Categoría de $j$-haces para una topología de Lawvere–Tierney $j$. |
| $\Omega$ | Clasificador de subobjetos: objeto de valores de verdad del topos. |
| $a_j$ | $j$-*sheafification*: refleja un prehaz en la categoría de $j$-haces. |
| $U\Vdash_j\varphi$ | *Forcing* $j$-local: $\varphi$ vale en el estadio $U$ con la topología elegida. |
| $X\simeq Y$ | Equivalencia o equivalencia débil, según el contexto homotópico o de categorías de modelos. |
| $\operatorname{Ho}(\mathcal C)$ | Categoría homotópica: localización de $\mathcal C$ en sus equivalencias débiles. |

### Probability and causality (p. 475)

| Símbolo | Significado y uso en el libro |
|---|---|
| $\mathbb P,P$ | Medida de probabilidad o distribución; la ley observacional o de intervención ambiente se especifica localmente. |
| $\mathbb E_P[f]$ | Esperanza de $f$ bajo $P$: promedio estadístico respecto de una medida especificada. |
| $P(Y\mid X=x)$ | Distribución condicional: observar $X=x$ no es por sí solo intervenir. |
| $P(Y\mid\mathrm{do}(X=x))$ | Distribución de intervención: ley resultante de la intervención causal declarada. |
| $X\perp\!\!\!\perp Y\mid Z$ | Independencia condicional de $X$ e $Y$ dado $Z$. |
| $\mathcal G_{\overline X}$ | Grafo sin flechas entrantes a $X$; cirugía de grafos en el *do-calculus*. |
| $\mathcal G_{\underline X}$ | Grafo sin flechas salientes de $X$; cirugía complementaria. |
| $\mathrm{DAG},\mathrm{CPDAG}$ | Grafo acíclico dirigido y grafo acíclico parcialmente dirigido completado: estructuras causales y representantes de equivalencia de Markov. |
| $D_{\mathrm{KL}}(P\Vert Q)$ | Divergencia de Kullback–Leibler: compara dos medidas de probabilidad identificadas; no aporta por sí sola una interpretación causal. |
| $\frac{dP}{dQ}$ | Derivada de Radon–Nikodym: densidad de $P$ respecto de $Q$ cuando existe. |
| $j\text{-}\mathrm{do}(X=x)$ | Intervención sensible a la cobertura, interpretada respecto de la $j$-cobertura elegida. |

### Learning, decisions, and dynamics (p. 475)

| Símbolo | Significado y uso en el libro |
|---|---|
| $X\in\mathbb R^{n\times d}$ | Secuencia de $n$ vectores de ancho $d$: representación estándar de *tokens* o rasgos estructurados. |
| $Q,K,V$ | Arreglos de *query*, *key* y *value*: variables de la atención del Transformer. |
| $\mathrm{softmax}$ | Exponencial normalizada: convierte *attention scores* o *logits* en pesos normalizados. |
| $\theta$ | Parámetros entrenables de un modelo, módulo o política. |
| $\mathcal L(\theta)$ | Objetivo escalar: pérdida propia de la tarea; las restricciones categóricas pueden refinar su construcción o interpretación. |
| $X\xrightarrow{\gamma}F(X)$ | $F$-coálgebra: sistema con estados observado por la interfaz $F$. |
| $\nu F$ | $F$-coálgebra final: dominio universal de comportamientos posiblemente infinitos, cuando existe. |
| $\pi(a\mid s)$ | Política: distribución sobre acciones $a$ en el estado $s$. |
| $V^\pi,Q^\pi$ | Funciones de valor de estado y de acción: retorno esperado bajo $\pi$. |
| $T^\pi,T^*$ | Operadores de Bellman: actualizaciones de evaluación de política y de optimalidad. |
| $\mathrm{UDM}$ | *Universal decision model*: construcción de decisión organizada mediante extensión universal. |
| $\operatorname{Lan}_J F,\operatorname{Ran}_J F$ | Extensiones de decisión izquierda y derecha: construcciones universales de agregación y consistencia de los capítulos sobre decisión. |

## Cautelas del propio autor

**Boundary: How to use this glossary (p. 475).** Ante un símbolo sobrecargado, mirar su tipo y el diagrama: el mismo glifo con otros dominios, codominios o propiedades universales puede designar otra construcción.
