---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Topos Causal Models"
parte: "IV — Categorical Models of Causality"
paginas: "257–268"
estado: "extracción asistida; sin revisión del tesista"
---

# Topos Causal Models

> Fuente: Mahadevan, *Categories for AGI*, pp. 257–268. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

El capítulo usa un *presheaf* o *sheaf topos* como ambiente para presentaciones causales, con pegado local-global, subobjetos y lógica interna.
Distingue la categoría de funciones y cuadrados conmutativos de una categoría de *structural causal models* (SCMs) con mecanismos y restricciones adicionales.
El resultado universal es la extensión por Yoneda a un blanco cocompleto. El capítulo termina con el lenguaje interno y anticipa el $j$-*do-calculus*.

## Estructura

- From Structured Completion to Topos Causal Models (pp. 257–258).
- Introduction (pp. 259–260).
- Principles of Universal Causality (pp. 260–261).
- Topos Causal Models (pp. 261–262).
- Causal Models and the Arrow Topos (pp. 262–263).
- Causal Models Over a Topos of Sheaves (p. 263), con Grothendieck Topology on Sites (pp. 263–264) y Universal Property of TCM over Functor Categories (pp. 264–266).
- Causal Mitchell-Bénabou Language and its Kripke-Joyal Semantics (pp. 266–267).
- Summary (pp. 267–268); Suggested Reading (p. 268).

## Definiciones

**(sin número, p. 259) — Universal causality (UC).** Una propiedad causal es universal si se expresa mediante un objeto inicial o final en una categoría de diagramas causales, o mediante un funtor representable causal vía Yoneda.

**Def. 47 (p. 260) — Universal property.** Para $c\in\mathcal C$, la propiedad universal se expresa por un funtor representable $F$ y un elemento universal $x\in Fc$ que determina un isomorfismo natural $\mathcal C(-,c)\simeq F$. El representable $\mathcal C(-,c)$ es el *presheaf* de flechas hacia $c$ y representa universalmente a $c$ por Yoneda.

**Def. 48 (p. 261) — Topos causal models.** Un objeto de $\mathcal C_{\mathcal{TCM}}$ es una terna $\langle U,V,F\rangle$, con $U$ el conjunto de variables exógenas, $V=\{V_1,\ldots,V_n\}$ el de endógenas y $F$ una función de $U$ a $V$. Una flecha $\mathcal C_{\mathcal{TCM}}(c,d)$ es un cuadrado con lados verticales $f:U\to V$ y $f':U'\to V'$ (las funciones globales inducidas por $c$ y $d$) y horizontales $h:U\to U'$, $g:V\to V'$, con $g\circ f=f'\circ h$. Un *submodel* $c'=\langle U',V',F'\rangle$ de $c$ es cualquier subobjeto de $c$; el efecto de una intervención lo da algún submodelo. Para $Y\in V$ y $X\subseteq V$, el *potential outcome* de $Y$ ante una intervención sobre $X$ modelada por $c'\hookrightarrow c$ es la solución de $Y$ en $c'$.

**Def. 49 (p. 262) — Structural causal models.** Los objetos de $\mathcal C_{SCM}$ son ternas $\langle U,V,F\rangle$, con $U$ exógenas, $V=\{V_1,\ldots,V_n\}$ endógenas y $F=\{f_1,\ldots,f_n\}$, donde $f_i:U\cup(V\setminus V_i)\to V_i$. Su composición induce una única función, también llamada $F$, de $U$ a $V$. Para $X\subseteq V$ y una realización $x$, el efecto de $do(X=x)$ en $M$ lo da $M_x=\langle U,V,F_x\rangle$, con $F_x=\{f_i:V_i\notin X\}\cup\{X=x\}$. El *potential outcome* $Y_x(u)$ es la solución de $Y$ para las ecuaciones $F_x$. El texto describe $\mathcal C_{SCM}(c,d)$ como transiciones entre modelos; menciona la intervención cuando $d$ es un submodelo de $c$.

**(sin número, p. 262) — Walking-arrow category.** $[1]$ tiene dos objetos y una sola flecha no identidad. Un funtor $[1]\to\mathbf{Set}$ es una función y una transformación natural es un cuadrado conmutativo.

**Def. 50 (p. 263) — Sieve.** Sobre $x$ en una categoría pequeña $\mathcal C$, es un subobjeto de $\text{よ}(x)=\mathcal C(-,x)$. Para un *sieve* $S$ sobre $x$ y $h:y\to x$, el libro imprime

$$
h^*(S)=\{g\mid \operatorname{cod}(g)=D,\ hg\in S\}.
$$

**Def. 51 (p. 263) — Grothendieck topology.** $J$ asigna a cada $x$ una colección $J(x)$ de *sieves* sobre $x$, con los siguientes axiomas tal como están enunciados:

1. $t_x=\{f\mid\operatorname{cod}(f)=x\}\in J(x)$.
2. Si $S\in J(x)$, entonces $h^*(S)\in J(y)$ para toda $h:y\to x$.
3. Si $S\in J(x)$ y $R$ es un *sieve* sobre $x$ tal que $h^*(R)\in J(y)$ para toda $h:y\to x$, entonces $R\in J(\mathcal C)$.

**Def. 52 (p. 263) — Site.** Par $(\mathcal C,J)$ de una categoría pequeña y una *Grothendieck topology* sobre ella.

**Def. 53 (pp. 263–264) — Subobject classifier.** En $\mathbf{Sets}^{\mathcal C^{op}}$, $\Omega(x)=\{S\mid S\text{ es subobjeto de }\mathcal C(-,x)\}$. La flecha $\mathbf{true}:1\to\Omega$ se escribe $\mathbf{true}(x)=x$ para todo representable $x$.

**(sin número, p. 264) — Category of elements.** Para un *presheaf* $P$, $\int_{\mathcal C}P$ tiene objetos $(c,p)$, con $c$ objeto de $\mathcal C$ y $p$ elemento de $P(C)$, y flechas $(c',p')\to(c,p)$ dadas por $f:c'\to c$ con $pc=p'$ en la notación impresa. $\pi_P$ es la proyección a $\mathcal C$.

**Def. 54 (p. 265) — Causal functor.** $F:\mathcal C\to\mathbf{Prob}$ va de una categoría monoidal simétrica con estructura comonoidal *copy-delete* a la categoría de espacios de probabilidad. Sus objetos son $(\Omega,\mathcal F,\mathbb P)$. Una flecha $f\in\mathbf{Prob}(c,d)$, con $c=(\Omega_c,\mathcal F_c,\mathbb P_c)$ y $d=(\Omega_d,\mathcal F_d,\mathbb P_d)$, preserva medida: $\mathbb P_c(f^{-1}(A))=\mathbb P_d(A)$ para todo $A\in\mathcal F_d$.

**Def. 55 (pp. 265–266) — Heyting algebra.** Poset con productos y coproductos finitos, cartesiano cerrado. El retículo tiene mínimo $0$, máximo $1$ y exponencial $y^x$, escrito $x\Rightarrow y$, con $z\le(x\Rightarrow y)$ si y solo si $z\wedge x\le y$.

**(sin número, pp. 266–267) — Causal Mitchell-Bénabou language (CMBL).** Teoría local de conjuntos tipada cuya sintaxis y semántica usan las flechas del topos $\mathcal C_{\mathcal{TCM}}$. Los tipos son objetos $M$, y la variable $x_M$ se interpreta por $\mathbf 1:M\to M$. Términos $\sigma:A\to C$ y $\tau:B\to D$ dan $\langle\sigma p,\tau q\rangle:X\to C\times D$ con $p:X\to A$, $q:X\to B$; una intervención $f:X\to Y$ se compone con un término $\sigma:U\to X$ para dar $f\circ\sigma:U\to Y$. Las fórmulas son términos de tipo $\Omega$, con conectivos $\wedge,\vee,\Rightarrow,\neg$ y cuantificadores $\forall,\exists$. En $\forall x\,\psi(x,y)$ solo queda libre $y$, por lo que se interpreta como $Y\to\Omega$. Validez universal de $\psi(x,y):X\times Y\to\Omega$ significa que factoriza por $\mathbf{true}:1\to\Omega$; sin variables libres, $\psi:1\to\Omega$ debe coincidir con $\mathbf{true}$.

**(sin número, p. 267) — Generalized element y Kripke-Joyal semantics.** Un elemento es $x:1\to M$; uno generalizado $\alpha:N\to M$ tiene etapa $N$. El *forcing* $N\Vdash\phi(\alpha)$ equivale a $\operatorname{Im}\alpha\le\{x\mid\phi(x)\}$, o a que $\alpha$ factorice por ese subobjeto. En el cuadrado, $\{x\mid\phi(x)\}\to1$ está arriba, $\phi(x):M\to\Omega$ abajo, inclusión a la izquierda y $\mathbf{true}$ a la derecha. Una flecha punteada desde $N$ al subobjeto da la factorización.

## Resultados

**Lema 2 (p. 260) — Yoneda lemma.** Para $F:\mathcal C\to\mathbf{Set}$, con $\mathcal C$ localmente pequeña, y $c\in\mathcal C$, se enuncia la biyección $\operatorname{Hom}(\mathcal C(-,c),F)\simeq Fc$, natural en $c$ y $F$, que envía $\alpha:\mathcal C(-,c)\Rightarrow F$ a $\alpha_c(1_c)\in Fc$.

**Prueba en el libro:** ausente.

**Teorema 6 (p. 261) — Universality of Diagrams in UC.** Todo $F$ de $\mathbf{Set}^{\mathcal C^{op}}$ es canónicamente el colímite de un diagrama de representables.

**Prueba en el libro:** ausente.

**Teorema 7 (p. 261) — Causal Reproducing Property.** Para $c,d$ de la categoría causal $\mathcal C$, $\operatorname{Hom}_{\mathcal C}(c,d)\simeq\operatorname{Nat}(\operatorname{Hom}_{\mathcal C}(-,c),\operatorname{Hom}_{\mathcal C}(-,d))$.

**Prueba en el libro:** ausente; el texto introductorio remite en general a resultados categóricos básicos.

**Teorema 8 (p. 262) — Arrow-topos theorem.** La categoría de flechas en conjuntos y cuadrados conmutativos es $\mathbf{Set}^{[1]}$, un *Grothendieck topos*.

**Prueba en el libro:** completa. Identifica $\mathbf{Set}^{[1]}$ como el topos de *presheaves* sobre la categoría pequeña $[1]^{op}$; límites y colímites se calculan punto a punto.

**Teorema 9 (p. 264) — Adjunción para un causal functor.** Sea $A:\mathcal C\to\mathcal E$ un funtor causal con $\mathcal C$ pequeña y $\mathcal E$ cocompleta. El funtor $R:\mathcal E\to\mathbf{Sets}^{\mathcal C^{op}}$, con $R(E):c\mapsto\operatorname{Hom}_{\mathcal E}(A(c),E)$, tiene adjunto izquierdo $L:\mathbf{Sets}^{\mathcal C^{op}}\to\mathcal E$ dado por

$$
L(P)=\operatorname{Colim}\left(\int_{\mathcal C}P\xrightarrow{\pi_P}\mathcal C\xrightarrow{A}\mathcal E\right).
$$

**Prueba en el libro:** esbozo. Lee $\tau:P\to R(E)$ como la familia $\{\tau_c(p):A(c)\to E\}_{(c,p)}$ y obtiene la biyección natural $\operatorname{Nat}(P,R(E))\simeq\operatorname{Hom}_{\mathcal E}(LP,E)$ por el colímite.

**Teorema 10 (p. 265) — Left Kan extension y free cocompletion.** Para todo $A:\mathcal C\to\mathcal E$ con $\mathcal C$ pequeña y $\mathcal E$ cocompleta, $L=\operatorname{Lan}_{\text{よ}}A$ existe, preserva colímites pequeños y viene con $A\cong L\circ\text{よ}$. Es única hasta único isomorfismo natural entre extensiones que preservan colímites con esa propiedad.

**Prueba en el libro:** esbozo. Invoca la fórmula del Teorema 9, Yoneda en los representables y la generación canónica de los *presheaves* por colímites de representables.

**Teorema 11 (p. 265) — Colímites no vacíos en $\mathbf{Prob}$.** Para los espacios y mapas de la Def. 54 existen los colímites no vacíos requeridos bajo la construcción citada.

**Prueba en el libro:** remite a van Belle (2024) para coproductos y coigualadores. Señala que no hay espacio de probabilidad inicial.

**Teorema 12 (p. 265) — Propiedad universal de TCM.** Todo funtor causal $F:\mathcal C\to\mathcal E$ de una categoría estructural pequeña a una semántica cocompleta se extiende por Yoneda a $\operatorname{Lan}_{\text{よ}}F$; la factorización es única hasta isomorfismo natural entre extensiones que preservan colímites.

**Prueba en el libro:** completa. Aplica el Teorema 10; «causal» añade la interpretación, no otra hipótesis matemática.

**Teorema 13 (p. 266) — Heyting algebra de intervenciones.** Para una categoría TCM $\widehat{\mathcal C}=\mathbf{Sets}^{\mathcal C^{op}}$ dada por el Yoneda embedding de una categoría causal pequeña, el poset $\operatorname{Sub}_{\widehat{\mathcal C}}(P)$ de subobjetos generados por intervenciones causales sobre un funtor presentado por el *presheaf* $P$ es una *Heyting algebra*.

**Prueba en el libro:** esbozo. Invoca el resultado para *presheaves* y el retículo completo $\operatorname{Sub}(P)$ de todos los subobjetos, construido punto a punto y sujeto a distributividad infinita.

## Construcciones y ejemplos clave

- **Figura 38 (pp. 259–260).** Tres vistas: DAG (flujo descendente), *string diagram* en una *Markov category* (ascendente) y función «blackbox» de exógenas a endógenas. Ejemplos de flechas: $h:\text{Traffic}\otimes\text{Agricultural Fires}\to\text{Pollution}$ y $\psi:I\to\text{Overpopulation}$, marginal exógena; $I$ es terminal.
- **Semántica de redes bayesianas (p. 264).** La estructura causal se separa de la semántica: ejemplo de categoría de funtores desde una *Markov category* hacia $\mathbf{FinStoch}$; el Teorema 9 cita el funtor de redes bayesianas $F_{\mathrm{CDU}}$.
- **Abiertos (p. 266).** $\mathcal O(X)$ de un espacio topológico es una *Heyting algebra*; $\neg x\vee x=\mathbf{true}$ no vale en general.

## Afirmaciones programáticas y evidencia empírica

- **Programa (pp. 257–258).** Frente a la predicción directa $C_t\to\Sigma^B$, *denoising* completa $(C_t,\tilde x)\to x$. DEMOCRITUS refina un grafo parcial con $F:(G_t,E)\to G_{t+1}$. La analogía con *horn completion* en un *Kan complex* y con *sheaf gluing* motiva el marco, no identifica formalmente los procedimientos.
- **Evidencia remitida a capítulos previos (pp. 257–258).** Se reporta una ventaja de completar estructuras parciales sobre generarlas desde cero, sin cifras nuevas aquí. *Temporal diffusion* repara trayectorias corporativas $F_C:\mathbf{Year}\to\mathbf{CausalState}$ para diagnósticos como el *survival radar*.

## Cautelas del propio autor

- El *arrow topos* no demuestra que categorías de SCMs con ecuaciones, aciclicidad, solución única u otros requisitos sean topoi. Hay que verificar cierre bajo límites finitos y exponenciales y la existencia de clasificador (pp. 257, 262).
- Un mono arbitrario no implementa un *hard intervention*: hace falta una condición de admisibilidad que codifique el reemplazo selectivo de mecanismos. El topos no reemplaza los supuestos estadísticos de identificación (pp. 259, 263, 267).
- En *presheaves* la verdad interna se expresa por *sieves*, no por un tercer valor ad hoc. CMBL usa lógica intuicionista; no presupone tercero excluido ni elección (pp. 263, 267).
- $\mathbf{Prob}$ no es cocompleta con la definición dada: el uso de la fórmula queda restringido a los diagramas no vacíos correspondientes, salvo que se especifique una cocompletación (p. 265). El $j$-*do-calculus* usa $j:\Omega\to\Omega$; las mejoras de precisión o de tiempo por *map–reduce* son empíricas (p. 267).

## Referencias a trabajos previos

- Mahadevan, *Universal causal inference in a topos* (2025g), p. 257; *Universal causality* (2023), pp. 259 y 268.
- Van Belle (2024), coproductos y coigualadores en $\mathbf{Prob}$, p. 265. Mac Lane y Moerdijk (1992), *sheaves*, topoi y lógica, p. 268; Fritz (2020), *Markov categories*, probabilidad e independencia condicional, p. 268.

## Observaciones de extracción

- **POSIBLE ERROR (p. 260, Lema 2):** se imprime $F:\mathcal C\to\mathbf{Set}$, pero $\mathcal C(-,c)$ tiene dominio $\mathcal C^{op}$; la transformación natural no tipa con esa varianza.
- **POSIBLE ERROR (pp. 261–262, Defs. 48–49):** no se distinguen conjuntos de variables y espacios de asignaciones. Se imprime $V\setminus V_i$ para un elemento $V_i$, y $F$ nombra tanto la familia local como la función global. La descripción de flechas de SCMs adyacente a la Def. 49 no fija una clase precisa y orienta la transición al submodelo en sentido inverso al mono de la Def. 48. No se prueba que el reemplazo de ecuaciones se represente por tal mono.
- **POSIBLE ERROR (p. 263, Defs. 50–51):** $D$ no está definido y para componer $hg$ hace falta codominio $y$. En el tercer axioma figura $J(\mathcal C)$ aunque $J$ se evalúa en objetos; además se cuantifica sobre toda $h:y\to x$, no solo sobre las flechas del *sieve* $S$.
- **Notación (pp. 263–264):** se imprime $\text{よ}(x):\mathcal C\to\mathbf{Sets}^{\mathcal C^{op}}$ al presentar el embedding; luego $\text{よ}(x)$ es el representable. La Def. 53 abrevia el *sieve* maximal por $x$ en $\mathbf{true}(x)=x$. En la categoría de elementos se imprimen $P(C)$ y $pc=p'$, sin expresar la acción de $P$ sobre $f$.
- **POSIBLE ERROR (pp. 264, 266):** el Teorema 9 y el ejemplo sobre tipos del CMBL usan $\mathbf{Prob}$ como ejemplo cocompleto, en tensión con el Teorema 11. El Teorema 13 enuncia el resultado para subobjetos generados por intervenciones, pero su argumento cubre todos los subobjetos; no prueba cierre para una subfamilia admisible. En p. 267 la exclusión general de toda *reductio* es demasiado amplia: la introducción de la negación por contradicción sí es intuicionista.
