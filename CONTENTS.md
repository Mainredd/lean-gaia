<!-- Generado por scripts/hoja_de_ruta.py; no editar a mano. -->

# Catálogo de resultados

**15 probados y 2 enunciados sin prueba, de 21 objetivos.** Para cada objetivo: el enunciado informal, su enunciado y su prueba en Lean, la fuente y el issue. Lo probado está verificado por Lean (ver `scripts/Verificar.lean`); que el enunciado diga lo que se quiere lo deciden personas (los marcados *sin revisar* se integraron en modo noche).

- Paper (inglés, acumulativo): [`paper/paper.pdf`](paper/paper.pdf)
- Catálogo formal: [`formalization.yaml`](formalization.yaml)
- Historial: [`history.md`](history.md) · Hoja de ruta visual: [README](README.md#hoja-de-ruta)

## 2. Definiciones y compatibilidad

Objetos simpliciales coalgebraicos y correspondencia con transformaciones naturales.

### ✅ T1. Categoría de sistemas dinámicos

Dado un endofuntor $F : \mathcal C \to \mathcal C$, las coálgebras de $F$ con los morfismos compatibles con la dinámica forman una categoría (identidades y composición).

- **Estado:** Probado
- **Enunciado en Lean:** [`Coalgebras.CategoriaDeCoalgebras`](LeanGaia/Enunciados/CategoriaCoalgebras.lean)
- **Prueba en Lean:** [`Coalgebras.categoriaDeCoalgebras`](LeanGaia/Pruebas/CategoriaCoalgebras.lean)
- **En el paper:** [`paper/resultados/T1.tex`](paper/resultados/T1.tex)
- **Fuente:** Informe, §7 T1
- **Mathlib:** Ya está: `CategoryTheory.Endofunctor.Coalgebra`.
- **Issue:** [#28](https://github.com/Mainredd/lean-gaia/issues/28)

### 📝 T2. Compatibilidad simplicial–coalgebraica

Los objetos simpliciales en $\mathrm{Coalg}(F)$ corresponden a objetos simpliciales $S$ de $\mathcal C$ con una transformación natural $c : S \Rightarrow F \circ S$; la naturalidad respecto de caras y degeneraciones equivale a la compatibilidad con todos los morfismos de $\Delta$.

- **Estado:** Enunciado aprobado, falta la prueba
- **Enunciado en Lean:** [`Simplicial.CompatibilidadSimplicialCoalgebraica`](LeanGaia/Enunciados/CompatibilidadSimplicial.lean)
- **Prueba en Lean:** —
- **Fuente:** Informe, §7 T2 (prioridad muy alta)
- **Mathlib:** `SimplicialObject` existe; la correspondencia no.
- **Depende de:** T1
- **Issue:** [#33](https://github.com/Mainredd/lean-gaia/issues/33)

### ✅ Q1.1. Aprendices como coálgebras

Para tipos $A$, $B$ sea $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$, endofuntor de tipos que actúa sobre funciones en el factor $X$. (1) $c_L(p) = \bigl(I(p,-),\ (a,b) \mapsto (U(p,a,b),\ r(p,a,b))\bigr)$ da una biyección entre los aprendices $L = (P, I, U, r) : A \to B$ con espacio de parámetros $P$ y las estructuras de $F_{A,B}$-coálgebra $P \to F_{A,B}(P)$. (2) Una función $f : P \to P'$ es un morfismo de coálgebras $c_L \to c_{L'}$ si y sólo si $I'(f(p), a) = I(p, a)$, $U'(f(p), a, b) = f(U(p, a, b))$ y $r'(f(p), a, b) = r(p, a, b)$ para todos $p, a, b$. (3) Dos aprendices son equivalentes (biyección compatible con $I$, $U$ y $r$) si y sólo si $c_L$ y $c_{L'}$ son isomorfas en $\mathrm{Coalg}(F_{A,B})$.

- **Estado:** Probado
- **Enunciado en Lean:** [`AprendicesCoalgebras.AprendicesComoCoalgebras`](LeanGaia/Enunciados/AprendicesCoalgebras.lean)
- **Prueba en Lean:** [`AprendicesCoalgebras.aprendicesComoCoalgebras`](LeanGaia/Pruebas/AprendicesCoalgebras.lean)
- **En el paper:** [`paper/resultados/Q1.1.tex`](paper/resultados/Q1.1.tex)
- **Fuente:** Informe §5.1 (segunda construcción y «Primer objetivo en Lean»); Fong–Spivak–Tuyéras, Def. II.1 y Obs. II.3
- **Mathlib:** `CategoryTheory.Endofunctor.Coalgebra` (con `Coalgebra.isoMk`). `Aprendiz` y `Aprendiz.Equivalentes` ya están en `LeanGaia.Retropropagacion` (A5): reusarlos.
- **Issue:** [#78](https://github.com/Mainredd/lean-gaia/issues/78)

### ✅ Q1.2. La coálgebra de actualización y lo que pierde

Sea $F_D(X) = X^{A \times B}$ y, para un aprendiz $L = (P, I, U, r) : A \to B$, $c_U : P \to P^{A \times B}$ con $c_U(p)(a,b) = U(p,a,b)$. (1) Una función $f : P \to P'$ es un morfismo de coálgebras $c_U \to c_{U'}$ si y sólo si $U'(f(p), a, b) = f(U(p, a, b))$ para todos $p, a, b$. (2) Si $L$ y $L'$ son equivalentes, $c_U$ y $c_{U'}$ son isomorfas en $\mathrm{Coalg}(F_D)$. (3) La recíproca es falsa, y $c_U$ no determina ni $I$ ni $r$: hay aprendices con el mismo $P$ y la misma $U$ que difieren sólo en $I$ y no son equivalentes, y otros que difieren sólo en $r$ y no son equivalentes.

- **Estado:** Probado
- **Enunciado en Lean:** [`CoalgebraActualizacion.CoalgebraActualizacionPierde`](LeanGaia/Enunciados/CoalgebraActualizacion.lean)
- **Prueba en Lean:** [`CoalgebraActualizacion.coalgebraActualizacionPierde`](LeanGaia/Pruebas/CoalgebraActualizacion.lean)
- **En el paper:** [`paper/resultados/Q1.2.tex`](paper/resultados/Q1.2.tex)
- **Fuente:** Informe §5.1 (primera construcción: «representa la dinámica de actualización, pero no recupera automáticamente las funciones de implementación y solicitud»); Fong–Spivak–Tuyéras, Obs. II.3
- **Mathlib:** `CategoryTheory.Endofunctor.Coalgebra`; el funtor $X \mapsto X^{A \times B}$ sobre tipos no tiene nombre propio. `Aprendiz` y `Aprendiz.Equivalentes` ya están en `LeanGaia.Retropropagacion` (A5): reusarlos.
- **Issue:** [#79](https://github.com/Mainredd/lean-gaia/issues/79)

### ✅ Q1.3. Bisimilitud de aprendices

Con $F_{A,B}$ y $c_L$ como en Q1.1, para aprendices $L$ (parámetros $P$) y $L'$ (parámetros $P'$) de $A$ en $B$, sea $p \sim p'$ si para toda lista finita $w$ de pares de entrenamiento $(a_i, b_i)$, los parámetros $p_w$ y $p'_w$ que resultan de actualizar en orden con $w$ cumplen $I(p_w, a) = I'(p'_w, a)$ y $r(p_w, a, b) = r'(p'_w, a, b)$ para todos $a$, $b$. Entonces: (1) $\sim$ es una bisimulación de Aczel–Mendler (hay una estructura de $F_{A,B}$-coálgebra sobre $\{(p, p') \mid p \sim p'\}$ que hace de las dos proyecciones morfismos de coálgebras hacia $c_L$ y $c_{L'}$); (2) toda bisimulación $R \subseteq P \times P'$ está contenida en $\sim$; (3) si $f : P \to P'$ es un morfismo de coálgebras $c_L \to c_{L'}$, entonces $p \sim f(p)$ para todo $p$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Bisimilitud.BisimilitudAprendices`](LeanGaia/Enunciados/BisimilitudAprendices.lean)
- **Prueba en Lean:** [`Bisimilitud.bisimilitudAprendices`](LeanGaia/Pruebas/BisimilitudAprendices.lean)
- **Fuente:** Informe §5.1 (contrastar con máquinas de Mealy y coálgebras) y §5.7 (bisimulación). Reconstrucción propia: es «bisimilitud = equivalencia de comportamiento» de la coálgebra universal (Rutten, *Universal coalgebra*, 2000) para este funtor
- **Mathlib:** No hay bisimulaciones para `Endofunctor.Coalgebra`. Referencia: `PFunctor.M` (coálgebra final de un funtor polinomial) y `PFunctor.M.bisim`; $F_{A,B}$ es polinomial.
- **Depende de:** Q1.1
- **Issue:** [#80](https://github.com/Mainredd/lean-gaia/issues/80)

### 💬 Q6.1. Colímites de coálgebras

Sea $F : C \to C$ un endofuntor cualquiera y $U : \mathrm{Coalg}(F) \to C$ el funtor olvido. $U$ crea colímites: para toda categoría pequeña $J$ y todo diagrama $D : J \to \mathrm{Coalg}(F)$, si $U \circ D$ tiene un cocono colímite $(L, \iota_j)$ en $C$, hay una única estructura $c : L \to F(L)$ que hace de cada $\iota_j$ un morfismo de coálgebras, y con ella $((L, c), \iota_j)$ es colímite de $D$ en $\mathrm{Coalg}(F)$. En particular, si $C$ tiene colímites de forma $J$, también los tiene $\mathrm{Coalg}(F)$, y $U$ los preserva. No hace falta ninguna hipótesis sobre $F$.

- **Estado:** Enunciado en discusión
- **Enunciado en Lean:** —
- **Prueba en Lean:** —
- **Fuente:** Informe §5.3 (paso previo para comparar las dos construcciones: la coálgebra de un grado se arma sumando las de sus símplices). Reconstrucción propia: es el resultado estándar de que los colímites de coálgebras se calculan en la categoría base (Rutten, *Universal coalgebra*, 2000), dual de que el olvido de las álgebras de un endofuntor crea límites
- **Mathlib:** `Endofunctor.Coalgebra` y `Coalgebra.forget` no tienen colímites en Mathlib. Análogos: `Monad.forgetCreatesLimits` (álgebras de una mónada) y `Comonad.forgetCreatesColimits` (coálgebras de una comónada, con una hipótesis de preservación que acá no hace falta). Usar `CreatesColimitsOfSize` y `hasColimit_of_created`.
- **Issue:** [#90](https://github.com/Mainredd/lean-gaia/issues/90)

### 💬 Q6.2. De una coálgebra por símplice a una por grado

Sea $X$ un conjunto simplicial, $\pi : \int X \to \Delta^{op}$ la proyección desde su categoría de elementos (objetos: pares $([n], \sigma)$ con $\sigma \in X_n$; es $(\Delta/X)^{op}$, así que los diagramas $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ del informe son funtores $\int X \to \mathrm{Coalg}(F)$), $C$ una categoría con coproductos indexados por los $X_n$ y $F : C \to C$. (1) Todo $M : \int X \to \mathrm{Coalg}(F)$ tiene extensión de Kan izquierda puntual $\mathrm{Lan}_\pi M$ a lo largo de $\pi$ (un objeto simplicial en $\mathrm{Coalg}(F)$), y en cada grado $n$ los morfismos $M([n], \sigma) \to (\mathrm{Lan}_\pi M)_n$ de la unidad, con $\sigma \in X_n$, forman un coproducto en $\mathrm{Coalg}(F)$: $(\mathrm{Lan}_\pi M)_n \cong \coprod_{\sigma \in X_n} M([n], \sigma)$. (2) En consecuencia $\mathrm{Lan}_\pi$ es adjunto a izquierda de la restricción $\pi^* : S \mapsto S \circ \pi$, de objetos simpliciales en $\mathrm{Coalg}(F)$ a diagramas $\int X \to \mathrm{Coalg}(F)$. (3) Si $X$ es terminal (cada $X_n$ tiene un único elemento: es $\Delta^0$), $\pi^*$ es una equivalencia de categorías: una coálgebra por grado es lo mismo que una coálgebra por símplice de $\Delta^0$.

- **Estado:** Enunciado en discusión
- **Enunciado en Lean:** —
- **Prueba en Lean:** —
- **Fuente:** Informe §5.3 («¿Bajo qué condiciones se relacionan ambas construcciones?» y la tabla «una coalgebra por grado / una coalgebra por símplice»). Reconstrucción propia: $\pi$ es una opfibración discreta, y la extensión de Kan izquierda a lo largo de una opfibración discreta es la suma sobre las fibras (Mac Lane, *Categories for the Working Mathematician*, X.3)
- **Mathlib:** `CategoryOfElements.π` (`X.Elements` para `X : SSet`, que es `SimplicialObject (Type u)`), `Functor.HasPointwiseLeftKanExtension`, `Functor.lan` y `Functor.lanAdjunction`, `Limits.Cofan.IsColimit`. Los coproductos en `Coalgebra F` salen de Q6.1.
- **Depende de:** Q6.1
- **Issue:** [#91](https://github.com/Mainredd/lean-gaia/issues/91)

### 💬 Q6.3. Cuándo una coálgebra por grado viene de una por símplice

Sea $F : \mathrm{Type} \to \mathrm{Type}$, $X$ un conjunto simplicial, $\pi$ y $\mathrm{Lan}_\pi$ como en Q6.2, y $S$ un objeto simplicial en $\mathrm{Coalg}(F)$ con conjunto simplicial subyacente $US$ y estructuras $c_n : S_n \to F(S_n)$. Son equivalentes: (a) $S \cong \mathrm{Lan}_\pi M$ para algún $M : \int X \to \mathrm{Coalg}(F)$; (b) hay un morfismo de conjuntos simpliciales $q : US \to X$ cuyas fibras son subcoálgebras: para todo $n$, todo $\sigma \in X_n$ y todo $s \in S_n$ con $q_n(s) = \sigma$, $c_n(s)$ está en la imagen de $F(\iota_\sigma) : F(q_n^{-1}(\sigma)) \to F(S_n)$, donde $\iota_\sigma$ es la inclusión de la fibra. Además, si vale (b), se puede tomar como $M$ el diagrama de fibras: $M([n], \sigma) = q_n^{-1}(\sigma)$, con la estructura de coálgebra y los operadores simpliciales de $S$ restringidos.

- **Estado:** Enunciado en discusión
- **Enunciado en Lean:** —
- **Prueba en Lean:** —
- **Fuente:** Informe §5.3 («¿Bajo qué condiciones se relacionan ambas construcciones?» y «¿Puede la segunda reconstruirse a partir de la primera mediante fibras?»). Reconstrucción propia: versión coalgebraica de la equivalencia entre diagramas sobre $\int X$ y conjuntos simpliciales sobre $X$
- **Mathlib:** `CategoryOfElements.π`, `overEquivPresheafCostructuredArrow` y `CategoryOfElements.costructuredArrowYonedaEquivalence` (diagramas sobre los elementos de $X$ frente a prehaces sobre $X$, sin coálgebras). En `Type`, $F(\iota_\sigma)$ es inyectiva si la fibra no es vacía, porque $\iota_\sigma$ tiene inversa a izquierda.
- **Depende de:** Q6.2
- **Issue:** [#92](https://github.com/Mainredd/lean-gaia/issues/92)

## 3. Modelo concreto de aprendizaje

2-símplice de sistemas dinámicos con pérdidas cuadráticas.

### ✅ T3. Compatibilidad de iteraciones

Si $r\,T_X = T_Y\,r$, entonces $r\,T_X^n = T_Y^n\,r$ para todo $n \in \mathbb N$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Control.SemiconjIterado`](LeanGaia/Enunciados/Control.lean)
- **Prueba en Lean:** [`Control.semiconjIterado`](LeanGaia/Pruebas/Control.lean)
- **En el paper:** [`paper/resultados/T3.tex`](paper/resultados/T3.tex)
- **Fuente:** Informe, §7 T3
- **Mathlib:** Ya está: `Function.Semiconj.iterate_right`.

### ✅ T4. Preservación de puntos fijos

Si $r\,T_X = T_Y\,r$ y $T_X(x) = x$, entonces $T_Y(r(x)) = r(x)$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Control.SemiconjPuntoFijo`](LeanGaia/Enunciados/Control.lean)
- **Prueba en Lean:** [`Control.semiconjPuntoFijo`](LeanGaia/Pruebas/Control.lean)
- **En el paper:** [`paper/resultados/T4.tex`](paper/resultados/T4.tex)
- **Fuente:** Informe, §7 T4
- **Mathlib:** Ya está: `Function.IsFixedPt.map`.

### ✅ T6. Actualizaciones cuadráticas

Con $L_\sigma(p) = \tfrac12 p^\top Q_\sigma p - b_\sigma^\top p$ y $T_\sigma(p) = (I - \eta_\sigma Q_\sigma)p + \eta_\sigma b_\sigma$: $r\,T_\sigma = T_\tau\,r$ si y sólo si $\eta_\sigma\, r\, Q_\sigma = \eta_\tau\, Q_\tau\, r$ y $\eta_\sigma\, r\, b_\sigma = \eta_\tau\, b_\tau$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Cuadraticas.ActualizacionesCuadraticas`](LeanGaia/Enunciados/ActualizacionesCuadraticas.lean)
- **Prueba en Lean:** [`Cuadraticas.actualizacionesCuadraticas`](LeanGaia/Pruebas/ActualizacionesCuadraticas.lean)
- **En el paper:** [`paper/resultados/T6.tex`](paper/resultados/T6.tex)
- **Fuente:** Informe, §6 y §7 T6
- **Mathlib:** Sin relevar.
- **Depende de:** T3
- **Issue:** [#29](https://github.com/Mainredd/lean-gaia/issues/29)

## 4. Existencia, convergencia y estabilidad

Límites, puntos fijos y compatibilidad aproximada.

### ✅ T5. Dinámicas sobre límites

Sea $D : J \to \mathrm{Coalg}(F)$. Si el diagrama subyacente tiene límite en $\mathcal C$ y $F$ lo preserva, el límite admite una estructura de coálgebra compatible con las proyecciones.

- **Estado:** Probado
- **Enunciado en Lean:** [`Limites.DinamicasSobreLimites`](LeanGaia/Enunciados/DinamicasSobreLimites.lean)
- **Prueba en Lean:** [`Limites.dinamicasSobreLimites`](LeanGaia/Pruebas/DinamicasSobreLimites.lean)
- **En el paper:** [`paper/resultados/T5.tex`](paper/resultados/T5.tex)
- **Fuente:** Informe, §7 T5
- **Mathlib:** No está (hay límites para coálgebras de comónadas, otro objeto).
- **Depende de:** T1
- **Issue:** [#32](https://github.com/Mainredd/lean-gaia/issues/32)

### ✅ T7. Convergencia compatible

Si cada $P_\sigma$ es métrico completo no vacío, cada $T_\sigma$ es una contracción y $r_{\sigma,\tau} T_\sigma = T_\tau r_{\sigma,\tau}$, los puntos fijos de Banach cumplen $r_{\sigma,\tau}(p^*_\sigma) = p^*_\tau$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Convergencia.ConvergenciaCompatible`](LeanGaia/Enunciados/ConvergenciaCompatible.lean)
- **Prueba en Lean:** [`Convergencia.convergenciaCompatible`](LeanGaia/Pruebas/ConvergenciaCompatible.lean)
- **En el paper:** [`paper/resultados/T7.tex`](paper/resultados/T7.tex)
- **Fuente:** Informe, §7 T7
- **Mathlib:** Casi: `ContractingWith.fixedPoint`, `fixedPoint_unique`.
- **Depende de:** T4
- **Issue:** [#30](https://github.com/Mainredd/lean-gaia/issues/30)

### ✅ T8. Estabilidad ante incompatibilidad aproximada

Si $d_Y(r T_X x, T_Y r x) \le \varepsilon$ y $T_Y$ es contracción de constante $q<1$, entonces $d_Y(r T_X^n x, T_Y^n r x) \le \varepsilon\,\frac{1-q^n}{1-q}$; con puntos fijos, $d_Y(r(x^*), y^*) \le \frac{\varepsilon}{1-q}$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Estabilidad.EstabilidadAproximada`](LeanGaia/Enunciados/EstabilidadAproximada.lean)
- **Prueba en Lean:** [`Estabilidad.estabilidadAproximada`](LeanGaia/Pruebas/EstabilidadAproximada.lean)
- **En el paper:** [`paper/resultados/T8.tex`](paper/resultados/T8.tex)
- **Fuente:** Informe, §7 T8 (prioridad muy alta)
- **Mathlib:** Cercano: `ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`.
- **Depende de:** T7
- **Issue:** [#31](https://github.com/Mainredd/lean-gaia/issues/31)

## 5. Obstrucciones y homotopía

Qué restricciones introduce la estructura superior.

### ✅ T9. Obstrucciones al levantamiento

Contraejemplo explícito: un problema de levantamiento con solución en la categoría subyacente pero sin solución en la categoría de coálgebras.

- **Estado:** Probado
- **Enunciado en Lean:** [`Levantamiento.ObstruccionAlLevantamiento`](LeanGaia/Enunciados/ObstruccionLevantamiento.lean)
- **Prueba en Lean:** [`Levantamiento.obstruccionAlLevantamiento`](LeanGaia/Pruebas/ObstruccionLevantamiento.lean)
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

## 6. Aplicación a Transformers

Atención y arquitecturas concretas. Objetivos propuestos en este repositorio a partir del libro (no figuran en el informe).

### ✅ A1. Softmax y permutaciones

$\mathrm{softmax}(P A P^\top) = P\,\mathrm{softmax}(A)\,P^\top$ (softmax por filas, $P$ de permutación).

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.SoftmaxPermutacion`](LeanGaia/Enunciados/SoftmaxPermutacion.lean)
- **Prueba en Lean:** [`Transformer.softmaxPermutacion`](LeanGaia/Pruebas/SoftmaxPermutacion.lean)
- **En el paper:** [`paper/resultados/A1.tex`](paper/resultados/A1.tex)
- **Fuente:** Propuesta propia (README)
- **Mathlib:** No hay softmax.
- **Issue:** [#34](https://github.com/Mainredd/lean-gaia/issues/34)

### ✅ A2. Autoatención equivariante

$\mathrm{Att}(P X) = P\,\mathrm{Att}(X)$.

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.AtencionEquivariante`](LeanGaia/Enunciados/AtencionEquivariante.lean)
- **Prueba en Lean:** [`Transformer.atencionEquivariante`](LeanGaia/Pruebas/AtencionEquivariante.lean)
- **En el paper:** [`paper/resultados/A2.tex`](paper/resultados/A2.tex)
- **Fuente:** Propuesta propia (README)
- **Mathlib:** No hay atención.
- **Depende de:** A1
- **Issue:** [#35](https://github.com/Mainredd/lean-gaia/issues/35)

### ✅ A3. Bloque equivariante

El bloque Transformer sin codificación posicional es equivariante por permutaciones.

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.BloqueEquivariante`](LeanGaia/Enunciados/BloqueEquivariante.lean)
- **Prueba en Lean:** [`Transformer.bloqueEquivariante`](LeanGaia/Pruebas/BloqueEquivariante.lean)
- **En el paper:** [`paper/resultados/A3.tex`](paper/resultados/A3.tex)
- **Fuente:** Propuesta propia (README)
- **Mathlib:** —
- **Depende de:** A2
- **Issue:** [#36](https://github.com/Mainredd/lean-gaia/issues/36)

### ✅ A4. $\mathcal C_T$ es una categoría

$\mathcal C_T$ (libro, Def. 27) es una categoría y los bloques son morfismos.

- **Estado:** Probado
- **Enunciado en Lean:** [`Transformer.CategoriaCT`](LeanGaia/Enunciados/CategoriaTransformer.lean)
- **Prueba en Lean:** [`Transformer.categoriaCT`](LeanGaia/Pruebas/CategoriaTransformer.lean)
- **En el paper:** [`paper/resultados/A4.tex`](paper/resultados/A4.tex)
- **Fuente:** Libro, Def. 27
- **Mathlib:** —
- **Depende de:** A3
- **Issue:** [#39](https://github.com/Mainredd/lean-gaia/issues/39)

### 📝 A5. Learn y retropropagación

`Learn` con su relación de equivalencia completa, y las leyes de funtor monoidal simétrico fuerte de la retropropagación de Fong–Spivak–Tuyéras, con derivadas, sobre representantes euclídeos de `Para` módulo isometrías afines. No es el funtor publicado: con el cociente por biyecciones diferenciables la retropropagación no está bien definida. Sin fidelidad (falsa) ni inyectividad en objetos.

- **Estado:** Enunciado aprobado, falta la prueba
- **Enunciado en Lean:** [`Retropropagacion.RetropropagacionFuntorial`](LeanGaia/Enunciados/Retropropagacion.lean)
- **Prueba en Lean:** —
- **Fuente:** Fong–Spivak–Tuyéras; libro
- **Mathlib:** No hay `Learn` ni `Para`.
- **Issue:** [#37](https://github.com/Mainredd/lean-gaia/issues/37)
