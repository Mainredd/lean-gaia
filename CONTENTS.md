<!-- Generado por scripts/hoja_de_ruta.py; no editar a mano. -->

# Catálogo de resultados

**14 probados y 3 enunciados sin prueba, de 18 objetivos.** Para cada objetivo: el enunciado informal, su enunciado y su prueba en Lean, la fuente y el issue. Lo probado está verificado por Lean (ver `scripts/Verificar.lean`); que el enunciado diga lo que se quiere lo deciden personas (los marcados *sin revisar* se integraron en modo noche).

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

### 📝 Q1.3. Bisimilitud de aprendices

Con $F_{A,B}$ y $c_L$ como en Q1.1, para aprendices $L$ (parámetros $P$) y $L'$ (parámetros $P'$) de $A$ en $B$, sea $p \sim p'$ si para toda lista finita $w$ de pares de entrenamiento $(a_i, b_i)$, los parámetros $p_w$ y $p'_w$ que resultan de actualizar en orden con $w$ cumplen $I(p_w, a) = I'(p'_w, a)$ y $r(p_w, a, b) = r'(p'_w, a, b)$ para todos $a$, $b$. Entonces: (1) $\sim$ es una bisimulación de Aczel–Mendler (hay una estructura de $F_{A,B}$-coálgebra sobre $\{(p, p') \mid p \sim p'\}$ que hace de las dos proyecciones morfismos de coálgebras hacia $c_L$ y $c_{L'}$); (2) toda bisimulación $R \subseteq P \times P'$ está contenida en $\sim$; (3) si $f : P \to P'$ es un morfismo de coálgebras $c_L \to c_{L'}$, entonces $p \sim f(p)$ para todo $p$.

- **Estado:** Enunciado aprobado, falta la prueba
- **Enunciado en Lean:** [`Bisimilitud.BisimilitudAprendices`](LeanGaia/Enunciados/BisimilitudAprendices.lean)
- **Prueba en Lean:** —
- **Fuente:** Informe §5.1 (contrastar con máquinas de Mealy y coálgebras) y §5.7 (bisimulación). Reconstrucción propia: es «bisimilitud = equivalencia de comportamiento» de la coálgebra universal (Rutten, *Universal coalgebra*, 2000) para este funtor
- **Mathlib:** No hay bisimulaciones para `Endofunctor.Coalgebra`. Referencia: `PFunctor.M` (coálgebra final de un funtor polinomial) y `PFunctor.M.bisim`; $F_{A,B}$ es polinomial.
- **Depende de:** Q1.1
- **Issue:** [#80](https://github.com/Mainredd/lean-gaia/issues/80)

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
