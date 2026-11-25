---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Category Theory for AGI"
parte: "I — A Categorical Language"
paginas: "23–30"
estado: "extracción asistida; sin revisión del tesista"
---

# Category Theory for AGI

> Fuente: Mahadevan, *Categories for AGI*, pp. 23–30. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Introduce categorías y propiedades universales hasta la definición de *elementary topos*. Usa el Transformer para distinguir una función implementada de la categoría ambiente donde esa función puede estudiarse. La conciencia aparece como hipótesis de modelado, no como aplicación verificada.

## Estructura

- Apertura y *A Frontier Question: Consciousness* (pp. 23–24).
- *Transformers* (pp. 24–25); *From Transformers to Function Categories* (pp. 25–29).
- *Summary* (pp. 29–30); *Suggested Reading* (p. 30).

## Definiciones

**Def. 1 (p. 25) — category.** Una categoría $\mathcal C$ tiene objetos, una colección $\mathcal C(c,d)$ de morfismos para cada par ordenado de objetos, una identidad $1_c\in\mathcal C(c,c)$ para cada objeto y composiciones $\mathcal C(c,d)\times\mathcal C(d,e)\to\mathcal C(c,e)$. La composición es asociativa y las identidades son unidades por ambos lados.

**(sin número, p. 25) — initial object, terminal object, isomorphism.** Desde un objeto inicial sale una única flecha a cada objeto; hacia un terminal $\mathbf 1$ llega una única flecha desde cada objeto. Se escribe $c\simeq d$ si existen $f:c\to d$, $g:d\to c$ con $g\circ f=1_c$ y $f\circ g=1_d$. El libro usa $\mathcal C(a,b)$ o $\operatorname{Hom}_{\mathcal C}(a,b)$; los hom son conjuntos si la categoría es localmente pequeña. En una *enriched category*, los hom pueden ser objetos de una categoría monoidal especificada.

**(sin número, pp. 26–27) — arrow category de conjuntos.** Los objetos de $\mathbf{Set}^{[1]}$ son funciones. Un morfismo de $f:A\to B$ a $f':A'\to B'$ consta de $h:A\to A'$ y $g:B\to B'$ con $g\circ f=f'\circ h$.

**(sin número, p. 27) — monic arrow.** Para $f:a\to b$, si $g,h:c\rightrightarrows a$ son paralelas y $f\circ g=f\circ h$, entonces $g=h$.

**Def. 2 (p. 27) — subobject classifier.** Un objeto $\Omega$ de $\mathcal C$ y una flecha $\mathbf{true}:\mathbf 1\to\Omega$ tales que para cada monomorfismo $m:S\hookrightarrow X$ hay una única $\phi:X\to\Omega$ que vuelve *pullback* el cuadrado con fila superior $S\to\mathbf 1$, fila inferior $X\xrightarrow{\phi}\Omega$ y verticales $m$, $\mathbf{true}$.

**Def. 3 (p. 28) — binary products.** Para cada par $c,d$ hay $e\simeq c\times d$ y proyecciones $p_1:e\to c$, $p_2:e\to d$ tales que, dados $a$ y $f:a\to c$, $g:a\to d$, hay un único $u:a\to e$ con $p_1\circ u=f$ y $p_2\circ u=g$.

**Def. 4 (p. 28) — exponential objects.** En una categoría $\mathcal C$ con productos binarios, para cada $c,d$ existe un objeto $c^d$ que define la biyección $\mathcal C(e\times d,c)\simeq\mathcal C(e,c^d)$.

**Def. 5 (p. 28) — Cartesian closed.** La categoría tiene productos binarios, objeto terminal $\mathbf 1$ y objetos exponenciales.

**Def. 6 (p. 29) — elementary topos.** Categoría con límites finitos, exponenciales y un clasificador de subobjetos; equivalentemente, una categoría cartesiana cerrada, finitamente completa y con clasificador de subobjetos. El autor aclara que el cierre cartesiano por sí solo no aporta ecualizadores.

## Resultados

**Teorema (sin número, pp. 26, 28–29) — arrow category de un topos.** Si $\mathcal E$ es un *elementary topos*, su categoría de flechas $\mathcal E^{[1]}$ también lo es; en particular, $\mathbf{Set}^{[1]}$.

**Prueba en el libro:** ausente.

**Resultado (sin número, pp. 26–27) — Yoneda y presheaf topos.** Para $\mathcal C$ pequeña, $y:\mathcal C\to\mathbf{Set}^{\mathcal C^{op}}$, $c\mapsto\mathcal C(-,c)$, es plenamente fiel y el codominio es un *presheaf topos*.

**Prueba en el libro:** ausente en este capítulo; el texto remite al capítulo de Yoneda para la inmersión y cita a Mac Lane y Moerdijk (1992) para el ambiente de presheaves.

## Construcciones y ejemplos clave

- **Encoder Transformer (pp. 24–26).** Tokens más posiciones → *Multi-Head Attention* → *Add & Norm* → *Feed Forward* → *Add & Norm* → siguiente capa; hay un camino residual alrededor de cada subcapa. El texto contrapone *PostLN* y *PreLN* por el orden de normalización. El Transformer entrenado se trata como realización o aproximación de una función $f_\theta:\mathbb R^{n\times d}\to\mathbb R^{n\times d}$.
- **Set como topos (pp. 27–29).** $\phi$ es la función característica y $\mathbf{true}$ selecciona $1$ en $\Omega=\{0,1\}$. $Y^X$ es el conjunto de funciones $X\to Y$; $\mathrm{ev}:Y^X\times X\to Y$, $\mathrm{ev}(f,x)=f(x)$. A cada $F:E\times X\to Y$ corresponde una única forma *curried* $\widetilde F:E\to Y^X$. En el caso general el texto señala la lógica interna intuicionista y la estructura de Heyting de los valores de verdad.
- **Diccionario (p. 29).** Conjunto/objeto, subconjunto/subobjeto, $P(A)=2^A$ frente a $P(A)=\Omega^A$, biyección/isomorfismo, inyección/*monic arrow*, sobreyección/*epic arrow*, singleton/terminal, vacío/inicial y elemento de $X$/flecha $\mathbf 1\to X$. Funtores, transformaciones naturales, límites, colímites y adjunciones aparecen del lado categórico sin contraparte en la tabla.

## Afirmaciones programáticas y evidencia empírica

- **Programa (pp. 23–28).** La Fig. 1 combina una propuesta de *Consciousness as a Functor* con memorias, procesos deliberativos y un *Topos of Coalgebras* (memoria, habla, modelo del mundo, lenguaje y percepción). Como programa distinto, propone diseñar Transformers mediante *patch sites*, haces y lenguajes internos. El contraste de comportamiento de *PostLN* y *PreLN* remite a trabajo previo; no se reportan métricas propias.

## Cautelas del propio autor

- AGI es un horizonte de diseño, no una definición ni un umbral acordado; el *imitation game* y las capacidades de GPT no certifican AGI (pp. 23–24).
- La aproximación universal concierne a ciertas funciones *sequence-to-sequence* y no demuestra que las redes formen un topos. Los mapas realizables son una clase seleccionada de objetos de $\mathbf{Set}^{[1]}$; su cierre no está garantizado. Yoneda tampoco convierte a $\mathcal C$ en un topos (pp. 26–29).

## Referencias a trabajos previos

Turing (1950) y Mahadevan (2025a), conciencia (pp. 23–24); Vaswani et al. (2017, p. 24); Bengio (2009), Xiao y Zhu (2023), Kim et al. (2025, p. 25); Mahadevan (2025f), *Topos theory for generative AI and LLMs* (pp. 26, 28); Yun et al. (2020, p. 27); Mac Lane y Moerdijk (1992, pp. 27, 29); Mac Lane (1971), Riehl (2017), Spivak (2014), Fong y Spivak (2018, p. 30).

## Observaciones de extracción

- **POSIBLE ERROR (p. 28, Def. 4).** La biyección se imprime sin declarar su naturalidad en $e$ ni explicitar el cuantificador para $e$. La fórmula se conserva tal como está.
- **POSIBLE ERROR (p. 28).** Al explicar el cuadrado del clasificador en términos de elementos, el texto dice «for each element $x\in X$», pero los dos compuestos que compara tienen dominio $S$.
- **POSIBLE ERROR (pp. 26–27).** La prosa también llama «arrows» a las funciones realizadas o aproximadas por modelos; como elementos de $\mathbf{Set}^{[1]}$ son objetos, no sus morfismos. La p. 29 vuelve a distinguir funciones y cuadrados.
