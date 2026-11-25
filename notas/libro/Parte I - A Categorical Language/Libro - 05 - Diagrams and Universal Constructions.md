---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Diagrams and Universal Constructions"
parte: "I — A Categorical Language"
paginas: "49–57"
estado: "extracción asistida; sin revisión del tesista"
---

# Diagrams and Universal Constructions

> Fuente: Mahadevan, *Categories for AGI*, pp. 49–57. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Define diagramas como funtores y expresa límites y colímites mediante representabilidad de conos y coconos. Introduce categorías coma, funtores densos y categorías de elementos. Prueba que todo presheaf sobre una categoría pequeña es un colímite canónico de representables y anticipa aplicaciones al aprendizaje composicional y a GAIA.

## Estructura

- Apertura: diagramas, productos, coproductos, *pullbacks*, *pushouts*, conos y límites (pp. 49–53).
- *Universality of Diagrams* (pp. 53–54).
- *Universal Arrows and Elements* (pp. 54–55).
- *The Category of Elements*, *Summary* y *Suggested Reading* (p. 55).

## Definiciones

**Def. 15 (p. 50) — diagram.** $F:\mathcal J\to\mathcal C$ es un funtor desde una categoría índice $\mathcal J$, que no tiene por qué ser finita.

**(sin número, p. 50) — completeness y cocompleteness.** Toda forma pequeña tiene límite, respectivamente colímite; un diagrama particular puede tener límite sin que la categoría sea completa.

**(sin número, p. 52) — constant functor.** $c:J\to C$ manda todo objeto a $c$ y toda flecha a $1_c$. $\Delta:C\to C^J$ manda $c$ a ese funtor y cada $f:c\to c'$ a la transformación natural con componente $f$ en cada objeto.

**Def. 16 (p. 52) — cone y cocone.** Un cono sobre $F:J\to C$ con ápice $c$ es $\lambda:\Delta c\Rightarrow F$, con patas $\lambda_j:c\to Fj$. Un cocono bajo $F$ con nadir $c$ es $\lambda:F\Rightarrow\Delta c$, con patas $\lambda_j:Fj\to c$. Para $f:j\to k$, los triángulos dibujados expresan $Ff\circ\lambda_j=\lambda_k$ para el cono y $\lambda_k\circ Ff=\lambda_j$ para el cocono.

**Def. 17 (p. 52) — limit y colimit.** El funtor $\mathit{Cone}(-,F):C^{op}\to\mathbf{Set}$ manda $c$ al conjunto de conos sobre $F$ con ápice $c$. Un límite es un objeto $\lim F\in C$ y un cono universal $\lambda:\Delta(\lim F)\Rightarrow F$ que induce un isomorfismo natural $C(-,\lim F)\simeq\mathit{Cone}(-,F)$. Dualmente, $\mathit{Cocone}(F,-):C\to\mathbf{Set}$ asigna a $c$ los coconos bajo $F$ con nadir $c$. Un colímite es un objeto $\operatorname{colim}F$ y un cocono universal $\lambda:F\Rightarrow\Delta(\operatorname{colim}F)$ con isomorfismo natural $C(\operatorname{colim}F,-)\simeq\mathit{Cocone}(F,-)$. El resumen los describe como cono terminal y cocono inicial (p. 55).

**Def. 18 (p. 53) — preserves, reflects, creates limits.** Para una clase de diagramas $K:J\to C$, un funtor $F:C\to D$:

- **Preserva** si envía cada cono límite sobre $K$ a un cono límite sobre $FK:J\to D$.
- **Refleja** si todo cono sobre $K$ cuya imagen es límite sobre $FK$ ya es límite sobre $K$.
- **Crea** límites de la forma especificada si, cuando $FK$ tiene límite en $D$, $K$ tiene límite en $C$ y un cono sobre $K$ es límite si y solo si su imagen lo es. La creación estricta además requiere un levantamiento único de cada cono límite elegido.

**Def. 19 (p. 53) — comma category.** Para $F:\mathcal D\to\mathcal C$ y $C\in\mathcal C$, los objetos de $(F\downarrow C)$ son $(D,f)$ con $D\in\mathcal D$ y $f:F(D)\to C$. Una flecha $(D,f)\to(D',f')$ es $g:D\to D'$ con $f'\circ Fg=f$, el triángulo con vértices $F(D),F(D'),C$.

**Def. 20 (p. 54) — dense functor.** Sean $\mathcal D$ pequeña, $\mathcal C$ localmente pequeña y $F:\mathcal D\to\mathcal C$. $F$ es denso si cada $C$ de $\mathcal C$ es canónicamente colímite del diagrama de objetos de la forma $F(D)$ que apuntan a $C$. Equivalentemente, el *nerve* $\mathcal C(F-,-):\mathcal C\to\mathbf{Set}^{\mathcal D^{op}}$ es plenamente fiel. Sea $U:(F\downarrow C)\to\mathcal D$ la proyección $U(D,f)=D$. El cocono canónico $\psi_F^C:F\circ U\to\Delta_C$, con $(\psi_F^C)_{(\mathcal D,f)}=f$, es universal e induce $\operatorname{colim}_{(F\downarrow C)}F\circ U\cong C$.

**Def. 21 (pp. 54–55) — universal element.** Si $D$ es una categoría y $H:D\to\mathbf{Set}$ un funtor, un elemento universal es $\langle r,e\rangle$ con $r\in D$ y $e\in Hr$, tal que para cada $\langle d,x\rangle$ con $x\in Hd$ hay una única $f:r\to d$ en $D$ con $(Hf)e=x$.

**Def. 22 (p. 55) — category of elements covariante.** Dado $\delta:\mathcal C\to\mathbf{Set}$ covariante, su categoría de elementos $\int\delta$ lleva una proyección $\pi_\delta:\int\delta\to\mathcal C$. Sus objetos son $\operatorname{Ob}(\int\delta)=\{(s,x)\mid s\in\operatorname{Ob}(\mathcal C),\ x\in\delta(s)\}$ y

$$
\operatorname{Hom}_{\int\delta}((s,x),(s',x'))=\{f:s\to s'\mid\delta f(x)=x'\}.
$$

## Resultados

**Teorema 2 (p. 54) — density theorem for presheaves.** Si $\mathcal C$ es pequeña, todo $P:\mathcal C^{op}\to\mathbf{Set}$ es canónicamente un colímite de representables:

$$
P\cong\operatorname{colim}_{(c,x)\in\int P}\mathcal C(-,c).
$$

Aquí $\int P$ tiene objetos $(c,x)$, $x\in P(c)$, y flechas $(c,x)\to(d,y)$ dadas por $f:c\to d$ con $P(f)(y)=x$. La proyección $\int P\to\mathcal C$ es covariante.

**Prueba en el libro:** esbozo (inyectividad abreviada). Yoneda asocia a cada $x$ una transformación $\mathcal C(-,c)\Rightarrow P$, y estas forman un cocono. En $d$ el mapa envía la clase de $f:d\to c$ y $x$ a $P(f)(x)$; $(d,y,1_d)$ da sobreyectividad, y el texto invoca las identificaciones inducidas por las flechas de $\int P$ para la inyectividad. El colímite se calcula punto a punto.

**Resultado (sin número, p. 55) — existencia ambiente.** $\mathbf{Set}$ y las categorías de presheaves tienen todos los límites y colímites pequeños.

**Prueba en el libro:** ausente; el argumento de densidad usa el cálculo punto a punto de colímites de presheaves.

## Construcciones y ejemplos clave

- **Ejemplo 5 (p. 50) — coproducto discreto.** Para $\mathcal D$ pequeña y discreta, el colímite de $\mathcal F:\mathcal D\to\mathcal C$ es el coproducto $\mathit{Colimit}_{\mathcal D}F=\bigsqcup_D\mathcal F(D)$; en $\mathbf{Set}$ es la unión disjunta.
- **Ejemplo 6 (p. 50) — producto discreto.** En la misma situación, el límite es el producto $\mathit{limit}_{\mathcal D}F=\prod_D\mathcal F(D)$; en $\mathbf{Set}$ es el producto cartesiano. En *Preord*, el texto relaciona límites y colímites con *meets* y *joins*.
- **(sin número, p. 51) — pushout.** Para $X\xleftarrow{p}Z\xrightarrow{q}Y$, el objeto $X\sqcup_Z Y$ recibe $f$ desde $X$ y $g$ desde $Y$ con $f\circ p=g\circ q$. Toda pareja compatible $h:X\to R$, $i:Y\to R$ factoriza por un único $r:X\sqcup_Z Y\to R$. Si $Z$ es inicial, se obtiene un coproducto.
- **(sin número, p. 51) — pullback.** Para $X\xrightarrow{f}Z\xleftarrow{g}Y$, se tiene $g':U\to X$, $f':U\to Y$ con $f\circ g'=g\circ f'$. Para $x:T\to X$, $y:T\to Y$ con $f\circ x=g\circ y$, existe una única $k:T\to U$ con $g'\circ k=x$, $f'\circ k=y$. Es cono terminal; el *pushout* es cocono inicial.
- **Fig. 10 (p. 51) — categoría de elementos como pullback.** Para $\delta:S\to\mathbf{Set}$, $\int\delta$ es el *pullback* estricto en $\mathbf{Cat}$ a lo largo de $\pi:\mathbf{Set}_*\to\mathbf{Set}$, que olvida el punto. Los otros dos lados son $\pi_\delta:\int\delta\to S$ y $\delta':\int\delta\to\mathbf{Set}_*$. Si se pide conmutatividad mediante un isomorfismo especificado en lugar de igualdad, el libro distingue el *pseudopullback*.
- **Ejemplo 7 (p. 55) — cociente como elemento universal.** Para una equivalencia $E$ sobre $S$, el funtor $H_E:\mathbf{Set}\to\mathbf{Set}$ da $H_E(X)=\{f:S\to X\mid s E s'\Rightarrow f(s)=f(s')\}$ y $H_E(k)(f)=k\circ f$. La proyección $p:S\to S/E$ pertenece a $H_E(S/E)$ y cada $f\in H_E(X)$ factoriza únicamente como $f=\bar f\circ p$. Así $\langle S/E,p\rangle$ es universal y $H_E\cong\mathbf{Set}(S/E,-)$.

## Afirmaciones programáticas y evidencia empírica

- **Arquitecturas (pp. 49, 55).** La Fig. 9 ilustra patrones de ensamblaje con atención, bloques LLM en cadena, *mixture of experts* y un esquema de inspiración en topoi. No se presentan resultados experimentales en este capítulo.
- **GAIA (pp. 54–55).** Se anuncia el uso de elementos universales para definir una categoría de elementos aumentada y de la construcción de Grothendieck para organizar la inferencia en cada capa. Se presenta la construcción categórica básica; el pasaje no prueba la aplicación a la arquitectura.

## Cautelas del propio autor

- Existencia en $\mathbf{Set}$ o un topos de presheaves no establece realizabilidad por una familia neuronal, entrenabilidad como Transformer ni utilidad estadística (pp. 49, 55).
- Un *pushout* no es un *pushforward* a lo largo de un mapa (p. 51). La creación de límites y su versión estricta no son la misma convención (p. 53).

## Referencias a trabajos previos

Riehl (2017, cap. 3 y §§ 2.4, 3.4, pp. 49, 51, 53); la prueba de densidad remite a «Theorem 6.5.8» de Riehl (2017, p. 54); Grothendieck por la construcción de elementos (pp. 51, 54–55). Mac Lane (1971), Riehl (2017), Fong y Spivak (2018) y Kan (1958, extensiones de Kan) en p. 55. Las menciones a GAIA no llevan en este capítulo una cita bibliográfica explícita a la versión de 2024.

## Observaciones de extracción

- **POSIBLE ERROR (p. 52, Def. 17).** «For any diagram» no explicita condiciones de tamaño; para que los conos y coconos indicados sean conjuntos bastan, por ejemplo, $J$ pequeña y $C$ localmente pequeña. En p. 52 aparece además «embedding» para $\Delta$ sin restringir $J$; si $J$ es vacía, ese funtor no es fiel en general.
- **Convenciones (p. 53).** El ejemplo de creación de *pullbacks* habla de unicidad de un levantamiento «that lifts along $F$» para un cono elegido: no formula ahí por separado la existencia del levantamiento de cada cono elegido. La Def. 18 enuncia por separado creación y creación estricta.
- **POSIBLE ERROR (p. 54, Def. 20).** El subíndice de la componente del cocono se imprime $(\mathcal D,f)$, aunque los objetos de $(F\downarrow C)$ se escriben $(D,f)$; se conserva el subíndice impreso.
- La p. 56 está en blanco en la extracción; la p. 57 es la portadilla de la Parte II.
