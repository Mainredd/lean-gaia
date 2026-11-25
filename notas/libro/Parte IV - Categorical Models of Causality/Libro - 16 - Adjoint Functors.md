---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Adjoint Functors"
parte: "IV — Categorical Models of Causality"
paginas: "207–211"
estado: "extracción asistida; sin revisión del tesista"
---

# Adjoint Functors

> Fuente: Mahadevan, *Categories for AGI*, pp. 207–211. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Abre la Parte IV con el núcleo formal de las adjunciones: biyecciones de *hom-sets*, unidad, counidad e identidades triangulares. Ilustra el patrón con construcciones libres, conexiones de Galois, límites, colímites y mónadas. Distingue una propiedad universal de una afirmación sobre identificación causal.

## Estructura

- The Hom-Set Definition (p. 207).
- The Free-Monoid Example; Unit, Counit, and Triangle Identities (p. 208).
- Galois Connections; Limits and Colimits as Adjoints (p. 209).
- Adjunctions, Monads, and Equivalences; What an Adjoint Claim Would Require in Causality (p. 210).
- Summary; Suggested Reading (p. 211).

## Definiciones

**Def. 46 (p. 207) — Adjunction.** Sean $F:\mathcal C\to\mathcal D$ y $G:\mathcal D\to\mathcal C$ funtores. Una adjunción $F\dashv G$ es una familia de biyecciones $\Phi_{c,d}:\mathcal D(Fc,d)\cong\mathcal C(c,Gd)$, natural en $c\in\mathcal C$ y $d\in\mathcal D$ (34). $F$ es el *left adjoint* y $G$ el *right adjoint*. Para $u:Fc\to d$ se pone $u^\sharp=\Phi_{c,d}(u)$; para $v:c\to Gd$, $v^\flat=\Phi^{-1}_{c,d}(v)$. Con $h:c'\to c$ y $k:d\to d'$, la naturalidad exige $(k\circ u)^\sharp=Gk\circ u^\sharp$ y $(u\circ Fh)^\sharp=u^\sharp\circ h$ (35): covarianza en $d$, contravarianza en $c$. El diagrama tiene a $\mathcal C$ y $\mathcal D$ con $F$ hacia $\mathcal D$ y $G$ de vuelta; el símbolo de adjunción no afirma que sean inversos.

**(sin número, p. 208) — Unit y counit.** Las componentes naturales son $\eta_c=(1_{Fc})^\sharp:c\to GFc$, $\varepsilon_d=(1_{Gd})^\flat:FGd\to d$ (37). Satisfacen $\varepsilon_{Fc}\circ F\eta_c=1_{Fc}$ y $G\varepsilon_d\circ\eta_{Gd}=1_{Gd}$ (38).

**(sin número, p. 209) — Preorder y Galois connection.** Un preorden visto como categoría tiene a lo sumo un morfismo entre dos objetos. Para mapas monótonos $f:P\to Q$ y $g:Q\to P$, una conexión de Galois es la adjunción dada por $f(p)\le_Q q\iff p\le_P g(q)$ (39).

## Resultados

**Teorema 3 (p. 208) — Equivalencia de datos de una adjunción.** Dar una adjunción por las biyecciones naturales de (34) equivale a dar $F,G$, $\eta:1_{\mathcal C}\Rightarrow GF$ y $\varepsilon:FG\Rightarrow1_{\mathcal D}$ que satisfacen las identidades triangulares de (38).

**Prueba en el libro:** esbozo. Toma las transpuestas de las identidades para obtener unidad y counidad y enuncia cómo se obtienen los triángulos. A la inversa usa $u^\sharp=Gu\circ\eta_c$ y $v^\flat=\varepsilon_d\circ Fv$; los triángulos dan inversas mutuas y la naturalidad de $\eta,\varepsilon$ da la de las biyecciones.

**Teorema 4 (p. 209) — Joins y meets en una Galois connection.** Si $f\dashv g$, entonces $f$ preserva cada *join* existente en $P$ y $g$ cada *meet* existente en $Q$.

**Prueba en el libro:** completa, por dualidad para *joins*. Si $m=\bigwedge A$ con $A\subseteq Q$, $p\le g(m)\iff f(p)\le m\iff (\forall a\in A)\ f(p)\le a\iff (\forall a\in A)\ p\le g(a)$. Es la propiedad universal de $\bigwedge_{a\in A}g(a)$.

**Teorema 5 (p. 209) — Preservación de límites y colímites.** Todo adjunto derecho preserva todos los límites que existen y todo adjunto izquierdo preserva todos los colímites que existen.

**Prueba en el libro:** ausente. El párrafo posterior precisa el sentido de preservación, no lo demuestra.

## Construcciones y ejemplos clave

- **Free-monoid adjunction (p. 208).** $U:\mathbf{Mon}\to\mathbf{Set}$ olvida estructura; $F:\mathbf{Set}\to\mathbf{Mon}$ manda $X$ al monoide $X^*$ de palabras finitas. Cada $a:X\to U(M)$ se extiende a un único homomorfismo $\widehat a:X^*\to M$ mediante $\widehat a(x_1\cdots x_n)=a(x_1)\cdots a(x_n)$; restringir a palabras de una letra recupera $a$. Así $\mathbf{Mon}(FX,M)\cong\mathbf{Set}(X,UM)$ naturalmente (36). $\eta_X:X\to U(X^*)$ inserta un generador como palabra; $\varepsilon_M:F(UM)\to M$ evalúa la palabra multiplicando en $M$.
- **Adjuntos del functor diagonal (p. 209).** Si $J$ es pequeña y existen todos los límites y colímites de forma $J$, el funtor de diagramas constantes $\Delta:\mathcal C\to\mathcal C^J$ satisface $\operatorname{colim}\dashv\Delta\dashv\lim$ (40). Las biyecciones son $\mathcal C(\operatorname{colim}D,c)\cong\mathcal C^J(D,\Delta c)$ y $\mathcal C^J(\Delta c,D)\cong\mathcal C(c,\lim D)$, por las propiedades universales de cocono y cono.
- **Monad y equivalencia (p. 210).** $F\dashv G$ induce en $\mathcal C$ la mónada $T=GF$, $\eta:1_{\mathcal C}\Rightarrow T$, $\mu=G\varepsilon F:T^2\Rightarrow T$ (41). El texto invoca los triángulos para las leyes sin desarrollarlas. Si unidad y counidad son isomorfismos naturales, la adjunción es una equivalencia; el capítulo no desarrolla esa comprobación.
- **Dos DAG (p. 210).** $X\to Y\to Z$ y $X\leftarrow Y\leftarrow Z$ tienen el mismo esqueleto y la misma independencia condicional gráfica $X\perp Z\mid Y$. Para distinguir la dirección causal hacen falta supuestos adicionales, ambientes, información temporal o intervenciones.

## Afirmaciones programáticas y evidencia empírica

**Programa causal (p. 210).** Para que la extracción observacional y la construcción de un candidato causal formen una adjunción, hay que definir $\mathbf{Obs}$ y $\mathbf{Causal}$ con sus morfismos, $U:\mathbf{Causal}\to\mathbf{Obs}$, $F:\mathbf{Obs}\to\mathbf{Causal}$ y una biyección natural $\mathbf{Causal}(FS,M)\cong\mathbf{Obs}(S,UM)$. Se formula como requisito, no se construye dicha adjunción.

## Cautelas del propio autor

- Llamar *forgetful* a un funtor no prueba que exista un adjunto libre; hay que construir el objeto y exhibir la extensión única (p. 208).
- Preservar no es crear ni garantizar existencia en la fuente. Una mónada inducida no es necesariamente probabilística, y una adjunción general no es una equivalencia (pp. 209–210).
- Una adjunción causal, si existe, certificaría una completación universal relativa a las categorías elegidas, no identificación causal, verdad empírica ni semántica de intervención. DEMOCRITUS organiza candidatos, pero no se lo presenta como adjunción; requiere procedencia, consistencia y evidencia independiente (p. 210).

## Referencias a trabajos previos

Mahadevan (2025d), DEMOCRITUS (p. 210). Mac Lane (1971) y Riehl (2017), adjunciones; Fong y Spivak (2018), conexiones de Galois y ejemplos aplicados; Kan (1958), adjuntos y extensiones; van Belle (2024), *Kan extensions* en probabilidad (p. 211). Las extensiones de Kan se anuncian como aplicación de las adjunciones en p. 207.
