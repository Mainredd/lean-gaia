---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Homotopy in Language and Causal Inference"
parte: "IV — Categorical Models of Causality"
paginas: "343–356"
estado: "extracción asistida; sin revisión del tesista"
---

# Homotopy in Language and Causal Inference

> Fuente: Mahadevan, *Categories for AGI*, pp. 343–356. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Desarrolla la localización homotópica que sirve de especificación para DEMOCRITUS: menciones textuales → afirmaciones causales normalizadas → semántica causal.
Separa equivalencia textual, causal e interventional para consolidar paráfrasis sin borrar polaridad, tiempo, intervención, régimen ni procedencia documental.
Distingue el *nerve* ideal de un grupoide de paráfrasis del complejo finito de comparaciones observadas, y prepara el paso a semántica estocástica y *gluing* por regímenes.

## Estructura

- Introduction (p. 344); Why Homotopy Matters for DEMOCRITUS (pp. 344–345).
- From Language to Causal Content (pp. 345–347); Localization and the Homotopy Category (p. 347).
- Homotopical Repair of a Causal-Discourse Sketch (p. 348); LLMs as a Special Case (pp. 348–349).
- Causal Semantics and Markov Categories (pp. 349–350).
- Paraphrase Groupoids and Simplicial Structure (pp. 350–351); Weighted and Fuzzy Simplicial Structure (p. 351).
- Homotopy, Obstructions, and Aggregation in DEMOCRITUS (pp. 351–352): Evidence pooling, Graph consolidation, Ambiguity detection, Contradiction and polarity sensitivity, A motivating example.
- Empirical Boundary of the Current System (pp. 352–353); On Model Structures (p. 353); Outlook: Homology and Higher Invariants (pp. 353–354).
- Bridge to Markov Categories, j-Stable Semantics, and Topos Causality (pp. 354–355); Summary (pp. 355–356); Suggested Reading (p. 356).

## Definiciones

**(sin número, p. 343) — Tres niveles de equivalencia.** Equivalencia textual: dos enunciados son paráfrasis. Equivalencia causal: inducen la misma afirmación causal normalizada. Equivalencia interventional: las afirmaciones tienen la misma semántica respecto de una familia elegida de intervenciones.

**Def. 62 (p. 345) — Syntax category of causal mentions.** Los objetos de $\mathcal S_{\mathrm{causal}}$ son fragmentos o pasajes breves extraídos de un corpus con supuesto contenido causal. Una flecha $u\to v$ representa una reescritura que preserva semántica, una paráfrasis, un paso de normalización o una transformación discursiva.

**Def. 63 (pp. 345–346) — Causal semantics category.** Los objetos de $\mathcal C_{\mathrm{causal}}$ son afirmaciones normalizadas $c=(X,Y,r,s,\tau,\kappa,q)$: $X$ e $Y$ son variables o expresiones estructuradas de causa y efecto; $r$ es el tipo de relación (p. ej., *causes*, *promotes*, *inhibits*, *correlates-with*, *enables*); $s$ es polaridad o dirección con signo; $\tau$ es alcance temporal; $\kappa$ es régimen, contexto o condicionamiento; $q$ registra matices como reserva, fuente, fuerza o confianza. Los morfismos preservan estructura: refinamientos ontológicos, identificaciones que preservan contexto y debilitamientos o refuerzos admisibles de calificadores.

**Def. 64 (p. 346) — Causal extraction functor.** $E:\mathcal S_{\mathrm{causal}}\to\mathcal C_{\mathrm{causal}}$ asigna a cada mención su afirmación causal normalizada.

**Def. 65 (p. 346) — Weak equivalence.** Una flecha $f:u\to v$ de $\mathcal S_{\mathrm{causal}}$ es una *weak equivalence* si $E(f)$ es un isomorfismo. El texto lo expresa también como inducir el mismo contenido causal normalizado. $W_E$ contiene todos los objetos y exactamente las flechas enviadas a isomorfismos por $E$.

**Def. 66 (p. 347) — Homotopy category of causal mentions.** Cuando existe la localización,

$$
\operatorname{Ho}(\mathcal S_{\mathrm{causal}}):=\mathcal S_{\mathrm{causal}}[W_E^{-1}],
$$

obtenida invirtiendo formalmente las flechas de $W_E$.

**(sin número, p. 348) — Corpus realization, compositionality y homotopy repair.** En el *sketch* finito $\mathbb S_{\mathrm{Dem}}=(S,\mathcal D,\mathcal L,\mathcal K)$, los generadores representan menciones, afirmaciones, documentos, regímenes, solapamientos y ensamblajes del corpus; $\mathcal D$ expresa acuerdos entre rutas, $\mathcal L$ da conos locales sobre interfaces comunes y $\mathcal K$ da coconos que preservan procedencia. Sea $J=\operatorname{Path}(S)$ y sea $q_{\mathcal D}:J\to J/{\sim_{\mathcal D}}$ el cociente por las ecuaciones de caminos. Una realización es $D:J\to\mathcal S_{\mathrm{causal}}$. Composicionalidad estricta pide factorizar $D$ por $q_{\mathcal D}$ realizando los conos y coconos distinguidos; composicionalidad homotópica pide

$$
\bar D:J/{\sim_{\mathcal D}}\longrightarrow\mathcal S_{\mathrm{causal}}[W_E^{-1}]\qquad\text{y}\qquad QD\cong\bar Dq_{\mathcal D}.
$$

Un *homotopy repair* reemplaza o amplía el diagrama observado con datos débilmente equivalentes para los que existe esa factorización.

**Def. 67 (p. 348) — Enriched syntax category of language prefixes.** $\mathcal L$ es una categoría enriquecida en $[0,1]$ cuyos objetos son cadenas o prefijos de tokens. $\mathcal L(x,y)\in[0,1]$ mide hasta qué punto $y$ es una continuación admisible o una extensión de $x$ que preserva semántica.

**Def. 68 (p. 348) — Semantic category.** La categoría de funtores enriquecidos $\widehat{\mathcal L}:=[0,1]^{\mathcal L}$ tiene como objetos *copresheaves* enriquecidos $F:\mathcal L\to[0,1]$, interpretables como vecindarios semánticos o perfiles de completado.

**Def. 69 (p. 349) — Semantic realization functor.** Dada una *Markov category* $\mathcal M$ que representa la semántica estocástica del dominio, el libro da $\llbracket-\rrbracket:\mathcal C_{\mathrm{causal}}\to\mathcal M$, que asigna a cada afirmación normalizada $c$ un morfismo estocástico o estructurado de $\mathcal M$.

**Def. 70 (pp. 349–350) — Interventional equivalence.** Para una familia elegida $\mathcal I$ de intervenciones, $c\simeq_{\mathrm{int}}c'$ si sus realizaciones concuerdan en todas las intervenciones de $\mathcal I$. El acuerdo puede ser igualdad de distribuciones interventional, igualdad de morfismos estocásticos tras componer con intervenciones admisibles, o acuerdo en una cobertura de regímenes comparables en semántica $j$-*stable*.

**Def. 71 (p. 350) — Paraphrase groupoid.** Para $c\in\mathcal C_{\mathrm{causal}}$, $\mathcal G_c$ tiene objetos $u\in\mathcal S_{\mathrm{causal}}$ con $E(u)\cong c$ y como flechas las paráfrasis invertibles entre ellos.

**Def. 72 (p. 350) — Nerve.** $N(\mathcal G_c)$ es el *simplicial set* cuyos $n$-símplices son cadenas de $n$ flechas componibles de $\mathcal G_c$. Su realización geométrica es el *classifying space* $B\mathcal G_c$.

**Def. 73 (pp. 350–351) — Observed compatibility complex.** En $K_c^{\mathrm{obs}}$ los vértices son menciones extraídas elegibles para representar $c$; las aristas son decisiones de compatibilidad por pares registradas por el sistema. Un $n$-símplice solo está presente si se certificó explícitamente la compatibilidad conjunta de las $n+1$ menciones. El cierre por caras exige que cada comparación certificada se restrinja a comparaciones de menor orden también verificadas.

**Def. 74 (p. 351) — Weighted paraphrase complex.** Para $c$ normalizada, consiste en un *simplicial set* $X_c$ y un mapa $w:X_c\to[0,1]$ que asigna confianza a cada símplice. El peso de un símplice no supera el mínimo de los pesos de sus caras.

## Resultados

**Proposición 3 (p. 346) — Normalization-induced relative category.** $(\mathcal S_{\mathrm{causal}},W_E)$ es una categoría relativa y las *weak equivalences* satisfacen *two-out-of-three*.

**Prueba en el libro:** completa. $E$ preserva identidades y composición, por lo que $W_E$ es una subcategoría con todos los objetos; si dos de $E(f),E(g),E(gf)=E(g)E(f)$ son isomorfismos, también lo es el tercero.

**Proposición 4 (p. 347) — Zig-zag de weak equivalences.** Si $u,v\in\mathcal S_{\mathrm{causal}}$ están conectados por un zig-zag de flechas de $W_E$, se vuelven isomorfos en $\operatorname{Ho}(\mathcal S_{\mathrm{causal}})$.

**Prueba en el libro:** completa. Cada flecha del zig-zag se vuelve invertible; el zig-zag da un isomorfismo.

**Resultado (sin número, p. 347) — Factorización de la extracción.** Con $Q:\mathcal S_{\mathrm{causal}}\to\mathcal S_{\mathrm{causal}}[W_E^{-1}]$, existe $\bar E:\mathcal S_{\mathrm{causal}}[W_E^{-1}]\to\mathcal C_{\mathrm{causal}}$ con $\bar E Q=E$ y la unicidad canónica de la factorización.

**Prueba en el libro:** completa por aplicación de la propiedad universal de la localización: $E$ invierte $W_E$.

**Resultado (sin número, p. 350) — Nerve de un grupoide.** El *nerve* de un grupoide genuino es un *Kan complex*: sus *horns* ya tienen *fillers*.

**Prueba en el libro:** ausente.

## Construcciones y ejemplos clave

- **Ejemplo 15 (pp. 346–347).** Tres menciones —interrupciones del suministro que perjudican márgenes, problemas de suministro que presionan márgenes y cuellos logísticos que reducen rentabilidad— pueden normalizarse como $(\mathtt{supply\_chain\_disruption},\mathtt{margin},\mathtt{inhibits},-,\tau,\kappa,q)$.
- **Interpretación del *nerve* (p. 350).** Vértices: menciones de $c$; aristas: identificaciones de paráfrasis; triángulos: ternas coherentes; los símplices superiores codifican compatibilidades de mayor orden. Las ausencias se buscan en $K_c^{\mathrm{obs}}$, no en el *nerve* ideal.
- **DEMOCRITUS y CSQL (pp. 346–347, 351–352).** Normalización de entidades, relación, polaridad, tiempo, calificadores y confianza. Las claves de afirmación y las decisiones guardadas aproximan la localización: las tres reformulaciones de inversión digital y expansión del canal directo pueden consolidarse en una sola arista con soporte agregado y procedencia conservada. Las familias se distinguen como coherentes, parcialmente pegadas o desconectadas.

## Afirmaciones programáticas y evidencia empírica

- **Programa (pp. 348–349, 353–355).** La obstrucción del *sketch* es la falta de factorización estructural tras localizar, no una distancia entre embeddings. Los *k*-NN LMs suavizan el comportamiento de prefijos; no sustituyen la construcción universal. Ponderar complejos y calcular homología u otros invariantes sobre objetos validados son pasos propuestos; su utilidad diagnóstica sigue abierta. Una familia puede pegar lingüísticamente y no hacerlo sobre los regímenes pertinentes.
- **Benchmark de extracción (p. 352).** En 404 pasajes agrupados de AltLex, congelados para la comparación, UniCausal obtiene $59.2\%$ de F1 de clasificación y $43.6\%$ de macro F1 de spans; el adaptador restringido de DEMOCRITUS obtiene $57.1\%$ y $39.1\%$. DEMOCRITUS tiene mayor *recall* ($80.9\%$ frente a $68.7\%$) y menor precisión ($44.1\%$ frente a $52.0\%$). No se evalúa localización.
- **Auditorías y casos (pp. 352–353).** Los artefactos muestran clases, conteos de soporte, regímenes, etiquetas de pegado y procedencia. Respaldan la inspección y el diagnóstico, no la verdad causal ni la validación independiente de cada decisión.

## Cautelas del propio autor

- CSQL no calcula una localización certificada formalmente (p. 347). El *repair* es de nivel base: no define un funtor tangente sobre el discurso ni resuelve una factorización infinitesimal de $TD$ (p. 348).
- En $K_c^{\mathrm{obs}}$, un símplice ausente puede indicar falta de evidencia, una prueba pendiente o incoherencia. El sistema no realiza *fibrant replacement* ni calibra externamente el modelo de pesos propuesto (pp. 350–351). Agregar paráfrasis no vuelve independientes sus fuentes (p. 351).
- El *Admission contract* separa evaluación de extracción, evaluación de localización y fundamentación causal (p. 353): el benchmark omite recuperación, normalización, localización y pegado; el texto solo no identifica mecanismos causales.
- Ni la sintaxis cruda ni cualquier categoría de un LLM son automáticamente *model categories*. Las estructuras de modelos conocidas se invocan tras pasar a objetos simpliciales o grupoidales adecuados; el paso primario sigue siendo localizar (p. 353).

## Referencias a trabajos previos

- Mahadevan (2025e), *A rose by any other name would smell as sweet: Categorical homotopy theory for large language models*, pp. 344 y 356; Mahadevan (2026d), *Democritus: Homotopy-localized causal discourse extraction from language*, pp. 343–344 y 356.
- Khandelwal et al. (2020), *k*-NN language models, pp. 344 y 356; Quillen (1967), pp. 353 y 356; May (1992) y Tan et al. (2023), objetos simpliciales y benchmark/modelos de extracción, respectivamente, p. 356.

## Observaciones de extracción

- **POSIBLE ERROR (pp. 346–347, Def. 65 y glosa):** que dos objetos tengan la misma imagen por $E$ no garantiza que haya entre ellos un zig-zag en $W_E$ ni que toda flecha entre ellos se envíe a un isomorfismo. La Proposición 4 sí explicita la hipótesis del zig-zag.
- **POSIBLE ERROR (p. 349, Def. 69):** un funtor con codominio $\mathcal M$ envía objetos a objetos; el enunciado dice que envía una afirmación (objeto) a un morfismo de $\mathcal M$, sin especificar una categoría de flechas o de realizaciones.
- **Notación (pp. 348, 351):** el capítulo no explicita aquí la base monoidal del enriquecimiento en $[0,1]$. En la Def. 74, $w:X_c\to[0,1]$ se describe como una asignación sobre símplices, sin especificar un codominio simplicial.
