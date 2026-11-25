---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Causal Claims from Language"
parte: "IV — Categorical Models of Causality"
paginas: "213–220"
estado: "extracción asistida; sin revisión del tesista"
---

# Causal Claims from Language

> Fuente: Mahadevan, *Categories for AGI*, pp. 213–220. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

DEMOCRITUS compila un documento en un grafo de afirmaciones de forma causal.  
A partir del mismo grafo produce dos vistas: una proyección geométrica y un ranking de vecindarios dirigidos.  
La capa posterior examina compatibilidad entre afirmaciones; el capítulo distingue esta tarea de la identificación causal y prepara el paso a trayectorias temporales.

## Estructura

- *From a Document to a Finite Causal Presentation* — pp. 213–214.
- *The Typed Presentation* — p. 214.
- *Relational Geometry with the Geometric Transformer* — pp. 214–215.
- *Ranking Local Neighborhoods* — pp. 215–216.
- *A Running Example: Dark Chocolate and Aging* — p. 216.
- *An Empirical Audit across Four Domains* — p. 217.
- *External Calibration against UniCausal* — pp. 217–218.
- *Geometry and Completion: A Boundary on the Claims* — pp. 218–219.
- *An Admission Protocol for Causal Use* — p. 219.
- *Summary* — pp. 219–220; *Suggested Reading* — p. 220.

## Definiciones

**(sin número, p. 213) — Finite Causal Presentation.** Para un documento $D$ y una configuración $\theta$ (prompts, modelo, decodificación y revisión de software), el compilador devuelve $T_\theta(D)=\{(s_i,r_i,o_i,t_i)\}_{i=1}^N$. $s_i,o_i$ son entidades extraídas, $r_i$ es la frase relacional y $t_i$ registra el tema o la pregunta que motivó la afirmación. En producción se debe conservar, además, el fragmento fuente, el tipo de obtención (cita, recuperación o generación) y la procedencia completa.

**(sin número, pp. 213–214) — Bounded directed ego neighborhood.** Sea $Q(T)$ el grafo dirigido que se obtiene de las triples. El vecindario con foco $v$, radio $\rho$ y tope de nodos $m$ es $L_{v,\rho,m}=\operatorname{cap}_m(\operatorname{Ego}^{\to}_\rho(Q(T),v))$. Formalmente es un subgrafo del grafo de afirmaciones lingüísticas.

**(sin número, p. 215) — Neighborhood score y weighted overlap.** Para $L=(V_L,E_L)$,
$$
S(L;T)=\sum_{(u,v)\in E_L}\log(1+n_T(u,v))-\lambda_{\mathrm{edge}}|E_L|.
$$
$n_T(u,v)$ cuenta apariciones del par ordenado sin distinguir etiquetas de relación. Se usa $\lambda_{\mathrm{edge}}=0.25$; una arista de frecuencia uno aporta $\log 2-0.25\approx0.443$. Se ponderan los $K$ vecindarios seleccionados con $w_j=\frac{\exp S(L_j)}{\sum_{k=1}^K\exp S(L_k)}$ y se asigna a cada arista la suma de pesos de los vecindarios que la contienen.

## Construcciones y ejemplos clave

- **Finite sketch y flujo (p. 214, fig. 33).** `Document` → temas y preguntas → triples de forma causal → grafo dirigido. El grafo se ramifica hacia vecindarios locales y reporte por niveles, y hacia la proyección refinada por GT. El sketch usa `Document`, `Topic`, `Question`, `Statement`, `Entity` y `Claim`; sus flechas registran descubrimiento, generación, extracción y extremos de las afirmaciones. Las ecuaciones de caminos pueden imponer trazabilidad hasta la afirmación textual y el documento de origen. Para auditar se propone añadir `SourceSpan`, `GeneratorRun`, `EvidenceItem` e `Intervention`.
- **Geometric Transformer (pp. 214–215).** Un codificador asigna $h_v^{(0)}$ a cada entidad $v$. Con tipo relacional $r(u,v)$ para la arista $u\to v$, una capa se esquematiza como
  $$
  m_{u\to v}^{(\ell)}=M_\ell\bigl[h_u^{(\ell)},h_v^{(\ell)},e_{r(u,v)}\bigr],\qquad h_v^{(\ell+1)}=h_v^{(\ell)}+\sum_{u\to v}m_{u\to v}^{(\ell)}.
  $$
  Se aplican dos capas y una normalización final antes de UMAP en dos o tres dimensiones. Se retienen como 2-símplices caminos de longitud dos coherentes con el dominio.
- **Capa posterior (pp. 213–214, 218).** Normaliza menciones, invierte las reescrituras declaradas como equivalencias débiles y examina fallas de *gluing* entre documentos y regímenes. Conserva las distinciones de polaridad, alcance temporal y régimen, y registra las decisiones en artefactos auditables.
- **Chocolate amargo (p. 216, fig. 34).** Dos vecindarios de 17 y 9 aristas obtienen 7.533 y 3.988, respectivamente. El tamaño explica gran parte de la diferencia; el resultado no decide entre mecanismos médicos.

## Afirmaciones programáticas y evidencia empírica

**Programa (pp. 214, 218–219).** La adjunción hipotética entre presentaciones de discurso y modelos causales exige especificar categorías, funtores y una biyección natural de hom-sets. Se propone ensayar completaciones tipadas contra evidencia reservada. Para admitir una afirmación causal, el protocolo exige congelar procedencia, separar tipos de evidencia, evaluar extracción y ranking con evidencia independiente, ablacionar módulos y explicitar modelo, supuestos de identificación, intervención, estimando y validación.

**Evidencia reportada.** En unas 35.000 variables del corpus económico, GT previo a UMAP mejora cualitativamente la organización de la proyección (pp. 215, 218). En Antártida, chocolate amargo, valle del Indo y extinción de dinosaurios, la correlación de Pearson entre score y número de aristas es 1.000, .999, 1.000 y .999; los 80/3.000/2.985/3.000 ajustes puntuados dan 60/280/224/282 grafos únicos (p. 217, tabla 16). En el test agrupado AltLex/UniCausal (404 pasajes, 115 causales, 127 pares anotados), DEMOCRITUS restringido obtiene F1 de clasificación 57,1%, de spans 39,1%, de pares exactos 0,0% y relajados 35,8%; el baseline público obtiene 59,2%, 43,6%, 20,5% y 37,3%, respectivamente. DEMOCRITUS tiene mayor recall (80,9% frente a 68,7%) y menor precisión (44,1% frente a 52,0%) en clasificación (pp. 217–218, tabla 17).

## Cautelas del propio autor

- La compilación no establece verdad, dirección ni semántica de intervención. La repetición generada no es corroboración; densidad y solapamiento ponderado no son plausibilidad, posterior ni consenso. Un nivel alto escaso no prueba abstención calibrada (pp. 213, 215–216).
- La rama GT no carga pesos aprendidos ni optimiza Diagrammatic Backpropagation. El ranking no mide su contribución. El barrido por vecindarios no implementa *horn filling*, completación simplicial ni reparación de haces (pp. 215, 218–219).
- El benchmark externo evalúa solo la extracción; la capa posterior se apoya en trazas y ejemplos, no en un benchmark externo anotado por expertos. Los manifiestos de algunas corridas son incompletos y el recorte top-$K$ no mide compresión (pp. 217–218).

## Referencias a trabajos previos

- Mahadevan (2025d), DEMOCRITUS y ablación GT, pp. 213, 215, 220; (2026d), extensión homotópica y comparación, pp. 213, 217, 220; (2026h), PROMETHEUS, y (2026g), ODYSSEY, p. 220.
- Hidey y McKeown (2016), AltLex, y Tan et al. (2023), UniCausal, p. 217 (UniCausal también en p. 220). Pearl (2009), Zanga y Stella (2023), Bradley et al. (2021), p. 220.
