---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Representable Functors and the Yoneda Lemma"
parte: "I — A Categorical Language"
paginas: "43–48"
estado: "extracción asistida; sin revisión del tesista"
---

# Representable Functors and the Yoneda Lemma

> Fuente: Mahadevan, *Categories for AGI*, pp. 43–48. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Relaciona flechas universales, elementos universales y funtores representables. Prueba la forma covariante del lema de Yoneda y presenta la forma para presheaves y la inmersión plenamente fiel. Contrasta ese resultado con una visualización de *self-attention* en BERT.

## Estructura

- *Natural Transformations and Universal Arrows* (pp. 43–44).
- *Yoneda Lemma* (pp. 45–46).
- *Yoneda Intuition via Visualizing Self-Attention in BERT* (pp. 46–47).
- *Summary* (pp. 47–48); *Suggested Reading* (p. 48).

## Definiciones

**Def. 11 (p. 43) — natural transformation.** Para categorías $\mathcal C,\mathcal D$ y funtores $F,G:\mathcal C\to\mathcal D$, una $\alpha:F\Rightarrow G$ consiste en una flecha $\alpha_c:Fc\to Gc$ en $\mathcal D$ por cada $c\in\mathcal C$. Para cada $f:c\to c'$ conmuta el cuadrado con horizontales $\alpha_c,\alpha_{c'}$ y verticales $Ff,Gf$.

**(sin número, p. 44) — natural isomorphism.** Transformación natural $\alpha:F\Rightarrow G$ cuyas componentes $\alpha_c$ son todas isomorfismos.

**Def. 12 (p. 44) — universal arrow.** Dados $S:\mathcal D\to\mathcal C$ y $c\in\mathcal C$, es un par $\langle r,u\rangle$ con $r\in\mathcal D$ y $u:c\to Sr$ en $\mathcal C$. Para cada $\langle d,f\rangle$, con $d\in\mathcal D$ y $f:c\to Sd$ en $\mathcal C$, hay una única $f':r\to d$ en $\mathcal D$ tal que $Sf'\circ u=f$.

**Def. 13 (p. 44) — universal element.** Para $H:\mathcal D\to\mathbf{Set}$, es un par $\langle r,e\rangle$ con $r\in\mathcal D$ y $e\in Hr$ tal que para cada $\langle d,x\rangle$, $x\in Hd$, existe una única $f:r\to d$ en $\mathcal D$ con $(Hf)e=x$.

**(sin número, pp. 44–45) — universal property y tamaño.** Una propiedad universal caracteriza un objeto como inicial o terminal en la categoría pertinente de candidatos y lo determina salvo isomorfismo único compatible con sus datos. Localmente pequeña significa que cada colección de hom es un conjunto; pequeña, que los objetos y morfismos de toda la categoría forman conjuntos.

**Def. 14 (p. 46) — representable functor.** $P:\mathcal C^{op}\to\mathbf{Set}$ es representable si existe $c\in\mathcal C$ y un isomorfismo natural $P\cong\mathcal C(-,c)$. Dualmente, $F:\mathcal C\to\mathbf{Set}$ es representable si $F\cong\mathcal C(c,-)$ naturalmente. El objeto representante es único salvo isomorfismo único compatible con la representación elegida.

## Resultados

**Teorema 1 (p. 44) — representación por una flecha universal.** Dado $S:\mathcal D\to\mathcal C$, una flecha universal $\langle r,u:c\to Sr\rangle$ induce biyecciones $\mathcal D(r,d)\cong\mathcal C(c,Sd)$ para cada $d\in\mathcal D$, naturales en $d$.

**Prueba en el libro:** completa. La factorización universal da la biyección $\Phi_d(h)=Sh\circ u$. Para $k:d\to d'$, la functorialidad da $\Phi_{d'}(k\circ h)=S(k\circ h)\circ u=Sk\circ\Phi_d(h)$.

**Lema 1 (p. 45) — Yoneda lemma.** Para $F:\mathcal C\to\mathbf{Set}$ con $\mathcal C$ localmente pequeña y todo $c\in\mathcal C$, la aplicación $\alpha\mapsto\alpha_c(1_c)$ da una biyección $\operatorname{Nat}(\mathcal C(c,-),F)\simeq Fc$, natural en $c$ y en $F$.

**Prueba en el libro:** completa, con naturalidad final abreviada. La inversa envía $x\in Fc$ a $\alpha^x$ con $\alpha_d^x(f)=Ff(x)$ para $f:c\to d$. La functorialidad da naturalidad de $\alpha^x$; el cuadrado de $\alpha$ para $f$, aplicado a $1_c$, da $\alpha_d(f)=Ff(\alpha_c(1_c))$. La naturalidad en $c,F$ se indica por sustitución.

**Resultado (sin número, pp. 45, 48) — forma dual y Yoneda embedding.** Para $P:\mathcal C^{op}\to\mathbf{Set}$, $\operatorname{Nat}(\mathcal C(-,c),P)\cong P(c)$. En particular, $\operatorname{Nat}(\mathcal C(-,c),\mathcal C(-,d))\simeq\mathcal C(c,d)$. Si $\mathcal C$ es localmente pequeña, $d\mapsto\mathcal C(-,d)$ define la inmersión plenamente fiel $\text{よ}:\mathcal C\to\mathbf{Set}^{\mathcal C^{op}}$. Si $\mathcal C$ es pequeña, el codominio es un *Grothendieck topos*.

**Prueba en el libro:** la forma dual se enuncia por dualidad; la plena fidelidad se expresa mediante la biyección entre representables, sin prueba separada. La afirmación sobre el topos se enuncia sin prueba en este capítulo.

## Construcciones y ejemplos clave

- **Cuadrados (p. 45).** Para $u:x\to y$, el cuadrado con horizontales $\alpha_x:\mathcal C(c,x)\to Fx$ y $\alpha_y:\mathcal C(c,y)\to Fy$ tiene verticales $\mathcal C(c,u)$ y $Fu$. Para una flecha universal, otro cuadrado tiene horizontales $\phi_r:\mathcal D(r,r)\to\mathcal C(c,Sr)$ y $\phi_d:\mathcal D(r,d)\to\mathcal C(c,Sd)$, y verticales $\mathcal D(r,f')$ y $\mathcal C(c,Sf')$. El texto identifica la flecha universal con una representación $\mathcal D(r,-)\cong\mathcal C(c,S-)$.
- **Perfil relacional de un token (p. 46).** Para una posición $A$, la categoría de secuencias de juguete usa $h_A(-)=\operatorname{Hom}(A,-)$; *self-attention*, en cambio, calcula un perfil ponderado:

$$
\alpha_{A\to j}=\operatorname{softmax}_j\!\left(\frac{\langle q_A,k_j\rangle}{\sqrt d}\right),\qquad y_A=\sum_j\alpha_{A\to j}v_j .
$$

Aquí $q_A$ es el *query* de $A$, $k_j$ el *key* y $v_j$ el *value* de $j$.

## Afirmaciones programáticas y evidencia empírica

- **Programa (pp. 43, 46–48).** Usar representables para modelos relacionales, causales y de atención enriquecida; regularizar perfiles con cuadrados conmutativos y ensamblar vistas locales con haces/topoi.
- **Demostración visual (pp. 46–47, Fig. 8).** Dos oraciones ad hoc contrastan *New England* como equipo deportivo y como región climática. BertViz muestra la distribución de atención por cabeza de `england` en una capa fija: el texto destaca `patriots`, `super`, `bowl` frente a `winters`, `cold`, `long`. Es una comparación cualitativa; no presenta dataset de evaluación, métrica ni puntuación agregada.

## Cautelas del propio autor

- Yoneda requiere el perfil completo y functorial, no semejanzas arbitrarias (pp. 43, 47–48). El topos es la categoría ambiente de presheaves, no necesariamente $\mathcal C$ (p. 45).
- La atención ordinaria no satisface por sí sola una propiedad universal de Yoneda. El enriquecimiento exige base, ley de composición y unidad. Ni Yoneda ni los perfiles de atención establecen influencia estadística o causal sin semántica adicional (pp. 43, 46–48).

## Referencias a trabajos previos

Mahadevan (2023), *Universal Causality* (p. 43); Mac Lane (1971, §§ III.1–2, pp. 44–45, 48); Riehl (2017, cap. 2 y teorema 2.2.4, pp. 43, 45, 48); Tunstall et al. (2022b,a), notebook de BertViz (p. 47); Spivak (2014) y Bradley et al. (2021, p. 48).

## Observaciones de extracción

- En p. 44 la prueba escribe $\Phi_d$ y el cuadrado de p. 45 rotula $\phi_d$.
- **POSIBLE ERROR (pp. 44–45).** El Teorema 1 no declara hipótesis de tamaño; para leer sus colecciones de morfismos como conjuntos y su reformulación en $\mathbf{Set}$ hacen falta las condiciones correspondientes de pequeñez local de esos hom.
