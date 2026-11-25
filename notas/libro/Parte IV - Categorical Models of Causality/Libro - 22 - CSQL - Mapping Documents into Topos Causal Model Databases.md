---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "CSQL: Mapping Documents into Topos Causal Model Databases"
parte: "IV — Categorical Models of Causality"
paginas: "305–341"
estado: "extracción asistida; sin revisión del tesista"
---

# CSQL: Mapping Documents into Topos Causal Model Databases

> Fuente: Mahadevan, *Categories for AGI*, pp. 305–341. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

CSQL compila afirmaciones causales extraídas de documentos en tablas Parquet consultables con SQL. Conserva procedencia, polaridad y soporte de los *local causal models* (LCMs), o ingiere afirmaciones ya extraídas por otro sistema. En la Parte IV, aplica a las bases de datos el marco de los *Topos Causal Models* (TCMs): interpreta las tablas como secciones globales y ensaya *pullbacks*, *pushouts* y clasificación de predicados. Su objeto es el discurso causal, no la identificación de efectos.

## Estructura

- *Introduction* (305–306); *A Formal View of TCM-DB* (307–308: *Schema Category*, *Definition of a TCM-DB Instance*, *Global Sections and the SQL View*, *Predicates, Subobjects, and Ω*).
- *The Origin of Bipedal Walking: A Running Example* (308–309); *CSQL Data Model* (309–312); *Querying Causal Databases with CSQL* (312–314); *Example of a CSQL Database* (314–315).
- *Quantitative Properties of CSQL Databases* (315–317, incluida *Claim-graph ablation via SQL view rewriting*); *Quantitative Summary of a CSQL Atlas* (317–319); *Database Scale and Structure* (319–323); *The CSQL Data Model* (323–324); *Causal Reasoning as SQL* (325–326); *Quantitative Summary of the CSQL Corpus Database* (326–327).
- *Algorithmic Construction of CSQL Databases* (328–332); *CSQL from RAG-Compiled Causal Corpora* (332–333); *CSQL from a RAG-Compiled Causal Corpus: Testing Causal Claims (TCC)* (333–335).
- *Topos Theoretic CSQL: Red-Wine Pullbacks, Pushouts, and Ω* (335–336); *Applying Topos Causal Models in the TCC Domain: Pullback and Method-Conflict Subobjects* (336–338); *CSQL over Other Domains* (338–339); *Discussion and Implications* (339); *Limitations and Future Work* (339–341); *Suggested Reading* (341).

## Definiciones

**(sin número, p. 307) — Schema category.** Categoría pequeña $\mathcal S$: sus objetos son tipos de relaciones (nodos, aristas, soporte, SCCs o tablas condicionadas por método) y sus flechas codifican claves foráneas tipadas: aristas a nodos de origen y destino; soporte a su arista y a su documento.

**(sin número, p. 307) — TCM-DB instance.** Para la categoría ambiente de TCMs $\mathcal E_{\mathrm{TCM}}$, una instancia es un funtor $I:\mathcal S\to\mathcal E_{\mathrm{TCM}}$. Cada $I(s)$ es un objeto-relación con valores en TCMs; para $f:s\to t$, $I(f):I(s)\to I(t)$ preserva estructura y codifica la restricción, proyección o clave foránea. Si $\mathcal E_{\mathrm{TCM}}=\mathbf{Set}$ se recupera la base de datos funtorial ordinaria.

**(sin número, p. 307) — Global sections and the SQL view.** $\Gamma I:\mathcal S\to\mathbf{Set}$, con $(\Gamma I)(s)=\mathcal E_{\mathrm{TCM}}(\mathbf{1},I(s))$. Las filas visibles se leen como secciones globales del objeto-relación.

**(sin número, p. 308) — Predicate.** Un predicado sobre $I(s)$ es un subobjeto $P\hookrightarrow I(s)$. Si la categoría ambiente admite clasificador de subobjetos $\Omega$, se clasifica por $\chi_P:I(s)\to\Omega$.

**(sin número, p. 316) — Outgoing mass.** Para un nodo $x$, $M_{\mathrm{out}}(x)=\sum_{(x\xrightarrow{r}y)\in E}\mathrm{score\_sum}(x,r,y)$. La concentración se mide como fracción de la masa saliente total de los principales *hubs*.

**(sin número, p. 328) — Local causal model.** Multigrafo dirigido etiquetado $M=(V_M,E_M)$, con cadena de foco y metadatos opcionales. Cada $e=(\mathtt{src},\mathtt{rel},\mathtt{dst})$ tiene etiquetas de origen y destino textuales y una frase de relación libre.

**(sin número, pp. 329–330) — Canonicalization and keying.** Con hash estable de 64 bits $H$, $\mathtt{node\_id}=H(\operatorname{canon}(x))$; $\operatorname{canon}$ normaliza caja, espacios, puntuación y guiones. $\operatorname{reltype}$ reduce la frase a un vocabulario como `CAUSES`, `INFLUENCES`, `INCREASES`, `REDUCES`, `AFFECTS`, `LEADS_TO`, con polaridad `inc`, `dec` o `unk`. La arista canónica se identifica por $\mathtt{edge\_id}=H(\mathtt{src\_id}\mathbin{\|}\mathtt{rel\_type}\mathbin{\|}\mathtt{dst\_id})$.

**(sin número, pp. 330–331) — Polarity mass and controversy.** Si $w_i$ es la masa que el LCM $i$ aporta a la arista (ajustada, si está disponible),

$$
m_{\mathtt{inc}}=\sum_{i:\mathtt{polarity}=\mathtt{inc}}w_i,\qquad
m_{\mathtt{dec}}=\sum_{i:\mathtt{polarity}=\mathtt{dec}}w_i,\qquad
m_{\mathtt{unk}}=\sum_{i:\mathtt{polarity}=\mathtt{unk}}w_i.
$$

$$
\mathrm{controversy}=\frac{\min(m_{\mathtt{inc}},m_{\mathtt{dec}})}{m_{\mathtt{inc}}+m_{\mathtt{dec}}+\epsilon}.
$$

**(sin número, pp. 335–336) — Red-wine truth object.** Para el objeto de procedencia $X_{\mathrm{rw}}$ del *pushout*, $\chi_{\mathrm{rw}}:X_{\mathrm{rw}}\to\Omega_{\mathrm{rw}}$ etiqueta cada fila con uno de los valores de $\Omega_{\mathrm{rw}}=\{\mathtt{CONSENSUS},\mathtt{WEAK\_CONSENSUS},\mathtt{A\_ONLY},\mathtt{B\_ONLY}\}$. El subobjeto $S_{\mathrm{cons}}\hookrightarrow X_{\mathrm{rw}}$ y las demás clases se recuperan por *pullback* de $\chi_{\mathrm{rw}}$ a lo largo del punto correspondiente de $\Omega_{\mathrm{rw}}$.

**(sin número, pp. 337–338) — Practical method-level Ω.** $\chi_{\mathrm{did/iv}}:X_{\mathrm{did/iv}}\to\Omega_{\mathrm{did/iv}}$, con $X_{\mathrm{did/iv}}$ la relación compartida del *pullback* DID × IV. El codominio contiene `CONSENSUS_INC`, `CONSENSUS_DEC`, `CONSENSUS_NULL` y `METHOD_CONFLICT`. Hay consenso de un signo si domina por un factor de al menos dos frente a los signos rivales en **ambas** familias; si no, el par cae en el subobjeto `METHOD_CONFLICT`.

## Construcciones y ejemplos clave

- **Atlas relacional y consultas (pp. 309–326).** `atlas_nodes` guarda conceptos y grados; `atlas_edges`, la terna `(src_id, rel_type, dst_id)`, soporte por LCM y documento y agregados de puntaje; `atlas_edge_support` vincula arista, fuente, LCM y puntaje/coupling; `atlas_scc` resume componentes fuertemente conexas. SQL ordena el *backbone*, agrupa masa por origen, une aristas consecutivas por `dst_id = src_id` (el ejemplo suma puntajes), rastrea procedencia y detecta ciclos. La *source ablation* retira aristas salientes; una variante las repondera por `0.2` para `bipedalism`.
- **Algoritmo 15 — BuildAtlas (p. 330).** Filtra LCMs por $|E_{M_i}|\ge\tau$, normaliza, agrega por clave, conserva filas de soporte y escribe Parquet, con SCCs opcionales. **Algoritmo 16 — MergeAtlases (p. 331).** Concatena soporte (opcionalmente distingue `doc_id` por atlas), reagrupa por `edge_id`, reconstruye aristas y nodos referenciados y recalcula grados.
- **Red wine (pp. 335–336, tablas 47–48).** Los dos atlas apuntan a una base común de claves de afirmación: el *exact pullback* empareja por igualdad de clave y resulta vacío. El *soft pullback* sobre la interfaz con resveratrol como origen obtiene dos testigos; el *pushout merge* pega los atlas por esos testigos, dejando las otras filas con su procedencia. Total: 566 filas, con 1 consenso, 1 consenso débil, 298 solo A y 266 solo B. Los testigos son biogénesis mitocondrial (similitud 100.0; puntaje conjunto 6.892) y función endotelial vía óxido nítrico (85.2; 4.305).
- **TCC por método (pp. 336–338, tabla 49).** `DID_FAMILY` reúne DID, TWFE y Event Study; `IV_FAMILY`, IV y 2SLS. Ambas familias apuntan a la misma interfaz `(src, dst)`; el *pullback* retiene pares compartidos y las fibras de $\chi_{\mathrm{did/iv}}$ separan los cuatro estados: 24 incrementos, 10 decrementos, 1 nulo y 6 conflictos. El atlas con separación por signo tiene 261.761 aristas.

## Afirmaciones programáticas y evidencia empírica

- **Datos reportados.** Atlas de bipedalismo: 501 nodos, 65 aristas y 717 filas de soporte; el primer *hub* concentra 74,8 % de la masa saliente y los cinco primeros, 85,7 % (pp. 317–323). Corpus de 7 atlas: 839 nodos, 450 aristas y 1.311 filas de soporte en 10 documentos (p. 327). TCC básico: 265.656 instancias en 45.319 artículos, 44 años y 1.575 cadenas de método; 295.459 nodos y 260.777 aristas (pp. 333–336).
- **Programa.** Una interfaz portable para hipótesis causales textuales, con versiones temporales, integración con datos numéricos, normalización guiada por personas y compilación incremental; una capa interventional/counterfactual necesitaría un modelo externo (pp. 339–341).

## Cautelas del propio autor

- El soporte repetido de LCMs no es replicación independiente. Los puntajes no se calibran entre dominios; un *hub* fuera de tema advierte sobre la calidad de extracción. El compilador no valida causalidad con datos ni convierte un camino en efecto identificado (pp. 314–316, 338–340).
- Una ablación borra flechas **salientes**. En un SCM, $\mathrm{do}(X=x)$ reemplaza el mecanismo de $X$, corta las **entrantes** y propaga por ecuaciones estructurales; la base no las proporciona (pp. 316–317, 326, 341).
- Los objetos $\Omega$ finitos no son el clasificador completo de un topos de objetos CSQL (p. 338).

## Referencias a trabajos previos

- Mahadevan (2026c), *Csql: Mapping documents into causal databases* (pp. 305, 341); trabajo previo sobre Democritus (pp. 305–306). Menciones a *Geometric Transformer* y *Diagrammatic Backpropagation* como antecedentes (p. 306).
- Spivak (2012), *Functorial data migration* (pp. 307, 341); Fong y Spivak (2018), *Seven Sketches in Compositionality* (p. 341); Garg y Fetzer (2026), *Causal claims in economics* (pp. 305, 332–333, 341).

## Observaciones de extracción

- No hay definiciones, resultados ni ejemplos numerados. No se da una propiedad universal del *soft pullback*, ni se explicitan los morfismos y las identificaciones del *pushout* más allá de los dos testigos. La clasificación por fibras no demuestra que esos objetos finitos sean clasificadores categóricos.
- La p. 332 dice que no hay esquema predefinido, en contraste con el esquema relacional fijo de pp. 305–306 y 323. La tabla 34 (p. 306) atribuye soporte de contrafactuales, pero pp. 316, 326 y 340–341 distinguen la ablación implementada de una intervención o un contrafactual.
