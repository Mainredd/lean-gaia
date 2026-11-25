---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Functors for AGI"
parte: "I — A Categorical Language"
paginas: "31–42"
estado: "extracción asistida; sin revisión del tesista"
---

# Functors for AGI

> Fuente: Mahadevan, *Categories for AGI*, pp. 31–42. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Define funtores, varianza, categorías de funtores y transformaciones naturales. Introduce las coálgebras como lenguaje de observaciones y sucesores de un estado. Presenta *reinforcement learning* y *clustering* como motivaciones para exigir compatibilidad con morfismos y anticipa las extensiones de Kan.

## Estructura

- Introducción: funtores, *reinforcement learning*, *presheaves* y transformaciones naturales (pp. 31–34); aprendizaje PAC y *Functor extension* (p. 34).
- *Generative AI with Universal Coalgebras* y *Reasoning about Circularity in AI and ML* (pp. 35–36).
- *Three Representations for Reasoning about Circularity* (pp. 36–37); *AI and ML Systems as Universal Coalgebras* (p. 37).
- *Search Spaces as Coalgebras* (pp. 37–40); *Clustering as a Functor* (pp. 40–41).
- *Summary* (pp. 41–42); *Suggested Reading* (p. 42).

## Definiciones

**Def. 7 (p. 31) — functor.** $F:\mathcal C\to\mathcal D$ asigna a cada $c$ un objeto $Fc$ y a cada $f:c\to d$ un morfismo $Ff:Fc\to Fd$. Cumple $F(1_c)=1_{Fc}$ y $F(g\circ f)=Fg\circ Ff$ siempre que $g\circ f$ esté definida.

**Def. 8 (p. 32) — covariant functor.** $F:\mathcal C\to\mathcal D$ asigna a cada $X$ de $\mathcal C$ un objeto $FX=F(X)$ de $\mathcal D$ y a cada $f:X\to Y$ una flecha $F(f):FX\to FY$ de $\mathcal D$. Preserva $F(1_X)=1_{FX}$ y $F(g\circ f)=Fg\circ Ff$ para $f:X\to Y$, $g:Y\to Z$.

**Def. 9 (p. 32) — contravariant functor.** De $\mathcal C$ a $\mathcal D$ es un funtor covariante $F:\mathcal C^{op}\to\mathcal D$; para $f:X\to Y$ en $\mathcal C$ induce $Ff:FY\to FX$, con identidades y composición invertida. La categoría opuesta $\mathcal C^{op}$ tiene los mismos objetos y flechas en sentido inverso.

**(sin número, pp. 32–33) — functor category.** Bajo las condiciones usuales de tamaño (por ejemplo, $\mathcal C$ pequeña y $\mathcal D$ localmente pequeña), $[\mathcal C,\mathcal D]$ tiene funtores como objetos y transformaciones naturales como morfismos.

**Def. 10 (p. 33) — natural transformation.** Para $F,G:\mathcal C\to\mathcal D$, una $\alpha:F\Rightarrow G$ tiene componentes $\alpha_c:Fc\to Gc$ para todo $c$. Para cada $f:c\to c'$ vale $Gf\circ\alpha_c=\alpha_{c'}\circ Ff$: el cuadrado tiene horizontales $\alpha_c,\alpha_{c'}$ y verticales $Ff,Gf$.

**(sin número, pp. 35–37) — $F$-coalgebra y $F$-algebra.** Para un endofuntor $F:\mathcal C\to\mathcal C$, una $F$-coálgebra tiene mapa estructural $c:X\to FX$. La elección de $F$ declara qué se observa y qué estructura de sucesores se expone en un paso. Una $F$-álgebra invierte el sentido: $FX\to X$.

**(sin número, pp. 37, 39–40) — category of coalgebras, final coalgebra y simplicidad.** Fijado $F$, los objetos son $F$-coálgebras y las flechas sus homomorfismos. La coálgebra final es el objeto final de esa categoría, si existe. Una coálgebra suele llamarse *observable* o *simple* si existe la final y su único mapa semántico hacia ella es mónico. El texto presenta *bisimulation* como comparación de observaciones y sucesores; bajo hipótesis adecuadas caracteriza la igualdad en la semántica final.

## Resultados

**Teorema (sin número, p. 41; axiomas en p. 40) — imposibilidad de Kleinberg.** Ninguna función de *clustering* de una sola escala sobre espacios métricos finitos satisface simultáneamente *scale invariance* (reescalar $d$ por $c\cdot d$ sin cambiar la partición), *completeness* (toda partición de $X$ aparece para alguna $d$) y *monotonicity* (reducir distancias internas y aumentar las externas conserva la partición).

**Prueba en el libro:** remite a Kleinberg (2002); no la reproduce. El *clustering* persistente o jerárquico cambia el tipo de salida y, por lo tanto, las premisas del problema.

## Construcciones y ejemplos clave

- **Ejemplo 1 (p. 31) — direct image powerset.** $\mathbb P:\mathbf{Set}\to\mathbf{Set}$ envía $X$ a $\mathbb P X$ y $f:X\to Y$ a $\mathbb P f:\mathbb P X\to\mathbb P Y$ dada por $(\mathbb P f)(U)=f[U]$. $\mathbb P(\{0,1\})=\{\varnothing,\{0\},\{1\},\{0,1\}\}$. Las leyes se siguen de las de imagen directa.
- **Ejemplo 2 (p. 33) — presheaf category.** $[\mathcal C^{op},\mathbf{Set}]$, también $\mathbf{Set}^{\mathcal C^{op}}$, tiene por objetos los funtores $\mathcal C^{op}\to\mathbf{Set}$ y por flechas las transformaciones naturales.
- **Ejemplo 3 (p. 33) — Yoneda embedding.** $\text{よ}:\mathcal C\to\mathbf{Set}^{\mathcal C^{op}}$ envía $c$ a $\text{よ}(c)=\mathcal C(-,c)$; para $u:c\to c'$ la componente en $x$ lleva $h:x\to c$ a $u\circ h:x\to c'$.
- **Ejemplo 4 (p. 33) — dos varianzas de Yoneda.** $\text{よ}$ es covariante en $c$ por poscomposición. $\mathcal C(-,c)$ es contravariante en el argumento abierto: $f:x\to x'$ induce $\mathcal C(x',c)\to\mathcal C(x,c)$ por precomposición.
- **Circularidad (pp. 35–37, Fig. 5).** Conocimiento común, lenguaje y flujos potencialmente infinitos ilustran la recursión. Una coálgebra puede exponer un flujo por su *head* y *tail*; la circularidad conjuntista de Aczel se ilustra mediante $x=\{x\}$ y la decoración de un grafo dirigido apuntado con bucle.
- **Tic Tac Toe (pp. 37–39, Fig. 6).** Sea $S$ el conjunto de estados legales y $F=\mathbb P$. $\tau:S\to\mathbb P(S)$ asigna los sucesores legales de un paso. Con observación heurística, $\tau_o:S\to\mathbb N\times\mathbb P(S)$, $\tau_o(s)=(o(s),\tau(s))$. Para observar además un costo de estado y un sucesor estocástico se usa $F(X)=\mathbb N\times\mathbb R\times\mathcal D(X)$ y $\tau_s:S\to\mathbb N\times\mathbb R\times\mathcal D(S)$; $\mathcal D$ es un funtor declarado de distribuciones, por ejemplo de soporte finito.
- **UMAP (p. 41).** Ejemplo de diseño que preserva estructura: la reducción no lineal de dimensión usa *fuzzy simplicial sets* y mapas entre representaciones métricas y combinatorias.

## Afirmaciones programáticas y evidencia empírica

- **RL como funtor (pp. 31–32).** Asignar $V_M^\pi$ a cada MDP $M$ da solo la parte sobre objetos. Para obtener un funtor hacen falta categorías y homomorfismos declarados, mapas compatibles de valores y las leyes de identidad y composición.
- **Kan y aprendizaje (p. 34).** Para $F:\mathcal C\to\mathcal D$ y $K:\mathcal C\to\mathcal E$, las extensiones derecha e izquierda de Kan son soluciones universales duales cuando existen los límites o colímites requeridos. El libro contrasta ese problema estructural con el aprendizaje PAC, que muestrea de una distribución fija desconocida y controla el error de generalización con alta probabilidad.
- **Clustering functorial (pp. 40–41).** Se sugieren mapas no expansivos entre espacios métricos finitos y mapas compatibles con refinamiento entre particiones; los mapas admisibles deben transportarse de modo compatible, no solo las entradas y salidas. No hay benchmark propio.

## Cautelas del propio autor

- Una arquitectura Transformer ordinaria no es por ello una inmersión de Yoneda: harían falta una categoría de tokens, enriquecimiento y verificación de leyes (p. 33). Las extensiones de Kan no fijan los supuestos de un problema estadístico ni vuelven canónico su aprendizaje (p. 34).
- Coálgebra y anti-fundación no se identifican; la existencia de una coálgebra final depende de $F$ y del ambiente, y Cantor impide $X\cong\mathbb P X$ en $\mathbf{Set}$ (pp. 35–37).
- Un costo de transición exige otro funtor o etiquetas en las aristas; no lo expresa un costo de estado. Un punto fijo de Bellman no es automáticamente una coálgebra final. Subcoálgebras, cocientes, bisimulaciones y semántica de punto fijo mayor requieren hipótesis; monicidad no agota la minimalidad (pp. 39–40).

## Referencias a trabajos previos

Riehl (2017, pp. 31, 33, 42), Mac Lane (1971, pp. 33, 42), Bradley et al. (2021, p. 33), Valiant (1984), James et al. (2013) y Kan (1958, p. 34); Aczel (1988, pp. 35–37); Rutten (2000) y Jacobs (2016, pp. 35, 39–42); Kleinberg (2002) y Carlsson y Mémoli (2013, pp. 40–41); documentación de UMAP (p. 41); Fong et al. (2019), *backpropagation* organizada functorialmente (p. 42).

## Observaciones de extracción

- El texto no da el cuadrado que define los homomorfismos de coálgebras ni precisa las hipótesis de la caracterización por bisimulación (pp. 37–40).
- La observación se escribe $f:S\to\mathbb N$ en p. 38 y $o(s)$ en p. 39. **POSIBLE ERROR (p. 38):** la variante que resta el puntaje contrario puede ser negativa; no se especifica el cambio de codominio.
- **POSIBLE ERROR (pp. 40–41).** Para que el reescalado siga siendo una métrica en general, el escalar debe ser positivo. El texto dice solo «real» y no explicita una restricción de cardinalidad del conjunto para el enunciado de imposibilidad.
