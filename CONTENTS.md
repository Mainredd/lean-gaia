<!-- Generado por scripts/hoja_de_ruta.py; no editar a mano. -->

# Catálogo de resultados

**34 probados y 0 enunciados sin prueba, de 35 objetivos.** Para cada objetivo: el enunciado informal, su enunciado y su prueba en Lean, la fuente y el issue. Lo probado está verificado por Lean (ver `scripts/Verificar.lean`); que el enunciado diga lo que se quiere lo deciden personas (los marcados *sin revisar* se integraron en modo noche).

- Paper (inglés, acumulativo): [`paper/paper.pdf`](paper/paper.pdf)
- Catálogo formal: [`formalization.yaml`](formalization.yaml)
- Historial: [`history.md`](history.md) · Hoja de ruta visual: [README](README.md#hoja-de-ruta)

## 2. Definiciones y compatibilidad

Objetos simpliciales coalgebraicos y correspondencia con transformaciones naturales.

### ✅ T1. Categoría de sistemas dinámicos

Dado un endofuntor $F : \mathcal C \to \mathcal C$, las coálgebras de $F$ con los morfismos compatibles con la dinámica forman una categoría (identidades y composición).

- **Estado:** Probado
- **Enunciado en Lean:** [`Coalgebras.CategoriaDeCoalgebras`](LeanGaia/Enunciados/Foundations/CategoriaCoalgebras.lean)
- **Prueba en Lean:** [`Coalgebras.categoriaDeCoalgebras`](LeanGaia/Pruebas/Foundations/CategoriaCoalgebras.lean)
- **En el paper:** [`paper/resultados/T1.tex`](paper/resultados/T1.tex)
- **Fuente:** Informe, §7 T1
- **Mathlib:** Ya está: `CategoryTheory.Endofunctor.Coalgebra`.
- **Issue:** [#28](https://github.com/Mainredd/lean-gaia/issues/28)

### ✅ T2. Compatibilidad simplicial–coalgebraica

Los objetos simpliciales en $\mathrm{Coalg}(F)$ corresponden a objetos simpliciales $S$ de $\mathcal C$ con una transformación natural $c : S \Rightarrow F \circ S$; la naturalidad respecto de caras y degeneraciones equivale a la compatibilidad con todos los morfismos de $\Delta$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Simplicial.CompatibilidadSimplicialCoalgebraica`](LeanGaia/Enunciados/Simplicial/CompatibilidadSimplicial.lean)
- **Prueba en Lean:** [`Simplicial.compatibilidadSimplicialCoalgebraica`](LeanGaia/Pruebas/Simplicial/CompatibilidadSimplicial.lean)
- **En el paper:** [`paper/resultados/T2.tex`](paper/resultados/T2.tex)
- **Fuente:** Informe, §7 T2 (prioridad muy alta)
- **Mathlib:** `SimplicialObject` existe; la correspondencia no.
- **Depende de:** T1
- **Issue:** [#33](https://github.com/Mainredd/lean-gaia/issues/33)

### ✅ Q1.1. Aprendices como coálgebras

Para tipos $A$, $B$ sea $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$, endofuntor de tipos que actúa sobre funciones en el factor $X$. (1) $c_L(p) = \bigl(I(p,-),\ (a,b) \mapsto (U(p,a,b),\ r(p,a,b))\bigr)$ da una biyección entre los aprendices $L = (P, I, U, r) : A \to B$ con espacio de parámetros $P$ y las estructuras de $F_{A,B}$-coálgebra $P \to F_{A,B}(P)$. (2) Una función $f : P \to P'$ es un morfismo de coálgebras $c_L \to c_{L'}$ si y sólo si $I'(f(p), a) = I(p, a)$, $U'(f(p), a, b) = f(U(p, a, b))$ y $r'(f(p), a, b) = r(p, a, b)$ para todos $p, a, b$. (3) Dos aprendices son equivalentes (biyección compatible con $I$, $U$ y $r$) si y sólo si $c_L$ y $c_{L'}$ son isomorfas en $\mathrm{Coalg}(F_{A,B})$.

- **Estado:** Probado
- **Enunciado en Lean:** [`AprendicesCoalgebras.AprendicesComoCoalgebras`](LeanGaia/Enunciados/Foundations/AprendicesCoalgebras.lean)
- **Prueba en Lean:** [`AprendicesCoalgebras.aprendicesComoCoalgebras`](LeanGaia/Pruebas/Foundations/AprendicesCoalgebras.lean)
- **En el paper:** [`paper/resultados/Q1.1.tex`](paper/resultados/Q1.1.tex)
- **Fuente:** Informe §5.1, segunda construcción. Fong–Spivak–Tuyéras, Def. II.1 y §II, p. 4. Spivak, Learners’ Languages, Prop. 2.18 (equivalencia con coálgebras polinomiales para entradas y salidas fijas).
- **Mathlib:** `CategoryTheory.Endofunctor.Coalgebra` (con `Coalgebra.isoMk`). `Aprendiz` y `Aprendiz.Equivalentes` ya están en `LeanGaia.Retropropagacion` (A5): reusarlos.
- **Issue:** [#78](https://github.com/Mainredd/lean-gaia/issues/78)

### ✅ Q1.2. La coálgebra de actualización y lo que pierde

Sea $F_D(X) = X^{A \times B}$ y, para un aprendiz $L = (P, I, U, r) : A \to B$, $c_U : P \to P^{A \times B}$ con $c_U(p)(a,b) = U(p,a,b)$. (1) Una función $f : P \to P'$ es un morfismo de coálgebras $c_U \to c_{U'}$ si y sólo si $U'(f(p), a, b) = f(U(p, a, b))$ para todos $p, a, b$. (2) Si $L$ y $L'$ son equivalentes, $c_U$ y $c_{U'}$ son isomorfas en $\mathrm{Coalg}(F_D)$. (3a) Existen aprendices con coálgebras de actualización isomorfas que no son equivalentes si y sólo si ($A$ es no vacío y $B$ tiene al menos dos elementos) o ($A$ tiene al menos dos elementos y $B$ es no vacío). (3b) Bajo la primera condición hay un par que difiere sólo en $I$. (3c) Bajo la segunda hay un par que difiere sólo en $r$. En ambos pares se conservan $P$ y $U$ y los aprendices son inequivalentes.

- **Estado:** Probado
- **Enunciado en Lean:** [`CoalgebraActualizacion.CoalgebraActualizacionPierde`](LeanGaia/Enunciados/Foundations/CoalgebraActualizacion.lean)
- **Prueba en Lean:** [`CoalgebraActualizacion.coalgebraActualizacionPierde`](LeanGaia/Pruebas/Foundations/CoalgebraActualizacion.lean)
- **En el paper:** [`paper/resultados/Q1.2.tex`](paper/resultados/Q1.2.tex)
- **Fuente:** Informe §5.1 (primera construcción: «representa la dinámica de actualización, pero no recupera automáticamente las funciones de implementación y solicitud»); Fong–Spivak–Tuyéras, §II, p. 4
- **Mathlib:** `CategoryTheory.Endofunctor.Coalgebra`; el funtor $X \mapsto X^{A \times B}$ sobre tipos no tiene nombre propio. `Aprendiz` y `Aprendiz.Equivalentes` ya están en `LeanGaia.Retropropagacion` (A5): reusarlos.
- **Issue:** [#79](https://github.com/Mainredd/lean-gaia/issues/79)

### ✅ Q1.3. Bisimilitud de aprendices

Con $F_{A,B}$ y $c_L$ como en Q1.1, para aprendices $L$ (parámetros $P$) y $L'$ (parámetros $P'$) de $A$ en $B$, sea $p \sim p'$ si para toda lista finita $w$ de pares de entrenamiento $(a_i, b_i)$, los parámetros $p_w$ y $p'_w$ que resultan de actualizar en orden con $w$ cumplen $I(p_w, a) = I'(p'_w, a)$ y $r(p_w, a, b) = r'(p'_w, a, b)$ para todos $a$, $b$. Entonces: (1) $\sim$ es una bisimulación de Aczel–Mendler (hay una estructura de $F_{A,B}$-coálgebra sobre $\{(p, p') \mid p \sim p'\}$ que hace de las dos proyecciones morfismos de coálgebras hacia $c_L$ y $c_{L'}$); (2) toda bisimulación $R \subseteq P \times P'$ está contenida en $\sim$; (3) si $f : P \to P'$ es un morfismo de coálgebras $c_L \to c_{L'}$, entonces $p \sim f(p)$ para todo $p$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Bisimilitud.BisimilitudAprendices`](LeanGaia/Enunciados/Foundations/BisimilitudAprendices.lean)
- **Prueba en Lean:** [`Bisimilitud.bisimilitudAprendices`](LeanGaia/Pruebas/Foundations/BisimilitudAprendices.lean)
- **En el paper:** [`paper/resultados/Q1.3.tex`](paper/resultados/Q1.3.tex)
- **Fuente:** Informe §5.1 (contrastar con máquinas de Mealy y coálgebras) y §5.7 (bisimulación). Reconstrucción propia: es «bisimilitud = equivalencia de comportamiento» de la coálgebra universal (Rutten, *Universal coalgebra*, 2000) para este funtor
- **Mathlib:** No hay bisimulaciones para `Endofunctor.Coalgebra`. Referencia: `PFunctor.M` (coálgebra final de un funtor polinomial) y `PFunctor.M.bisim`; $F_{A,B}$ es polinomial.
- **Depende de:** Q1.1
- **Issue:** [#80](https://github.com/Mainredd/lean-gaia/issues/80)

### ✅ Q6.1. Colímites de coálgebras

Sea $F : C \to C$ un endofuntor cualquiera y $U : \mathrm{Coalg}(F) \to C$ el funtor olvido. $U$ crea colímites: para toda categoría pequeña $J$ y todo diagrama $D : J \to \mathrm{Coalg}(F)$, si $U \circ D$ tiene un cocono colímite $(L, \iota_j)$ en $C$, hay una única estructura $c : L \to F(L)$ que hace de cada $\iota_j$ un morfismo de coálgebras, y con ella $((L, c), \iota_j)$ es colímite de $D$ en $\mathrm{Coalg}(F)$. En particular, si $C$ tiene colímites de forma $J$, también los tiene $\mathrm{Coalg}(F)$, y $U$ los preserva. No hace falta ninguna hipótesis sobre $F$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Coalgebras.ColimitesDeCoalgebras`](LeanGaia/Enunciados/Foundations/ColimitesCoalgebras.lean)
- **Prueba en Lean:** [`Coalgebras.colimitesDeCoalgebras`](LeanGaia/Pruebas/Foundations/ColimitesCoalgebras.lean)
- **En el paper:** [`paper/resultados/Q6.1.tex`](paper/resultados/Q6.1.tex)
- **Fuente:** Informe §5.3 (coproductos por grado). Adámek, Introduction to Coalgebra (2005), Prop. 4.3, y Barr, Terminal coalgebras in well-founded set theory (1993), Prop. 1.1, dan el resultado en una categoría base arbitraria. Rutten, Universal coalgebra (2000), Teor. 4.5, trata el caso de conjuntos.
- **Mathlib:** Para una comónada, `Comonad.forgetCreatesColimit` crea colímites sin hipótesis de preservación. Q6.1 trata las coálgebras de un endofuntor arbitrario (`Endofunctor.Coalgebra`, `Coalgebra.forget`) mediante `CreatesColimitsOfSize`.
- **Issue:** [#90](https://github.com/Mainredd/lean-gaia/issues/90)

### ✅ Q6.2. De una coálgebra por símplice a una por grado

Sea $X$ un conjunto simplicial, $\pi : \int X \to \Delta^{op}$ la proyección desde su categoría de elementos (objetos: pares $([n], \sigma)$ con $\sigma \in X_n$; es $(\Delta/X)^{op}$, así que los diagramas $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ del informe son funtores $\int X \to \mathrm{Coalg}(F)$), $C$ una categoría con coproductos indexados por los $X_n$ y $F : C \to C$. (1) Todo $M : \int X \to \mathrm{Coalg}(F)$ tiene extensión de Kan izquierda puntual $\mathrm{Lan}_\pi M$ a lo largo de $\pi$ (un objeto simplicial en $\mathrm{Coalg}(F)$), y en cada grado $n$ los morfismos $M([n], \sigma) \to (\mathrm{Lan}_\pi M)_n$ de la unidad, con $\sigma \in X_n$, forman un coproducto en $\mathrm{Coalg}(F)$: $(\mathrm{Lan}_\pi M)_n \cong \coprod_{\sigma \in X_n} M([n], \sigma)$. (2) En consecuencia $\mathrm{Lan}_\pi$ es adjunto a izquierda de la restricción $\pi^* : S \mapsto S \circ \pi$, de objetos simpliciales en $\mathrm{Coalg}(F)$ a diagramas $\int X \to \mathrm{Coalg}(F)$. (3) Si $X$ es terminal (cada $X_n$ tiene un único elemento: $X$ es canónicamente isomorfo a $\Delta^0$), $\pi^*$ es una equivalencia de categorías: una coálgebra por grado es lo mismo que una coálgebra por símplice de $\Delta^0$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Coalgebras.CoalgebraPorGrado`](LeanGaia/Enunciados/Simplicial/CoalgebraPorGrado.lean)
- **Prueba en Lean:** [`Coalgebras.coalgebraPorGrado`](LeanGaia/Pruebas/Simplicial/CoalgebraPorGrado.lean)
- **En el paper:** [`paper/resultados/Q6.2.tex`](paper/resultados/Q6.2.tex)
- **Fuente:** Informe §5.3 («¿Bajo qué condiciones se relacionan ambas construcciones?» y la tabla «una coalgebra por grado / una coalgebra por símplice»). Reconstrucción propia: $\pi$ es una opfibración discreta, y la extensión de Kan izquierda a lo largo de una opfibración discreta es la suma sobre las fibras (Mac Lane, *Categories for the Working Mathematician*, X.3)
- **Mathlib:** `CategoryTheory.CategoryOfElements.π` (`X.Elements` para `X : SSet`, que es `SimplicialObject (Type u)`), `Functor.HasPointwiseLeftKanExtension`, `Functor.lan` y `Functor.lanAdjunction`, `Limits.Cofan.IsColimit`. Los coproductos en `Coalgebra F` salen de Q6.1.
- **Depende de:** Q6.1
- **Issue:** [#91](https://github.com/Mainredd/lean-gaia/issues/91)

### ✅ Q6.3. Cuándo una coálgebra por grado viene de una por símplice

Sean $F$ un endofuntor de tipos, $X$ un conjunto simplicial, $\pi:\int X\to\Delta^{op}$ y $S$ un objeto simplicial en $\mathrm{Coalg}(F)$ con subyacente $US$ y estructuras $c_n$. Existe $M$ con $S\cong\mathrm{Lan}_\pi M$ si y sólo si existe $q:US\to X$ cuyas fibras son subcoálgebras. Para un $q$ fijo vale un segundo bicondicional. La condición de fibras ($c_n(s)$ pertenece a la imagen de $F(\iota_{n,\sigma})$ para cada $s\in q_n^{-1}(\sigma)$, con $\iota_{n,\sigma}$ la inclusión) equivale a que existan $M$ y una unidad $\alpha:M\to S\circ\pi$ que exhiba a $S$ como extensión de Kan izquierda y cuyas componentes subyacentes sean inyectivas con imagen exactamente $q_n^{-1}(\sigma)$. El primer criterio sólo exige alguna graduación $q$. El segundo identifica los sumandos para la graduación prescrita.

- **Estado:** Probado
- **Enunciado en Lean:** [`Coalgebras.CoalgebraPorGradoDesdeFibras`](LeanGaia/Enunciados/Simplicial/CoalgebraPorGradoDesdeFibras.lean)
- **Prueba en Lean:** [`Coalgebras.coalgebraPorGradoDesdeFibras`](LeanGaia/Pruebas/Simplicial/CoalgebraPorGradoDesdeFibras.lean)
- **En el paper:** [`paper/resultados/Q6.3.tex`](paper/resultados/Q6.3.tex)
- **Fuente:** Informe §5.3 («¿Bajo qué condiciones se relacionan ambas construcciones?» y «¿Puede la segunda reconstruirse a partir de la primera mediante fibras?»). Reconstrucción propia: versión coalgebraica de la equivalencia entre diagramas sobre $\int X$ y conjuntos simpliciales sobre $X$
- **Mathlib:** `CategoryOfElements.π`, `overEquivPresheafCostructuredArrow` y `CategoryOfElements.costructuredArrowYonedaEquivalence` (diagramas sobre los elementos de $X$ frente a prehaces sobre $X$, sin coálgebras). En `Type`, $F(\iota_\sigma)$ es inyectiva si la fibra no es vacía, porque $\iota_\sigma$ tiene inversa a izquierda.
- **Depende de:** Q6.2
- **Issue:** [#92](https://github.com/Mainredd/lean-gaia/issues/92)

## 3. Modelo concreto de aprendizaje

2-símplice de sistemas dinámicos con pérdidas cuadráticas.

### ✅ T3. Compatibilidad de iteraciones

Si $r\,T_X = T_Y\,r$, entonces $r\,T_X^n = T_Y^n\,r$ para todo $n \in \mathbb N$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Control.SemiconjIterado`](LeanGaia/Enunciados/Dynamics/Control.lean)
- **Prueba en Lean:** [`Control.semiconjIterado`](LeanGaia/Pruebas/Dynamics/Control.lean)
- **En el paper:** [`paper/resultados/T3.tex`](paper/resultados/T3.tex)
- **Fuente:** Informe, §7 T3
- **Mathlib:** Ya está: `Function.Semiconj.iterate_right`.

### ✅ T4. Preservación de puntos fijos

Si $r\,T_X = T_Y\,r$ y $T_X(x) = x$, entonces $T_Y(r(x)) = r(x)$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Control.SemiconjPuntoFijo`](LeanGaia/Enunciados/Dynamics/Control.lean)
- **Prueba en Lean:** [`Control.semiconjPuntoFijo`](LeanGaia/Pruebas/Dynamics/Control.lean)
- **En el paper:** [`paper/resultados/T4.tex`](paper/resultados/T4.tex)
- **Fuente:** Informe, §7 T4
- **Mathlib:** Ya está: `Function.IsFixedPt.map`.

### ✅ T6. Actualizaciones cuadráticas

En dimensión finita real, si $Q$ es simétrica, $L(p)=\tfrac12 p^\top Qp-b^\top p$ es diferenciable en todo $p$, con $DL(p)[w]=(Qp-b)^\top w$ y paso de gradiente $T(p)=p-\eta(Qp-b)$. Para las actualizaciones afines $T_i(p)=(I-\eta_i Q_i)p+\eta_i b_i$ y una restricción lineal $r$, $r T_\sigma=T_\tau r$ si y sólo si $\eta_\sigma rQ_\sigma=\eta_\tau Q_\tau r$ y $\eta_\sigma rb_\sigma=\eta_\tau b_\tau$. Este criterio vale para matrices arbitrarias.

- **Estado:** Probado
- **Enunciado en Lean:** [`Cuadraticas.ActualizacionesCuadraticas`](LeanGaia/Enunciados/Dynamics/ActualizacionesCuadraticas.lean)
- **Prueba en Lean:** [`Cuadraticas.actualizacionesCuadraticas`](LeanGaia/Pruebas/Dynamics/ActualizacionesCuadraticas.lean)
- **En el paper:** [`paper/resultados/T6.tex`](paper/resultados/T6.tex)
- **Fuente:** Informe, §6 y §7 T6
- **Mathlib:** `Matrix.toQuadraticMap'`, `Matrix.mulVec` y `Matrix.ext_of_mulVec_single`.
- **Depende de:** T3
- **Issue:** [#29](https://github.com/Mainredd/lean-gaia/issues/29)

### ✅ Q10.1. La regla delta es la retropropagación de una capa lineal

Sea $e(x, y) = (x - y)^2/2$ el error cuadrático y $\varepsilon \in \mathbb R$. Para la capa lineal $\mathbb R^n \to \mathbb R^m$ de `Para` (parámetros $W \in \mathbb R^{m \times n}$, codificados en $\mathbb R^{mn}$; implementación $I(W, a) = W a$), el aprendiz $L_{\varepsilon,e}$ de la retropropagación de A5 es equivalente, en `Learn`, al aprendiz de la regla delta de Widrow–Hoff: parámetros $\mathbb R^{m \times n}$, $I(W, a) = W a$, $U(W, a, b) = W - \varepsilon\,(W a - b)\,a^{\top}$ y $r(W, a, b) = a - W^{\top}(W a - b)$. Es decir, con error cuadrático la retropropagación de Fong–Spivak–Tuyéras en una capa lineal es exactamente la regla LMS, y su pedido es el objetivo retropropagado.

- **Estado:** Probado
- **Enunciado en Lean:** [`ReglaDelta.ReglaDeltaEsRetropropagacion`](LeanGaia/Enunciados/Dynamics/ReglaDelta.lean)
- **Prueba en Lean:** [`ReglaDelta.reglaDeltaEsRetropropagacion`](LeanGaia/Pruebas/Dynamics/ReglaDelta.lean)
- **En el paper:** [`paper/resultados/Q10.1.tex`](paper/resultados/Q10.1.tex)
- **Fuente:** Fong–Spivak–Tuyéras, Teor. III.2, Ej. III.4 (error cuadrático) y Ej. V.3 (multiplicación escalar). Widrow y Hoff, Adaptive Switching Circuits (1960), para la actualización LMS. Informe §5.4 y GAIA, pp. 7–8. La formulación matricial incluye el pedido y la identificación de parámetros.
- **Mathlib:** `gradient` (`∇`) en `EuclideanSpace`, `Matrix.mulVec`, `Matrix.vecMulVec`, `Matrix.transpose`, `finProdFinEquiv` para codificar $\mathbb R^{m \times n}$ en $\mathbb R^{mn}$. `Aprendiz`, `Aprendiz.Equivalentes`, `ParaMor` y `retropropagacion` están en `LeanGaia.Retropropagacion` (A5): reusarlos.
- **Depende de:** A5
- **Issue:** [#99](https://github.com/Mainredd/lean-gaia/issues/99)

### ✅ Q10.2. El horn interno de dos capas lineales

En la descripción del nervio de `Learn` por representantes módulo equivalencia, el horn interno $\Lambda^2_1$ con aristas $f : \mathbb R^n \to \mathbb R^m$ y $g : \mathbb R^m \to \mathbb R^l$ se llena, de forma única a menos de equivalencia, con la composición $f \cdot g$. Sean $f$ y $g$ los aprendices de la regla delta de Q10.1 con la misma tasa $\varepsilon$. (1) $f \cdot g$ tiene parámetros $(W_1, W_2)$, implementación $W_2 W_1 a$, actualización $U((W_1, W_2), a, c) = (W_1 - \varepsilon\, W_2^{\top} \delta\, a^{\top},\ W_2 - \varepsilon\, \delta\, (W_1 a)^{\top})$ con $\delta = W_2 W_1 a - c$, y pedido $r((W_1, W_2), a, c) = a - W_1^{\top} W_2^{\top} \delta$: es el paso de descenso por gradiente de $\tfrac12 \lVert W_2 W_1 a - c \rVert^2$ en $(W_1, W_2)$, la retropropagación clásica de una red lineal de dos capas. La identificación canónica que parte las coordenadas euclídeas y las reordena en $(W_1,W_2)$ es biyectiva y respeta $I,U,r$ punto a punto. (2) El filler no es la regla delta del producto: hay $\varepsilon$, $W_1$, $W_2$, $a$, $c$ (con $n = m = l = 1$) para los que $W_2' W_1' \neq W_2 W_1 - \varepsilon\, \delta\, a^{\top}$, donde $(W_1', W_2') = U((W_1, W_2), a, c)$.

- **Estado:** Probado
- **Enunciado en Lean:** [`HornInternoLineal.HornInternoDosCapasLinealesEnCoordenadas`](LeanGaia/Enunciados/Simplicial/HornInternoLineal.lean)
- **Prueba en Lean:** [`HornInternoLineal.hornInternoDosCapasLinealesEnCoordenadas`](LeanGaia/Pruebas/Simplicial/HornInternoLineal.lean)
- **En el paper:** [`paper/resultados/Q10.2.tex`](paper/resultados/Q10.2.tex)
- **Fuente:** GAIA (Mahadevan 2024), p. 7 («if f : A → B and g : B → C are two functions to be learned from a database of samples, their framework works out the updates to the composition g ∘ f»); Informe §5.4. Reconstrucción propia: la dinámica de redes lineales profundas (Saxe, McClelland y Ganguli 2014)
- **Mathlib:** `Matrix.mulVec`, `Matrix.vecMulVec`, `Matrix.transpose`. Nervios: `CategoryTheory.nerve`, `SSet.horn` y `CategoryTheory.Nerve.quasicategory` (los horns internos del nervio de una categoría se llenan), pero `Learn` no es una categoría de Mathlib: el horn se expresa sobre representantes, con `Aprendiz.comp` de A5. El aprendiz de la regla delta sale de Q10.1.
- **Depende de:** Q10.1
- **Issue:** [#100](https://github.com/Mainredd/lean-gaia/issues/100)

## 4. Existencia, convergencia y estabilidad

Límites, puntos fijos y compatibilidad aproximada.

### ✅ T5. Dinámicas sobre límites

Sea $D : J \to \mathrm{Coalg}(F)$. Si el diagrama subyacente tiene límite en $\mathcal C$ y $F$ lo preserva, el límite admite una estructura de coálgebra compatible con las proyecciones.

- **Estado:** Probado
- **Enunciado en Lean:** [`Limites.DinamicasSobreLimites`](LeanGaia/Enunciados/Gluing/DinamicasSobreLimites.lean)
- **Prueba en Lean:** [`Limites.dinamicasSobreLimites`](LeanGaia/Pruebas/Gluing/DinamicasSobreLimites.lean)
- **En el paper:** [`paper/resultados/T5.tex`](paper/resultados/T5.tex)
- **Fuente:** Informe, §7 T5
- **Mathlib:** No está (hay límites para coálgebras de comónadas, otro objeto).
- **Depende de:** T1
- **Issue:** [#32](https://github.com/Mainredd/lean-gaia/issues/32)

### ✅ T7. Convergencia compatible

Si cada $P_\sigma$ es métrico completo no vacío, cada $T_\sigma$ es una contracción y $r_{\sigma,\tau} T_\sigma = T_\tau r_{\sigma,\tau}$, los puntos fijos de Banach cumplen $r_{\sigma,\tau}(p^*_\sigma) = p^*_\tau$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Convergencia.ConvergenciaCompatible`](LeanGaia/Enunciados/Dynamics/ConvergenciaCompatible.lean)
- **Prueba en Lean:** [`Convergencia.convergenciaCompatible`](LeanGaia/Pruebas/Dynamics/ConvergenciaCompatible.lean)
- **En el paper:** [`paper/resultados/T7.tex`](paper/resultados/T7.tex)
- **Fuente:** Informe, §7 T7
- **Mathlib:** Casi: `ContractingWith.fixedPoint`, `fixedPoint_unique`.
- **Depende de:** T4
- **Issue:** [#30](https://github.com/Mainredd/lean-gaia/issues/30)

### ✅ T8. Estabilidad ante incompatibilidad aproximada

Si $d_Y(r T_X x, T_Y r x) \le \varepsilon$ para todo $x \in X$ y $T_Y$ es contracción de constante $q<1$, entonces $d_Y(r T_X^n x, T_Y^n r x) \le \varepsilon\,\frac{1-q^n}{1-q}$; con puntos fijos, $d_Y(r(x^*), y^*) \le \frac{\varepsilon}{1-q}$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Estabilidad.EstabilidadAproximada`](LeanGaia/Enunciados/Dynamics/EstabilidadAproximada.lean)
- **Prueba en Lean:** [`Estabilidad.estabilidadAproximada`](LeanGaia/Pruebas/Dynamics/EstabilidadAproximada.lean)
- **En el paper:** [`paper/resultados/T8.tex`](paper/resultados/T8.tex)
- **Fuente:** Informe, §7 T8 (prioridad muy alta)
- **Mathlib:** Cercano: `ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`.
- **Depende de:** T7
- **Issue:** [#31](https://github.com/Mainredd/lean-gaia/issues/31)

### ✅ Q15.1. El funtor de aprendices preserva pullbacks

Sea $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$ el endofuntor de tipos de Q1.1 (`funtorAprendiz A B`). (1) $F_{A,B}$ preserva pullbacks: para todo cospan $X_1 \to X_{12} \leftarrow X_2$ de tipos, la imagen por $F_{A,B}$ del pullback es un pullback (en Mathlib, `PreservesLimitsOfShape WalkingCospan`). (2) $F_{A,B}$ preserva el objeto terminal si y sólo si $A$ es vacío o $A$ y $B$ tienen exactamente un elemento cada uno. (3) Si $A$ y $B$ no son vacíos y alguno de los dos tiene al menos dos elementos, $F_{A,B}$ tampoco preserva productos binarios (ya falla con dos copias del terminal). (4) Si $A$ o $B$ es vacío, o si ambos tienen un único elemento, $F_{A,B}$ preserva todos los productos binarios. Así, T5 se aplica a todo pullback de aprendices. En el régimen no vacío con algún tipo no trivial, la preservación falla ya para $1\times1$ y T5 no garantiza un producto sobre el producto de parámetros de dos aprendices cualesquiera. El tensor de `Learn` de A5 es otra construcción.

- **Estado:** Probado
- **Enunciado en Lean:** [`PreservacionFuntorAprendiz.FuntorAprendizPreservaPullbacks`](LeanGaia/Enunciados/Gluing/PreservacionFuntorAprendiz.lean)
- **Prueba en Lean:** [`PreservacionFuntorAprendiz.funtorAprendizPreservaPullbacks`](LeanGaia/Pruebas/Gluing/PreservacionFuntorAprendiz.lean)
- **En el paper:** [`paper/resultados/Q15.1.tex`](paper/resultados/Q15.1.tex)
- **Fuente:** Informe §5.6 («Si el endofuntor $F$ preserva el pullback correspondiente, se puede construir una estructura coalgebraica sobre $P$ compatible con las proyecciones»; «identificar cuándo las hipótesis son razonables») y §5.1 (el endofuntor $F_{A,B}$). Reconstrucción propia: la verificación para $F_{A,B}$ y el criterio para el terminal
- **Mathlib:** `funtorAprendiz` (Q1.1), `Limits.PreservesLimitsOfShape`, `Limits.WalkingCospan`, `Limits.Types.pullbackLimitCone`, `Limits.Types.PullbackObj`, `CategoryTheory.prod_preservesConnectedLimits` (producto por un objeto fijo y límites conexos), `Limits.PreservesLimit`, `Limits.IsTerminal`. No está la preservación para este funtor.
- **Depende de:** Q1.1
- **Issue:** [#133](https://github.com/Mainredd/lean-gaia/issues/133)

### ✅ Q15.2. Ensamblaje de aprendices por pullback

Sean $L_1$, $L_2$, $L_{12}$ aprendices $A \to B$ (A5) y $f_1 : P_1 \to P_{12}$, $f_2 : P_2 \to P_{12}$ funciones que preservan $I$, $U$ y $r$ (morfismos de coálgebras de $F_{A,B}$, Q1.1). Sea $P = \{(p_1, p_2) : f_1(p_1) = f_2(p_2)\}$. (1) Hay un único aprendiz con espacio de parámetros $P$ para el que las dos proyecciones preservan $I$, $U$ y $r$; es el que actualiza por componentes: $I((p_1,p_2), a) = I_1(p_1, a)$, $U((p_1,p_2), a, b) = (U_1(p_1,a,b), U_2(p_2,a,b))$ (que queda en $P$) y $r((p_1,p_2), a, b) = r_1(p_1,a,b)$. (2) Las interfaces de los módulos coinciden sobre $P$: $I_1(p_1, a) = I_2(p_2, a)$ y $r_1(p_1,a,b) = r_2(p_2,a,b)$ para todo $(p_1,p_2) \in P$. (3) Es el pullback de aprendices: para todo aprendiz $L$ y funciones $g_1 : L.P \to P_1$, $g_2 : L.P \to P_2$ que preservan $I$, $U$ y $r$ con $f_1 \circ g_1 = f_2 \circ g_2$, hay una única $h : L.P \to P$ que preserva $I$, $U$ y $r$ con $\pi_1 \circ h = g_1$ y $\pi_2 \circ h = g_2$. Interpretación: es T5 hecho explícito para aprendices; (2) muestra la limitación de usar un solo $F_{A,B}$: sólo se ensamblan módulos que, sobre los estados compatibles, implementan la misma función y piden lo mismo.

- **Estado:** Probado
- **Enunciado en Lean:** [`EnsamblajeAprendices.EnsamblajeDeAprendicesPorPullback`](LeanGaia/Enunciados/Gluing/EnsamblajeAprendices.lean)
- **Prueba en Lean:** [`EnsamblajeAprendices.ensamblajeDeAprendicesPorPullback`](LeanGaia/Pruebas/Gluing/EnsamblajeAprendices.lean)
- **En el paper:** [`paper/resultados/Q15.2.tex`](paper/resultados/Q15.2.tex)
- **Fuente:** Informe §5.6 («Consideremos un diagrama de coalgebras $P_1 \to P_{12} \leftarrow P_2$. Un posible espacio de estados global es el pullback $P = P_1 \times_{P_{12}} P_2$»; «aplicarlo a la composición de módulos de aprendizaje»). Fong–Spivak–Tuyéras, *Backprop as Functor*, Def. II.1. Reconstrucción propia: la descripción explícita y el punto (2)
- **Mathlib:** `Aprendiz` (A5), `funtorAprendiz`, `estructuraDe`, `coalgebraDe` (Q1.1), `DinamicasSobreLimites` (T5) para el caso general, `Limits.Types.PullbackObj`. No está el ensamblaje de aprendices.
- **Depende de:** Q1.1, T5
- **Issue:** [#134](https://github.com/Mainredd/lean-gaia/issues/134)

### ✅ Q15.3. Sin preservación, el ensamblaje puede perder la unicidad

Sea $F = \mathrm{Sym}^2$ el endofuntor de tipos de pares no ordenados ($X \mapsto \mathrm{Sym2}\,X$, con `Sym2.map` en funciones). Sean $X_1 = X_2 = \mathrm{Bool}$ con la dinámica constante $c(x) = \{\mathrm{false}, \mathrm{true}\}$, $X_{12} = \mathrm{Unit}$ con su única dinámica y $X_i \to X_{12}$ las funciones constantes (morfismos de coálgebras), cuyo pullback en tipos es $P = \mathrm{Bool} \times \mathrm{Bool}$. (1) $F$ no preserva ese pullback. (2) Hay dos estructuras distintas $c, c' : P \to \mathrm{Sym}^2 P$ compatibles con las dos proyecciones: $c(p) = \{(\mathrm{f},\mathrm{f}), (\mathrm{t},\mathrm{t})\}$ y $c'(p) = \{(\mathrm{f},\mathrm{t}), (\mathrm{t},\mathrm{f})\}$. (3) Con ninguna estructura compatible $(P, c)$ es un límite del cospan en $\mathrm{Coalg}(\mathrm{Sym}^2)$ en el sentido del punto 2 de T5: para cada estructura compatible hay un cono sin morfismo mediador. En este ejemplo los dos emparejamientos de sucesores tienen las mismas proyecciones. La falta de preservación puede romper tanto la unicidad de la estructura como la propiedad universal.

- **Estado:** Probado
- **Enunciado en Lean:** [`EnsamblajeSym2.EnsamblajeNoUnicoSinPreservacion`](LeanGaia/Enunciados/Gluing/EnsamblajeSym2.lean)
- **Prueba en Lean:** [`EnsamblajeSym2.ensamblajeNoUnicoSinPreservacion`](LeanGaia/Pruebas/Gluing/EnsamblajeSym2.lean)
- **En el paper:** [`paper/resultados/Q15.3.tex`](paper/resultados/Q15.3.tex)
- **Fuente:** Informe §5.6 («Si el endofuntor $F$ preserva el pullback correspondiente […]»; «identificar cuándo las hipótesis son razonables»). Reconstrucción propia: el contraejemplo con $\mathrm{Sym}^2$
- **Mathlib:** `Sym2`, `Sym2.map`, `Sym2.map_mk`, `Sym2.eq_iff`, `Endofunctor.Coalgebra`, `Limits.PreservesLimit`, `Limits.Types.pullbackLimitCone`; `DinamicasSobreLimites` (T5). Mathlib no empaqueta `Sym2` como funtor `Type ⥤ Type`: se arma con `Sym2.map` (`Sym2.map_id`, `Sym2.map_comp`).
- **Depende de:** T1, T5
- **Issue:** [#135](https://github.com/Mainredd/lean-gaia/issues/135)

### ✅ Q16.1. Una familia compatible por pares es un estado global

Sea $K$ un complejo simplicial abstracto con vértices en $V$ (una familia de subconjuntos finitos no vacíos de $V$, cerrada por subconjuntos no vacíos), $\mathcal K$ su poset de caras, ordenado por inclusión y visto como categoría, y $\mathcal K_{\le 1}$ el subposet de los vértices y las aristas (las caras de a lo sumo dos elementos). Un diagrama de módulos e interfaces sobre $K$ es un funtor $D : \mathcal K \to C$: un módulo $D_{\{v\}}$ por vértice, una interfaz $D_\sigma$ por cada cara de dimensión $\ge 1$ y un morfismo $D_\sigma \to D_\tau$ por cada inclusión $\sigma \subseteq \tau$; para una sola arista es el cospan $P_1 \to P_{12} \leftarrow P_2$ del informe. (1) La inclusión $\iota : \mathcal K_{\le 1} \to \mathcal K$ es un funtor inicial: para toda cara $\tau$, la categoría de los vértices y aristas contenidos en $\tau$ es conexa. (2) En consecuencia, para toda categoría $C$ (en particular $\mathrm{Coalg}(F)$) y todo $D : \mathcal K \to C$, un cono sobre $D$ es límite si y sólo si su restricción a $\mathcal K_{\le 1}$ es límite de $D \circ \iota$, y $D$ tiene límite si y sólo si lo tiene $D \circ \iota$. (3) En tipos: para $D : \mathcal K \to \mathrm{Type}$, restringir a los vértices es una biyección entre las secciones de $D$ (familias $(p_\sigma)_{\sigma \in K}$ con $D(\sigma \subseteq \tau)(p_\sigma) = p_\tau$ para toda inclusión) y las familias $(p_v)$, indexadas por los vértices de $K$, compatibles por pares: $D(\{v\} \subseteq \{v,w\})(p_v) = D(\{w\} \subseteq \{v,w\})(p_w)$ para toda arista $\{v,w\}$ de $K$. Interpretación: para una familia de estados, uno por módulo, ser compatible por pares ya es ser compatible globalmente; las interfaces de dimensión $\ge 2$ no agregan condiciones y el espacio de estados global depende sólo de los módulos y de las interfaces por pares. Lo que la compatibilidad por pares no garantiza es que tal familia exista (Q16.2, Q16.3).

- **Estado:** Probado
- **Enunciado en Lean:** [`CompatibilidadPorPares.FamiliaCompatiblePorParesEsEstadoGlobal`](LeanGaia/Enunciados/Gluing/CompatibilidadPorPares.lean)
- **Prueba en Lean:** [`CompatibilidadPorPares.familiaCompatiblePorParesEsEstadoGlobal`](LeanGaia/Pruebas/Gluing/CompatibilidadPorPares.lean)
- **En el paper:** [`paper/resultados/Q16.1.tex`](paper/resultados/Q16.1.tex)
- **Fuente:** Informe §5.6 («¿La compatibilidad por pares es suficiente para la compatibilidad global?»; «¿Qué obstrucciones aparecen en dimensiones superiores?»). Reconstrucción propia: el enunciado y la reducción al 1-esqueleto. El criterio de funtor inicial por comas conexas es el dual de Mac Lane, *Categories for the Working Mathematician*, IX.3 (funtores finales)
- **Mathlib:** `PreAbstractSimplicialComplex` y `AbstractSimplicialComplex` (`Mathlib.AlgebraicTopology.SimplicialComplex.Basic`; las caras son `Finset`), `Functor.Initial` (comas `CostructuredArrow` conexas), `Functor.Initial.isLimitWhiskerEquiv`, `Functor.Initial.hasLimit_of_comp`, `Functor.Initial.comp_hasLimit`, `Functor.sections`, `Monotone.functor`, `IsConnected`. No están el poset de caras como categoría ni este resultado.
- **Issue:** [#149](https://github.com/Mainredd/lean-gaia/issues/149)

### ✅ Q16.4. Preservar pullbacks alcanza para ensamblar diagramas conexos finitos

Sea $C$ una categoría con objeto terminal y pullbacks, y $F : C \to C$ un endofuntor que preserva todos los pullbacks de $C$. (1) $F$ preserva el límite de todo diagrama $J \to C$ con $J$ finita y conexa; en particular preserva igualadores y el límite de cualquier ciclo finito de módulos e interfaces. No se pide que $F$ preserve el objeto terminal. (2) En consecuencia, para toda $J$ finita y conexa y todo diagrama $D : J \to \mathrm{Coalg}(F)$, $D$ tiene límite en $\mathrm{Coalg}(F)$ y el olvido $U : \mathrm{Coalg}(F) \to C$ lo preserva: el límite en $C$ de los estados tiene una única estructura de coálgebra compatible con las proyecciones, y con ella es el límite de $D$ (la conclusión de T5, sin suponer que $F$ preserva ese límite). Por Q15.1 el resultado se aplica a $F_{A,B}$. Aun cuando un ciclo impida la existencia de estados globales, el límite lleva la dinámica descrita. La conexidad importa, porque para $A,B$ no vacíos con alguno no trivial este funtor falla ya en $1\times1$.

- **Estado:** Probado
- **Enunciado en Lean:** [`LimitesConexos.PullbacksAlcanzanParaLimitesConexosFinitos`](LeanGaia/Enunciados/Gluing/LimitesConexosFinitos.lean)
- **Prueba en Lean:** [`LimitesConexos.pullbacksAlcanzanParaLimitesConexosFinitos`](LeanGaia/Pruebas/Gluing/LimitesConexosFinitos.lean)
- **En el paper:** [`paper/resultados/Q16.4.tex`](paper/resultados/Q16.4.tex)
- **Fuente:** Informe §5.6 («Si el endofuntor $F$ preserva el pullback correspondiente, se puede construir una estructura coalgebraica sobre $P$ compatible con las proyecciones»; «¿La compatibilidad por pares es suficiente para la compatibilidad global?») y §7 T5. El hecho (1) es conocido (folklore: en una categoría con objeto terminal, preservar pullbacks equivale a preservar límites conexos finitos). Reconstrucción propia: la prueba por la categoría rebanada sobre $F(1)$ y la aplicación a coálgebras. Contexto: Paré, *Simply connected limits* (Canad. J. Math. 42, 1990); Carboni y Johnstone, *Connected limits, familial representability and Artin glueing* (Math. Structures Comput. Sci. 5, 1995)
- **Mathlib:** `Limits.preservesFiniteLimits_of_preservesTerminal_and_pullbacks` (preservar terminal y pullbacks da todos los límites finitos), `Over.lift` (factorización por la rebanada sobre $F(1)$), `Over.preservesLimitsOfShape_forget_of_isConnected` y `Over.createsLimitsOfShapeForgetOfIsConnected` (el olvido de una rebanada preserva y crea límites conexos), `IsConnected`, `FinCategory`, `PreservesLimitsOfShape`, `WalkingCospan`. `DinamicasSobreLimites` (T5) da el paso (2). No está el enunciado «preservar pullbacks implica preservar límites conexos finitos».
- **Depende de:** T5
- **Issue:** [#152](https://github.com/Mainredd/lean-gaia/issues/152)

## 5. Obstrucciones y homotopía

Qué restricciones introduce la estructura superior.

### ✅ T9. Obstrucciones al levantamiento

Contraejemplo explícito: un problema de levantamiento con solución en la categoría subyacente pero sin solución en la categoría de coálgebras.

- **Estado:** Probado
- **Enunciado en Lean:** [`Levantamiento.ObstruccionAlLevantamiento`](LeanGaia/Enunciados/Lifting/ObstruccionLevantamiento.lean)
- **Prueba en Lean:** [`Levantamiento.obstruccionAlLevantamiento`](LeanGaia/Pruebas/Lifting/ObstruccionLevantamiento.lean)
- **En el paper:** [`paper/resultados/T9.tex`](paper/resultados/T9.tex)
- **Fuente:** Informe, §7 T9 (prioridad muy alta)
- **Mathlib:** Hay `SSet.horn`, `SSet.stdSimplex`, `Endofunctor.Coalgebra` y `CommSq.HasLift`; el contraejemplo no.
- **Depende de:** T2
- **Issue:** [#38](https://github.com/Mainredd/lean-gaia/issues/38)

### 💬 T10. Invariancia homotópica

Definir una equivalencia entre arquitecturas coalgebraicas simpliciales y estudiar qué propiedades dinámicas son invariantes. El informe lo deja para una segunda etapa: faltan decisiones matemáticas.

- **Estado:** Enunciado en discusión
- **Enunciado en Lean:** —
- **Prueba en Lean:** —
- **Fuente:** Informe, §7 T10
- **Mathlib:** Sin relevar.
- **Depende de:** T2
- **Issue:** [#40](https://github.com/Mainredd/lean-gaia/issues/40)

### ✅ Q10.3. Horns externos de `Learn`: inversas a izquierda

Llenar en el nervio de `Learn` el horn externo $\Lambda^2_0$ con aristas $f : A \to B$ y $h : A \to C$ es hallar $g : B \to C$ con $f \cdot g \simeq h$. (1) Para un aprendiz $f = (P, I, U, r) : A \to B$, existe $g : B \to A$ con $f \cdot g \simeq \mathrm{id}_A$ (el horn $\Lambda^2_0$ con $h = \mathrm{id}_A$ se llena) si y sólo si $P$ tiene exactamente un elemento $p_0$, $I(p_0, -) : A \to B$ es inyectiva, $r(p_0, a, -) : B \to A$ es sobreyectiva para todo $a$, y $A$ no es vacío o $B$ es vacío. (2) $f$ tiene inversa a izquierda si y sólo si todo horn $\Lambda^2_0$ con primera arista $f$ se llena: para todo $C$ y todo $h : A \to C$ hay $g$ con $f \cdot g \simeq h$. (3) El horn con $h=\mathrm{id}_A$ puede quedar obstruido. En particular, para todo $\varepsilon$, todo $e$ y todo $F : \mathbb R^n \to \mathbb R^m$ de `Para` con al menos un parámetro, ningún $g$ cumple $L_{\varepsilon,e}(F) \cdot g \simeq \mathrm{id}$. Por tanto falla el relleno de todos los horns externos con esa primera arista. El enunciado formal expresa la obstrucción sobre representantes.

- **Estado:** Probado
- **Enunciado en Lean:** [`HornsExternos.HornsExternosInversasIzquierda`](LeanGaia/Enunciados/Simplicial/HornsExternosInversas.lean)
- **Prueba en Lean:** [`HornsExternos.hornsExternosInversasIzquierda`](LeanGaia/Pruebas/Simplicial/HornsExternosInversas.lean)
- **En el paper:** [`paper/resultados/Q10.3.tex`](paper/resultados/Q10.3.tex)
- **Fuente:** GAIA (Mahadevan 2024), pp. 7–8 y 28 («filling the outer horn $\Lambda^2_0$ when the morphism between {0} and {1} is f and that between {0} and {2} is the identity 1 is tantamount to finding the left inverse of f up to homotopy»); Informe §5.4 (horns internos y externos). Reconstrucción propia: en `Learn`, una categoría ordinaria, la inversa es estricta, a menos de la equivalencia de aprendices
- **Mathlib:** `Function.Injective`, `Function.Surjective`, `Function.invFun`. `Aprendiz`, `Aprendiz.comp`, `Aprendiz.id`, `Aprendiz.Equivalentes`, `retropropagacion` y las leyes de categoría (`LearnMonoidalSimetrica`) están en A5. Mathlib no tiene `Learn`; `SSet.KanComplex` y `SSet.horn` dan el vocabulario.
- **Depende de:** A5
- **Issue:** [#101](https://github.com/Mainredd/lean-gaia/issues/101)

### ✅ Q10.4. Isomorfismos de `Learn` y horns externos con solución única

(1) Un aprendiz $f = (P, I, U, r) : A \to B$ es un isomorfismo de `Learn` (hay $g$ con $f \cdot g \simeq \mathrm{id}_A$ y $g \cdot f \simeq \mathrm{id}_B$) si y sólo si $P$ tiene exactamente un elemento $p_0$, $I(p_0, -)$ es biyectiva y $r(p_0, a, -) : B \to A$ es biyectiva para todo $a \in A$. (2) Hay isomorfismos de `Learn` que no son aprendices de una biyección: el aprendiz sin parámetros $\mathrm{Bool} \to \mathrm{Bool}$ con $I = \mathrm{id}$ y $r(a, b) = \neg b$ es un isomorfismo y no es equivalente a ningún `deBiyeccion e`. (3) $f$ es un isomorfismo si y sólo si todo horn $\Lambda^2_0$ con primera arista $f$ se llena de forma única: para todo $C$ y todo $h : A \to C$ hay $g$ con $f \cdot g \simeq h$, y dos cualesquiera de esos $g$ son equivalentes. Es la versión precisa de la observación de GAIA de que, si $f$ es invertible, el horn externo se reduce a uno interno.

- **Estado:** Probado
- **Enunciado en Lean:** [`Isomorfismos.IsomorfismosLearn`](LeanGaia/Enunciados/Simplicial/IsomorfismosLearn.lean)
- **Prueba en Lean:** [`Isomorfismos.isomorfismosLearn`](LeanGaia/Pruebas/Simplicial/IsomorfismosLearn.lean)
- **En el paper:** [`paper/resultados/Q10.4.tex`](paper/resultados/Q10.4.tex)
- **Fuente:** GAIA (Mahadevan 2024), pp. 7–8 y 28 («we can solve the outer horn problem … by assuming that the morphism f : [0] → [1] has an inverse f⁻¹ : [1] → [0], and hence turn the outer horn into an inner horn problem»; el diagrama de los horns está en la p. 7); Informe §5.4 (distingue existencia y unicidad de fillers en general, sin mencionar `Learn`). Reconstrucción propia: la especialización al nervio ordinario de `Learn`, la caracterización de sus isomorfismos, el ejemplo y el criterio de relleno único
- **Mathlib:** `Function.Bijective`, `Equiv.ofBijective`. `Aprendiz`, `Aprendiz.comp`, `Aprendiz.id`, `deBiyeccion`, `Aprendiz.Equivalentes` y las leyes de categoría (`LearnMonoidalSimetrica`) están en A5. Mathlib no tiene `Learn`.
- **Depende de:** A5
- **Issue:** [#102](https://github.com/Mainredd/lean-gaia/issues/102)

### ✅ Q13.1. La unicidad hace compatible el levantamiento

Sean $F : C \to C$ un endofuntor, $U : \mathrm{Coalg}(F) \to C$ el olvido y, en $\mathrm{Coalg}(F)$, morfismos $i : A \to B$, $p : X \to Y$ y un cuadrado conmutativo $u : A \to X$, $v : B \to Y$ con $u \cdot p = i \cdot v$ (composición en orden diagramático, como `≫`). Supongamos que $U i$ tiene levantamientos *a lo sumo únicos* contra $F(U p)$: si $m, m' : UB \to F(UX)$ cumplen $Ui \cdot m = Ui \cdot m'$ y $m \cdot F(Up) = m' \cdot F(Up)$, entonces $m = m'$. (1) Todo levantamiento subyacente $\ell : UB \to UX$ ($Ui \cdot \ell = Uu$, $\ell \cdot Up = Uv$) es un morfismo de coálgebras: $c_B \cdot F(\ell) = \ell \cdot c_X$. En particular el cuadrado tiene levantamiento en $\mathrm{Coalg}(F)$ si y sólo si su imagen por $U$ lo tiene. (2) Si además $Ui$ tiene levantamientos únicos contra $Up$ (existencia y unicidad), entonces todo cuadrado de $i$ contra $p$ en $\mathrm{Coalg}(F)$ tiene un único levantamiento de coálgebras. (3) Para $F = \mathrm{id}_C$ basta que $Ui$ tenga levantamientos únicos contra $Up$: la ortogonalidad en $C$ implica la ortogonalidad en $\mathrm{Coalg}(\mathrm{id}_C)$.

- **Estado:** Probado
- **Enunciado en Lean:** [`LevantamientosUnicos.UnicidadHaceCompatibleElLevantamiento`](LeanGaia/Enunciados/Lifting/UnicidadLevantamiento.lean)
- **Prueba en Lean:** [`LevantamientosUnicos.unicidadHaceCompatibleElLevantamiento`](LeanGaia/Pruebas/Lifting/UnicidadLevantamiento.lean)
- **En el paper:** [`paper/resultados/Q13.1.tex`](paper/resultados/Q13.1.tex)
- **Fuente:** Informe §5.5 («¿Cuándo un filler de los conjuntos simpliciales subyacentes se levanta a un filler que también preserve la estructura coalgebraica? […] debe verificarse adicionalmente $c_B \circ \ell = F(\ell) \circ c_A$»; «condiciones sobre $F$, los morfismos y las coalgebras que garanticen existencia, unicidad o computabilidad»). Reconstrucción propia: la condición suficiente por unicidad. T9 muestra que sin unicidad la conclusión falla
- **Mathlib:** `Endofunctor.Coalgebra`, `Coalgebra.forget`, `Coalgebra.Hom` (campo `h`), `CommSq`, `CommSq.HasLift`, `CommSq.LiftStruct`, `HasLiftingProperty`. No está el resultado de transferencia de levantamientos únicos a coálgebras. T1 da la categoría de coálgebras.
- **Depende de:** T1
- **Issue:** [#120](https://github.com/Mainredd/lean-gaia/issues/120)

### ✅ Q13.2. Horns internos de nervios con dinámica

Con $F = \mathrm{id}$ sobre $\mathrm{SSet}$ (un sistema dinámico es un conjunto simplicial con un endomorfismo, como en T9). (1) Sean $X$ e $Y$ conjuntos simpliciales de Segal estrictos (por ejemplo nervios de categorías), con dinámicas $t_X$, $t_Y$, y $p : (X, t_X) \to (Y, t_Y)$ un morfismo de coálgebras. Para todo horn interno $\Lambda^n_k \subseteq \Delta^n$ ($0 < k < n$) con dinámicas $a$, $b$ que hacen de la inclusión $i$ un morfismo de coálgebras, todo cuadrado conmutativo de $i$ contra $p$ en $\mathrm{Coalg}(\mathrm{id})$ tiene un único levantamiento de coálgebras $(\Delta^n, b) \to (X, t_X)$, y es el filler simplicial. (2) La condición «interno» no se puede quitar, aun con nervios: hay una categoría $D$, un endofuntor de $D$ cuyo nervio da la dinámica $t$ de $N(D)$ y dinámicas $a$, $b$ sobre $\Lambda^2_0 \subseteq \Delta^2$ tales que un morfismo de coálgebras $(\Lambda^2_0, a) \to (N(D), t)$ se extiende a $\Delta^2$ como morfismo simplicial pero no como morfismo de coálgebras (con $Y = \Delta^0$). Para $F=\mathrm{id}$ y bases de Segal estrictas, la obstrucción al relleno compatible puede aparecer en horns externos y queda excluida para los internos.

- **Estado:** Probado
- **Enunciado en Lean:** [`HornsInternosNervios.HornsInternosDeNerviosConDinamica`](LeanGaia/Enunciados/Simplicial/HornsInternosNervios.lean)
- **Prueba en Lean:** [`HornsInternosNervios.hornsInternosDeNerviosConDinamica`](LeanGaia/Pruebas/Simplicial/HornsInternosNervios.lean)
- **En el paper:** [`paper/resultados/Q13.2.tex`](paper/resultados/Q13.2.tex)
- **Fuente:** Informe §5.4 («el nervio de una categoría ordinaria tiene fillers únicos para horns internos»; «un contraejemplo en el que exista un filler simplicial, pero no un filler compatible con la dinámica») y §5.5; GAIA (Mahadevan 2024), p. 7. Reconstrucción propia: la aplicación de Q13.1 a los nervios. Testigo posible de (2): $D$ con objetos $0, 1, 2$, flechas $f : 0 \to 1$, $h : 0 \to 2$ y $g_1, g_2 : 1 \to 2$ con $g_1 f = g_2 f = h$; el endofuntor intercambia $g_1$ y $g_2$; $a$ y $b$ son identidades
- **Mathlib:** `SSet.StrictSegal`, `SSet.IsStrictSegal`, `spine_injective`, `nerve`, `Nerve.strictSegal` (el nervio es de Segal estricto), `SSet.StrictSegal.quasicategory` (existencia de fillers internos; la unicidad sale de `spine_injective`), `SSet.horn`, `SSet.stdSimplex`, `Endofunctor.Coalgebra`. Q13.1 da el paso de unicidad a compatibilidad; T9 es el contraejemplo con un horn de dimensión 0.
- **Depende de:** Q13.1
- **Issue:** [#121](https://github.com/Mainredd/lean-gaia/issues/121)

### ✅ Q13.3. Coálgebras de trayectorias: levantar sin obstrucción

Sea $C$ una categoría con productos indexados por $\mathbb N$ y $F = \mathrm{id}_C$. Para $Z$ en $C$, la coálgebra colibre de trayectorias es $R(Z) = (\prod_{n \in \mathbb N} Z, \mathrm{desplazamiento})$, con $(z_0, z_1, \dots) \mapsto (z_1, z_2, \dots)$. (1) $R$ es un funtor $C \to \mathrm{Coalg}(\mathrm{id}_C)$ adjunto a derecha del olvido $U$: un morfismo de coálgebras $(A, a) \to R(Z)$ es lo mismo que un morfismo $A \to Z$ (la trayectoria $n \mapsto a^n \cdot h$, en orden diagramático). (2) Para todo morfismo de coálgebras $i$ y todo $q : Z \to W$ en $C$, $i$ tiene la propiedad de levantamiento a izquierda contra $R(q)$ en $\mathrm{Coalg}(\mathrm{id}_C)$ si y sólo si $Ui$ la tiene contra $q$ en $C$. (3) En $\mathrm{SSet}$: si $Z$ es un complejo de Kan, para todo horn $\Lambda^n_k \subseteq \Delta^n$ con $n\ge 1$ (interno o externo) con dinámicas $a$, $b$ compatibles con la inclusión, todo morfismo de coálgebras $(\Lambda^n_k, a) \to R(Z)$ se extiende a un morfismo de coálgebras $(\Delta^n, b) \to R(Z)$. La adjunción transfiere la propiedad de levantamiento contra las flechas $R(q)$. El caso de extensión del punto (3) corresponde a $q:Z\to *$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Trayectorias.CoalgebrasDeTrayectorias`](LeanGaia/Enunciados/Lifting/CoalgebrasDeTrayectorias.lean)
- **Prueba en Lean:** [`Trayectorias.coalgebrasDeTrayectorias`](LeanGaia/Pruebas/Lifting/CoalgebrasDeTrayectorias.lean)
- **En el paper:** [`paper/resultados/Q13.3.tex`](paper/resultados/Q13.3.tex)
- **Fuente:** Informe §5.5 («Aquí aparecen posibles conexiones con sistemas de factorización débil, categorías de modelos y estructuras de fibración»). Reconstrucción propia: la coálgebra colibre de $\mathrm{id}_C$ y el transporte de levantamientos por adjunción
- **Mathlib:** `CategoryTheory.Adjunction.hasLiftingProperty_iff` (levantamientos y adjunciones), `Limits.HasProductsOfShape`, `Limits.Pi.lift`, `Endofunctor.Coalgebra`, `Coalgebra.forget`, `SSet.KanComplex`, `SSet.horn`. Mathlib no tiene la coálgebra colibre de un endofuntor (sólo colibre para comónadas). T1 da la categoría de coálgebras.
- **Depende de:** T1
- **Issue:** [#122](https://github.com/Mainredd/lean-gaia/issues/122)

### ✅ Q16.2. El triángulo torcido: compatibles por pares, sin estado global

Sean $F$ un endofuntor de tipos, $(X, c)$ una $F$-coálgebra y $s : (X, c) \to (X, c)$ un automorfismo de coálgebras. El *triángulo torcido* tiene tres módulos $M_1 = M_2 = M_3 = (X, c)$, tres interfaces $M_{12} = M_{23} = M_{13} = (X, c)$ y, como morfismos $M_i \to M_{ij}$ y $M_j \to M_{ij}$, la identidad en los seis casos salvo $M_3 \to M_{13}$, que es $s$. Así, la compatibilidad de estados es $x_1 = x_2$ en $M_{12}$, $x_2 = x_3$ en $M_{23}$ y $x_1 = s(x_3)$ en $M_{13}$. (1) Cada par de módulos es compatible: en cada una de las tres interfaces, todo estado de un módulo es compatible con exactamente un estado del otro; más aún, cada cospan $M_i \to M_{ij} \leftarrow M_j$ tiene un pullback en $\mathrm{Coalg}(F)$ con vértice $(X, c)$ y proyecciones que son isomorfismos. (2) Los estados globales, es decir las ternas $(x_1, x_2, x_3)$ compatibles en las tres interfaces, están en biyección con los puntos fijos de $s$; y para toda coálgebra $W$ con morfismos de coálgebras $\varphi_i : W \to M_i$ compatibles con el diagrama ($\varphi_1 = \varphi_2$, $\varphi_2 = \varphi_3$, $\varphi_1 = s \circ \varphi_3$), todo valor de $\varphi_1$ es un punto fijo de $s$. En particular, si $s$ no tiene puntos fijos no hay ningún estado global y toda tal $W$ es vacía: el límite del triángulo en $\mathrm{Coalg}(F)$ es la coálgebra vacía, aunque los tres pullbacks por pares sean $(X, c)$. (3) Sin la interfaz $M_{13}$ (la cadena $M_1 \to M_{12} \leftarrow M_2 \to M_{23} \leftarrow M_3$), los estados globales son las ternas constantes $(x, x, x)$: la obstrucción es el ciclo. (4) Hay aprendices con esa simetría: para todo aprendiz $L_0 = (P_0, I_0, U_0, r_0) : A \to B$, el aprendiz $L$ con parámetros $P_0 \times \mathrm{Bool}$, $I((p,h),a) = I_0(p,a)$, $U((p,h),a,b) = (U_0(p,a,b), h)$ y $r((p,h),a,b) = r_0(p,a,b)$ (un bit oculto que no cambia el comportamiento) tiene el automorfismo $s(p,h) = (p, \neg h)$, que preserva $I$, $U$ y $r$ y no tiene puntos fijos. Con $F = F_{A,B}$ y $c = c_L$ (Q1.1), si $P_0$ no es vacío el triángulo torcido de $L$ tiene sus tres pares compatibles, con pullbacks no vacíos, y ningún estado global.

- **Estado:** Probado
- **Enunciado en Lean:** [`TrianguloTorcido.CompatiblesPorParesSinEstadoGlobal`](LeanGaia/Enunciados/Gluing/TrianguloTorcido.lean)
- **Prueba en Lean:** [`TrianguloTorcido.compatiblesPorParesSinEstadoGlobal`](LeanGaia/Pruebas/Gluing/TrianguloTorcido.lean)
- **En el paper:** [`paper/resultados/Q16.2.tex`](paper/resultados/Q16.2.tex)
- **Fuente:** Informe §5.6 («¿La compatibilidad por pares es suficiente para la compatibilidad global?»; «¿Qué papel desempeñan los ciclos del complejo simplicial?»). Reconstrucción propia: el triángulo torcido y el aprendiz con un bit oculto. El límite de un ciclo es un igualador (acá, el de $s$ y la identidad); con $X = \mathrm{Bool}$ y $s = \neg$ es el recubrimiento doble no trivial del círculo, que no tiene secciones globales
- **Mathlib:** `Endofunctor.Coalgebra`, `Coalgebra.Hom`, `CategoryTheory.Iso` y `CategoryTheory.Aut`, `IsPullback` (`IsPullback.of_vert_isIso`, `IsPullback.of_horiz_isIso`: un cuadrado conmutativo con dos lados opuestos isomorfismos es pullback), `Function.fixedPoints`, `Function.IsFixedPt`. `Aprendiz` (A5), `funtorAprendiz` y `coalgebraDe` (Q1.1). El triángulo se puede dar sin empaquetar (seis morfismos y sus ecuaciones), sin construir la categoría índice.
- **Depende de:** T1, Q1.1
- **Issue:** [#150](https://github.com/Mainredd/lean-gaia/issues/150)

### ✅ Q16.3. Sobre un árbol la compatibilidad por pares alcanza; con un ciclo, no

Sea $G$ un grafo simple con vértices $V$. Un *diagrama sobre $G$* da un tipo $P_v$ (módulo) por vértice, un tipo $Q_e$ (interfaz) por arista y, por cada arista $e = \{v, w\}$, funciones $r_{v,e} : P_v \to Q_e$ y $r_{w,e} : P_w \to Q_e$ (es un diagrama sobre $\mathcal K_{\le 1}$ como en Q16.1). Un *estado global* es una familia $(p_v)_{v \in V}$ con $r_{v,e}(p_v) = r_{w,e}(p_w)$ para toda arista $e = \{v, w\}$. El diagrama es *compatible por pares* si, para toda arista $e = \{v, w\}$ y todo $x \in P_v$, hay $y \in P_w$ con $r_{v,e}(x) = r_{w,e}(y)$ (en los dos sentidos de la arista): todo estado de un módulo es compatible con alguno de cada vecino. (1) Si $G$ es un árbol (conexo y sin ciclos, finito o no), en todo diagrama compatible por pares sobre $G$ todo estado local se extiende a uno global: para todo $v_0 \in V$ y todo $x \in P_{v_0}$ hay un estado global con $p_{v_0} = x$. (2) Si $G$ tiene un ciclo, hay un diagrama sobre $G$ con $P_v = Q_e = \mathrm{Bool}$ y todas las $r_{v,e}$ biyectivas (compatible por pares, con módulos no vacíos) que no tiene ningún estado global. (3) En consecuencia, para $G$ conexo: $G$ es un árbol si y sólo si en todo diagrama compatible por pares sobre $G$ todo estado local se extiende a un estado global. Interpretación: en una arquitectura cuyo grafo de módulos e interfaces no tiene ciclos (una cadena de capas, un árbol de módulos) alcanza con chequear las interfaces de a pares; un ciclo de ese grafo es exactamente lo que puede obstruir, y por Q16.1 las interfaces de dimensión mayor no cambian los estados globales.

- **Estado:** Probado
- **Enunciado en Lean:** [`ArbolCompatibilidadPares.ParesAlcanzanSiYSoloSiArbol`](LeanGaia/Enunciados/Gluing/ArbolCompatibilidadPares.lean)
- **Prueba en Lean:** [`ArbolCompatibilidadPares.paresAlcanzanSiYSoloSiArbol`](LeanGaia/Pruebas/Gluing/ArbolCompatibilidadPares.lean)
- **En el paper:** [`paper/resultados/Q16.3.tex`](paper/resultados/Q16.3.tex)
- **Fuente:** Informe §5.6 («¿La compatibilidad por pares es suficiente para la compatibilidad global?»; «¿Qué papel desempeñan los ciclos del complejo simplicial?»). Reconstrucción propia. Es análogo al resultado clásico de bases de datos relacionales: un esquema es acíclico si y sólo si toda base consistente por pares es globalmente consistente (Beeri, Fagin, Maier y Yannakakis, *On the desirability of acyclic database schemes*, J. ACM 30, 1983)
- **Mathlib:** `SimpleGraph`, `SimpleGraph.IsTree`, `SimpleGraph.IsAcyclic`, `SimpleGraph.Connected`, `SimpleGraph.isAcyclic_iff_forall_adj_isBridge` (acíclico = toda arista es puente), `SimpleGraph.IsTree.existsUnique_path`, `SimpleGraph.IsAcyclic.path_unique`, `SimpleGraph.Walk`, `SimpleGraph.Reachable`. No hay diagramas sobre un grafo ni este resultado. (1) usa elección; (2) tuerce una arista que no es puente.
- **Issue:** [#151](https://github.com/Mainredd/lean-gaia/issues/151)

## 6. Transformers y aprendizaje composicional

A1–A4 estudian el bloque Transformer del libro. A5 estudia aprendices parametrizados y retropropagación a partir de Fong–Spivak–Tuyéras. Son objetivos propuestos en este repositorio.

### ✅ A1. Softmax y permutaciones

$\mathrm{softmax}(P A P^\top) = P\,\mathrm{softmax}(A)\,P^\top$ (softmax por filas, $P$ de permutación).

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.SoftmaxPermutacion`](LeanGaia/Enunciados/Transformers/SoftmaxPermutacion.lean)
- **Prueba en Lean:** [`Transformer.softmaxPermutacion`](LeanGaia/Pruebas/Transformers/SoftmaxPermutacion.lean)
- **En el paper:** [`paper/resultados/A1.tex`](paper/resultados/A1.tex)
- **Fuente:** Propuesta propia (README)
- **Mathlib:** No hay softmax.
- **Issue:** [#34](https://github.com/Mainredd/lean-gaia/issues/34)

### ✅ A2. Autoatención equivariante

$\mathrm{Att}(P X) = P\,\mathrm{Att}(X)$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.AtencionEquivariante`](LeanGaia/Enunciados/Transformers/AtencionEquivariante.lean)
- **Prueba en Lean:** [`Transformer.atencionEquivariante`](LeanGaia/Pruebas/Transformers/AtencionEquivariante.lean)
- **En el paper:** [`paper/resultados/A2.tex`](paper/resultados/A2.tex)
- **Fuente:** Propuesta propia (README)
- **Mathlib:** No hay atención.
- **Depende de:** A1
- **Issue:** [#35](https://github.com/Mainredd/lean-gaia/issues/35)

### ✅ A3. Bloque equivariante

El bloque determinista de la Def. 26, sin términos posicionales ni máscara dependiente de posición, es equivariante al permutar tokens. Consta de atención multicabeza, conexiones residuales y una red por filas. La fórmula omite LayerNorm y se extiende a dimensiones finitas vacías.

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.BloqueEquivariante`](LeanGaia/Enunciados/Transformers/BloqueEquivariante.lean)
- **Prueba en Lean:** [`Transformer.bloqueEquivariante`](LeanGaia/Pruebas/Transformers/BloqueEquivariante.lean)
- **En el paper:** [`paper/resultados/A3.tex`](paper/resultados/A3.tex)
- **Fuente:** Libro, cap. 6, Def. 26 y p. 61. La extensión a dimensiones vacías es propia.
- **Mathlib:** —
- **Depende de:** A2
- **Issue:** [#36](https://github.com/Mainredd/lean-gaia/issues/36)

### ✅ A4. $\mathcal C_T$ es una categoría

$\mathcal C_T$ (libro, Def. 27) es una categoría y los bloques son morfismos.

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.CategoriaCT`](LeanGaia/Enunciados/Transformers/CategoriaTransformer.lean)
- **Prueba en Lean:** [`Transformer.categoriaCT`](LeanGaia/Pruebas/Transformers/CategoriaTransformer.lean)
- **En el paper:** [`paper/resultados/A4.tex`](paper/resultados/A4.tex)
- **Fuente:** Libro, Def. 27
- **Mathlib:** —
- **Depende de:** A3
- **Issue:** [#39](https://github.com/Mainredd/lean-gaia/issues/39)

### ✅ A5. Learn y retropropagación

En aprendices módulo biyecciones de parámetros compatibles con $I,U,r$ se cumplen las leyes monoidales simétricas de `Learn`. Para $\varepsilon>0$ y error diferenciable con $y\mapsto\partial_1 e(x,y)$ biyectiva para cada $x$, la retropropagación satisface las leyes de funtor monoidal simétrico fuerte en representantes euclídeos diferenciables de `Para` módulo isometrías afines. El contraejemplo formalizado en `LeanGaia.ReglaDelta.ReparametrizacionPorEscalaFalla` muestra por qué la construcción falla para el cociente publicado por biyecciones diferenciables. La fidelidad falla en general y la inyectividad en objetos queda fuera del enunciado.

- **Estado:** Probado
- **Enunciado en Lean:** [`Retropropagacion.RetropropagacionFuntorial`](LeanGaia/Enunciados/Foundations/Retropropagacion.lean)
- **Prueba en Lean:** [`Retropropagacion.retropropagacionFuntorial`](LeanGaia/Pruebas/Foundations/Retropropagacion.lean)
- **En el paper:** [`paper/resultados/A5.tex`](paper/resultados/A5.tex)
- **Fuente:** Fong–Spivak–Tuyéras, Prop. II.4 y Teor. III.2, con la restricción a isometrías afines. Libro, Defs. 31–32.
- **Mathlib:** No hay `Learn` ni `Para`.
- **Issue:** [#37](https://github.com/Mainredd/lean-gaia/issues/37)
