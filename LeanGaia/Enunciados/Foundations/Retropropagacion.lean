import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Gradient.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Logic.Equiv.Prod

/-!
# A5. `Learn` y las leyes de la retropropagación sobre representantes (enunciado)

Fuentes:

* Mahadevan, *Categories for AGI* (borrador 2026-08-27), cap. «Categorical Deep Learning»,
  Def. 31 (`Learn`, p. 65), Def. 32 (`Para`, p. 66) y el teorema de las pp. 66–67
  («Backpropagation as a Functor»), que cita a
* Fong, Spivak y Tuyéras, *Backprop as Functor* (LICS 2019, arXiv 1711.10455), Def. II.1
  (aprendices), §II, p. 4, párrafo inmediatamente anterior a la Prop. II.4 (equivalencia),
  Prop. II.4 (`Learn` es monoidal simétrica), Def. III.1 (`Para`) y Teorema III.2
  (`L_{ε,e} : Para → Learn`).

Objetivo A5 de `hoja-de-ruta.toml`: `Learn` con su relación de equivalencia completa, y las
leyes de funtor monoidal simétrico fuerte de la retropropagación de Fong–Spivak–Tuyéras, con
derivadas, **sobre representantes euclídeos de `Para` módulo isometrías afines**. No es el
funtor de la fuente sobre el cociente publicado de `Para`: ahí la retropropagación no está bien
definida (ver «Reparametrización» abajo). Mathlib no tiene `Learn`,
`Para` ni aprendices (ver `notas/consultas/02-auditoria-catagi-y-mathlib.md`); el repositorio
`catagi` compara aprendices sólo por la implementación y no tiene derivadas. De Mathlib se usan
`EuclideanSpace`, `gradient` (`∇`), `deriv`, `AffineIsometryEquiv` (`≃ᵃⁱ`),
`EuclideanSpace.finAddEquivProd`, `LinearIsometryEquiv.piLpCongrLeft` y las biyecciones
`Equiv.prodAssoc`, `Equiv.prodComm`, `Equiv.punitProd`, `Equiv.prodPUnit`, `Equiv.prodCongr`.

## Lo que dice la fuente

* **`Learn`.** Objetos: conjuntos. Un aprendiz `A → B` es `(P, I, U, r)` con
  `I : P × A → B`, `U : P × A × B → P`, `r : P × A × B → A`. Dos aprendices son equivalentes si
  hay una biyección `f : P → P'` con `I'(f p, a) = I(p, a)`, `U'(f p, a, b) = f (U(p, a, b))` y
  `r'(f p, a, b) = r(p, a, b)`. Composición, identidad `(ℝ⁰, id, !, π₂)`, producto paralelo y
  simetría `(ℝ⁰, σ, !, σ ∘ π)` como en Fong et al., Def. II.1 y Prop. II.4.
* **`Para`.** Objetos: espacios euclídeos `ℝⁿ`, con `ℝⁿ ⊗ ℝᵐ = ℝⁿ⁺ᵐ`. Un morfismo es un par
  `(P, I)` con `P` euclídeo e `I : P × A → B` diferenciable, módulo reparametrización.
* **Teorema.** Si `ε > 0` y `e : ℝ × ℝ → ℝ` es diferenciable con `∂e/∂x (x₀, -)` invertible
  para todo `x₀`, entonces `L_{ε,e}`, que manda `I` al aprendiz `(P, I, U_I, r_I)` con
  `E_I(p, a, b) = ∑ⱼ e(I_j(p, a), b_j)`, `U_I(p, a, b) = p - ε ∇_p E_I(p, a, b)` y
  `r_I(p, a, b) = f_a(∇_a E_I(p, a, b))` (`f_a` aplica en cada coordenada `i` la inversa de
  `∂e/∂x (a_i, -)`), es un funtor fiel, inyectivo en objetos y monoidal simétrico fuerte.

## Decisiones de formalización (reconstrucción propia)

* **Aprendices.** `Aprendiz A B` tiene el espacio de parámetros `P` como campo (un tipo del
  mismo universo que `A` y `B`), y `I`, `U`, `r` currificadas. `Aprendiz.Equivalentes` es la
  relación **completa** de la fuente (biyección compatible con `I`, `U` y `r`).
* **`Learn` como categoría monoidal simétrica, en representantes.** En vez de construir la
  categoría cociente (cuyos axiomas habría que probar dentro de la definición), se enuncian sus
  leyes sobre representantes, módulo `Equivalentes` (ver `LearnMonoidalSimetrica`): relación de
  equivalencia; composición y producto compatibles con ella; asociatividad y unidades;
  bifuntorialidad del producto; y, para las flechas estructurales, que todas son aprendices sin
  parámetros `deBiyeccion e` de una biyección `e`, que `deBiyeccion` respeta composición y
  producto, y que asociador, unitores y simetría son naturales. Con eso cada diagrama de
  coherencia (pentágono, triángulo, hexágonos, `σ ∘ σ = id`) es `deBiyeccion` de un diagrama de
  biyecciones que conmuta, así que conmuta: es la Prop. II.4 de Fong et al.
* **`Para` en representantes.** `ParaMor n m` es un par `(k, I)` con parámetros `ℝᵏ` (con
  `ℝᵏ = EuclideanSpace ℝ (Fin k)`; todo espacio euclídeo de dimensión `k` es isométrico a él).
  La diferenciabilidad conjunta de `I` va como hipótesis (`ParaMor.Diferenciable`) y no como
  campo, para que composición y producto sean definiciones sin pruebas. El producto de
  parámetros y de objetos es `ℝᵏ⁺ˡ`, partido en `ℝᵏ × ℝˡ` por `EuclideanSpace.finAddEquivProd`
  (las primeras `k` coordenadas a la izquierda). No se enuncia que `Para` sea una categoría
  monoidal simétrica: en la fuente es parte de la definición (Fong et al.: «It is
  straightforward to check»), y lo que se enuncia acá sólo usa composición, producto, identidad
  y simetría de representantes.
* **Reparametrización en `Para`: isometrías afines, no difeomorfismos (otra lectura).** El libro
  pide un difeomorfismo `f : P → P'` con `I'(f p, a) = I(p, a)`; Fong et al., una biyección
  diferenciable. Con cualquiera de las dos, `L_{ε,e}` **no está bien definido**: con
  `I(p, a) = p`, `I'(p', a) = p'/c` (`c > 0`, `c ≠ 1`) y `f(p) = c p`, los pares son
  equivalentes, pero la única biyección que respeta las implementaciones es `f`, y el paso
  `p - ε∇E` no conmuta con `f` (multiplica el gradiente por `c` de un lado y por `1/c` del otro;
  ver `notas/libro/.../Libro - 06 - Categorical Deep Learning.md`, «POSIBLE ERROR»). Ejemplo
  concreto (issue #71): parámetro y salida reales, `e(x, y) = (x - y)²/2`, `ε = 1`,
  `I(p, a) = p`, `I'(q, a) = q/2` y `f(p) = 2p`, un difeomorfismo. Con `p = 1` y objetivo
  `b = 0`, el primer aprendiz actualiza a `U(1, a, 0) = 0`; el segundo, desde `q = f(1) = 2`,
  actualiza a `2 - 1/2 = 3/2 ≠ f(0) = 0`. Representantes equivalentes según la fuente dan
  aprendices inequivalentes. El paso de gradiente sí conmuta con las isometrías afines
  (`f(p) = A p + v` con `A` ortogonal), así que `ParaMor.Equivalentes` usa `≃ᵃⁱ[ℝ]`. Es una
  relación más fina que la de la fuente: se prueba que `L` respeta esta reparametrización, no la
  de la fuente (que es falso). Por eso A5 enuncia leyes sobre representantes euclídeos módulo
  isometrías afines y **no** el funtor `Para → Learn` del Teorema III.2 tal como está publicado.
  El contraejemplo de escala está formalizado por separado en
  `LeanGaia.ReglaDelta.ReparametrizacionPorEscalaFalla`.
* **Fidelidad: no se enuncia porque es falsa.** Con `k = 1`, `k' = 2` e `I(p, a) = I'(p', a) = a`
  (implementación que no depende de los parámetros), las imágenes por `L` son equivalentes en
  `Learn` (`U = id`, misma `r`, y `ℝ` y `ℝ²` están en biyección como conjuntos), pero los pares no
  son equivalentes en `Para` con ninguna de las tres relaciones (todas preservan la dimensión:
  no hay biyección diferenciable entre `ℝ` y `ℝ²`). Así que `L` no es fiel.
* **Inyectividad en objetos: se omite.** Es expresable en este modelo: en Lean los objetos de
  `Learn` son tipos y la afirmación es `Function.Injective (fun n : ℕ => Rn n)`. Se deja fuera
  porque dice algo sobre la igualdad de tipos (`EuclideanSpace ℝ (Fin n) = EuclideanSpace ℝ
  (Fin m)` para tipos equipotentes), no sobre la retropropagación, y no está claro que se pueda
  demostrar en Lean; en teoría de conjuntos es inmediata y no tiene contenido.
* **Monoidal fuerte y simétrico.** Los isomorfismos de comparación `ℝⁿ × ℝᵐ ≅ ℝⁿ⁺ᵐ` son
  `deBiyeccion (comparacion n m)`. Se enuncia: `L` respeta identidades y composición; conmuta
  con el producto paralelo módulo la comparación; manda la simetría de `Para` a la de `Learn`
  módulo la comparación; y manda cada reindexación de coordenadas sin parámetros (de la que
  salen asociador y unitores de `Para`) al aprendiz de la biyección correspondiente, lo que da
  la coherencia de la estructura monoidal de `L`.
* **Hipótesis del teorema.** Las de Fong et al.: `ε > 0`, `e` diferenciable como función de
  `ℝ × ℝ` y `y ↦ ∂e/∂x (x₀, y)` biyectiva para todo `x₀`; cada morfismo de `Para` que aparece,
  diferenciable. `∂e/∂x (x₀, y)` es `deriv (fun x ↦ e x y) x₀`; la inversa `f_a` se define con
  `Function.invFun`, que es la inversa cuando la función es biyectiva. El gradiente es el de
  Mathlib en `EuclideanSpace` (vale cero donde no hay derivada; con las hipótesis no pasa).

## En qué difiere de la fuente

Otra lectura, y más débil en lo que omite:

* **Otro dominio.** La fuente afirma un funtor desde `Para` cociente por difeomorfismos (libro)
  o por biyecciones diferenciables (Fong et al.). Ese enunciado es falso (contraejemplo arriba).
  A5 enuncia las leyes de `L` sobre representantes euclídeos módulo isometrías afines, una
  reparametrización más fina; no afirma nada sobre el cociente publicado.
* **Omite** que `L` sea fiel (es falso) y que sea inyectivo en objetos (expresable, pero se deja
  fuera; ver arriba). No dice que `Para` sea una categoría.

Lo que sí coincide con la fuente: la relación completa en `Learn`, `Learn` monoidal simétrica, y
las fórmulas de `U_I` y `r_I` con las derivadas de Fong et al.
-/

namespace LeanGaia.Retropropagacion

open scoped Gradient

universe u

/-! ## `Learn` -/

/-- **Aprendiz** `A → B` (Fong–Spivak–Tuyéras, Def. II.1; Mahadevan, *Categories for AGI*,
Def. 31, p. 65): un espacio de parámetros `P`, una implementación `I : P × A → B`, una
actualización `U : P × A × B → P` y un pedido (*request*) `r : P × A × B → A`. Las funciones van
currificadas. Mathlib no tiene aprendices. -/
structure Aprendiz (A B : Type u) : Type (u + 1) where
  /-- Espacio de parámetros. -/
  P : Type u
  /-- Implementación `I : P × A → B`. -/
  I : P → A → B
  /-- Actualización `U : P × A × B → P`. -/
  U : P → A → B → P
  /-- Pedido `r : P × A × B → A`. -/
  r : P → A → B → A

namespace Aprendiz

variable {A B C D A' B' C' D' : Type u}

/-- **Equivalencia completa de aprendices** (Fong–Spivak–Tuyéras, §II, p. 4, párrafo
inmediatamente anterior a la Prop. II.4, y *Categories for AGI*, Def. 31).
Hay una biyección `f : P → P'` con `I'(f p, a) = I(p, a)`,
`U'(f p, a, b) = f (U(p, a, b))` y `r'(f p, a, b) = r(p, a, b)`. Compara las tres funciones,
no sólo la implementación. -/
def Equivalentes (L L' : Aprendiz A B) : Prop :=
  ∃ f : L.P ≃ L'.P, ∀ p a b,
    L'.I (f p) a = L.I p a ∧ L'.U (f p) a b = f (L.U p a b) ∧ L'.r (f p) a b = L.r p a b

/-- **Aprendiz de una biyección** `e : A ≃ B`, sin parámetros: implementación `e`, actualización
trivial y pedido `r(a, b) = e⁻¹ b`. Para `e = id` es la identidad de `Learn`, `(ℝ⁰, id, !, π₂)`,
y para `e` el intercambio es la simetría `(ℝ⁰, σ, !, σ ∘ π)` (Fong et al., Prop. II.4); en
general da los asociadores y unitores de `Learn`. -/
def deBiyeccion (e : A ≃ B) : Aprendiz A B where
  P := PUnit
  I _ a := e a
  U p _ _ := p
  r _ _ b := e.symm b

/-- **Identidad** de `Learn` (Fong et al., Prop. II.4): `(ℝ⁰, id, !, π₂)`, con `PUnit` como
espacio de parámetros de un punto. -/
def id (A : Type u) : Aprendiz A A := deBiyeccion (Equiv.refl A)

/-- **Composición** de aprendices según Fong et al., Prop. II.4, apartado a), y
*Categories for AGI*, pp. 65–66. Para `(P, I, U, r) : A → B` y `(Q, J, V, s) : B → C`,
el aprendiz compuesto es `(P × Q, I·J, U·V, r·s)` con
`(I·J)(p, q, a) = J(q, I(p, a))`,
`(U·V)(p, q, a, c) = (U(p, a, s(q, I(p, a), c)), V(q, I(p, a), c))` y
`(r·s)(p, q, a, c) = r(p, a, s(q, I(p, a), c))`. -/
def comp (L : Aprendiz A B) (M : Aprendiz B C) : Aprendiz A C where
  P := L.P × M.P
  I pq a := M.I pq.2 (L.I pq.1 a)
  U pq a c := (L.U pq.1 a (M.r pq.2 (L.I pq.1 a) c), M.U pq.2 (L.I pq.1 a) c)
  r pq a c := L.r pq.1 a (M.r pq.2 (L.I pq.1 a) c)

/-- **Producto paralelo** de aprendices (Fong et al., Prop. II.4): para `(P, I, U, r) : A → B`
y `(Q, J, V, s) : C → D`, el aprendiz `(P × Q, I‖J, U‖V, r‖s) : A × C → B × D` que actúa en
cada componente. -/
def tensor (L : Aprendiz A B) (M : Aprendiz C D) : Aprendiz (A × C) (B × D) where
  P := L.P × M.P
  I pq ac := (L.I pq.1 ac.1, M.I pq.2 ac.2)
  U pq ac bd := (L.U pq.1 ac.1 bd.1, M.U pq.2 ac.2 bd.2)
  r pq ac bd := (L.r pq.1 ac.1 bd.1, M.r pq.2 ac.2 bd.2)

end Aprendiz

open Aprendiz

/-- **`Learn` es una categoría monoidal simétrica** (Fong–Spivak–Tuyéras, Prop. II.4;
*Categories for AGI*, Def. 31), enunciado sobre representantes módulo la equivalencia completa:

1. `Equivalentes` es una relación de equivalencia;
2. composición y producto paralelo la respetan;
3. la composición es asociativa y la identidad es neutra;
4. el producto paralelo es un bifuntor (`id ⊗ id ≈ id`, `(L·M) ⊗ (L'·M') ≈ (L ⊗ L')·(M ⊗ M')`);
5. los aprendices de biyecciones respetan composición y producto
   (`deBiyeccion (e ≫ e') ≈ deBiyeccion e · deBiyeccion e'`,
   `deBiyeccion e ⊗ deBiyeccion e' ≈ deBiyeccion (e × e')`);
6. el asociador, los unitores (con unidad `PUnit`) y la simetría, que son aprendices de
   biyecciones, son naturales.

De 5 y 6 salen los axiomas de coherencia (cada diagrama es `deBiyeccion` de un diagrama de
biyecciones que conmuta) y que las flechas estructurales son isomorfismos. -/
def LearnMonoidalSimetrica : Prop :=
  -- 1. relación de equivalencia
  (∀ A B : Type u, Equivalence (@Equivalentes A B)) ∧
  -- 2. compatibilidad
  (∀ (A B C : Type u) (L L' : Aprendiz A B) (M M' : Aprendiz B C),
    L.Equivalentes L' → M.Equivalentes M' → (L.comp M).Equivalentes (L'.comp M')) ∧
  (∀ (A B C D : Type u) (L L' : Aprendiz A B) (M M' : Aprendiz C D),
    L.Equivalentes L' → M.Equivalentes M' → (L.tensor M).Equivalentes (L'.tensor M')) ∧
  -- 3. categoría
  (∀ (A B C D : Type u) (L : Aprendiz A B) (M : Aprendiz B C) (N : Aprendiz C D),
    ((L.comp M).comp N).Equivalentes (L.comp (M.comp N))) ∧
  (∀ (A B : Type u) (L : Aprendiz A B),
    ((Aprendiz.id A).comp L).Equivalentes L ∧ (L.comp (Aprendiz.id B)).Equivalentes L) ∧
  -- 4. bifuntorialidad del producto
  (∀ A C : Type u, ((Aprendiz.id A).tensor (Aprendiz.id C)).Equivalentes (Aprendiz.id (A × C))) ∧
  (∀ (A B C A' B' C' : Type u) (L : Aprendiz A B) (M : Aprendiz B C) (L' : Aprendiz A' B')
      (M' : Aprendiz B' C'),
    ((L.comp M).tensor (L'.comp M')).Equivalentes ((L.tensor L').comp (M.tensor M'))) ∧
  -- 5. aprendices de biyecciones
  (∀ (A B C : Type u) (e : A ≃ B) (e' : B ≃ C),
    (deBiyeccion (e.trans e')).Equivalentes ((deBiyeccion e).comp (deBiyeccion e'))) ∧
  (∀ (A B C D : Type u) (e : A ≃ B) (e' : C ≃ D),
    ((deBiyeccion e).tensor (deBiyeccion e')).Equivalentes (deBiyeccion (e.prodCongr e'))) ∧
  -- 6. naturalidad del asociador, de los unitores y de la simetría
  (∀ (A B C A' B' C' : Type u) (L : Aprendiz A A') (M : Aprendiz B B') (N : Aprendiz C C'),
    (((L.tensor M).tensor N).comp (deBiyeccion (Equiv.prodAssoc A' B' C'))).Equivalentes
      ((deBiyeccion (Equiv.prodAssoc A B C)).comp (L.tensor (M.tensor N)))) ∧
  (∀ (A B : Type u) (L : Aprendiz A B),
    (((Aprendiz.id PUnit).tensor L).comp (deBiyeccion (Equiv.punitProd B))).Equivalentes
      ((deBiyeccion (Equiv.punitProd A)).comp L) ∧
    ((L.tensor (Aprendiz.id PUnit)).comp (deBiyeccion (Equiv.prodPUnit B))).Equivalentes
      ((deBiyeccion (Equiv.prodPUnit A)).comp L)) ∧
  (∀ (A B C D : Type u) (L : Aprendiz A B) (M : Aprendiz C D),
    ((L.tensor M).comp (deBiyeccion (Equiv.prodComm B D))).Equivalentes
      ((deBiyeccion (Equiv.prodComm A C)).comp (M.tensor L)))

/-! ## `Para` -/

/-- El espacio euclídeo `ℝⁿ`, con su producto interno (Mathlib: `EuclideanSpace ℝ (Fin n)`). -/
abbrev Rn (n : ℕ) : Type := EuclideanSpace ℝ (Fin n)

/-- Partición `ℝᵏ⁺ˡ ≅ ℝᵏ × ℝˡ`: las primeras `k` coordenadas a la izquierda, las últimas `l` a
la derecha (Mathlib: `EuclideanSpace.finAddEquivProd`). Es la identificación
`ℝᵏ × ℝˡ = ℝᵏ⁺ˡ` de la fuente. -/
noncomputable abbrev partir {k l : ℕ} : Rn (k + l) ≃L[ℝ] Rn k × Rn l :=
  EuclideanSpace.finAddEquivProd

/-- Inversa de `partir`: juntar `x ∈ ℝᵏ` e `y ∈ ℝˡ` en `ℝᵏ⁺ˡ`. -/
noncomputable def juntar {k l : ℕ} (x : Rn k) (y : Rn l) : Rn (k + l) :=
  partir.symm (x, y)

/-- **Representante de un morfismo de `Para`** `ℝⁿ → ℝᵐ` (Fong et al., Def. III.1;
*Categories for AGI*, Def. 32): un espacio de parámetros `ℝᵏ` y una implementación
`I : ℝᵏ × ℝⁿ → ℝᵐ` (currificada). La diferenciabilidad es una hipótesis aparte,
`ParaMor.Diferenciable`. Mathlib no tiene `Para`. -/
structure ParaMor (n m : ℕ) where
  /-- Dimensión del espacio de parámetros `ℝᵏ`. -/
  k : ℕ
  /-- Implementación `I : ℝᵏ × ℝⁿ → ℝᵐ`. -/
  I : Rn k → Rn n → Rn m

namespace ParaMor

variable {n m l n' m' : ℕ}

/-- La implementación es diferenciable como función de `ℝᵏ × ℝⁿ` (de las dos variables a la
vez), como pide la fuente. -/
def Diferenciable (F : ParaMor n m) : Prop :=
  Differentiable ℝ (fun x : Rn F.k × Rn n => F.I x.1 x.2)

/-- **Reparametrización** (lectura propia, ver el docstring del módulo): `(ℝᵏ, I)` y
`(ℝᵏ', I')` son equivalentes si hay una isometría afín biyectiva `f : ℝᵏ → ℝᵏ'` con
`I'(f p, a) = I(p, a)`. La fuente pide un difeomorfismo (libro) o una biyección diferenciable
(Fong et al.); con ésas, `L_{ε,e}` no está bien definido. -/
def Equivalentes (F F' : ParaMor n m) : Prop :=
  ∃ f : Rn F.k ≃ᵃⁱ[ℝ] Rn F'.k, ∀ p a, F'.I (f p) a = F.I p a

/-- **Identidad** de `Para`: sin parámetros (`ℝ⁰`), `I(p, a) = a`. -/
def id (n : ℕ) : ParaMor n n := ⟨0, fun _ a => a⟩

/-- **Composición** de `Para` (Fong et al., Def. III.1; *Categories for AGI*, Def. 32): para
`(ℝᵏ, I) : ℝⁿ → ℝᵐ` y `(ℝˡ, J) : ℝᵐ → ℝʲ`, el par `(ℝᵏ⁺ˡ, I·J)` con
`(I·J)(p, q, a) = J(q, I(p, a))`. -/
noncomputable def comp (F : ParaMor n m) (G : ParaMor m l) : ParaMor n l :=
  ⟨F.k + G.k, fun pq a => G.I (partir pq).2 (F.I (partir pq).1 a)⟩

/-- **Producto paralelo** de `Para` (Fong et al., Def. III.1; *Categories for AGI*, Def. 32):
`(I‖J)(p, q, a, c) = (I(p, a), J(q, c))`, con `ℝⁿ ⊗ ℝⁿ' = ℝⁿ⁺ⁿ'`. -/
noncomputable def tensor (F : ParaMor n m) (G : ParaMor n' m') : ParaMor (n + n') (m + m') :=
  ⟨F.k + G.k, fun pq ac =>
    juntar (F.I (partir pq).1 (partir ac).1) (G.I (partir pq).2 (partir ac).2)⟩

/-- **Simetría** de `Para`: sin parámetros, `σ(a, b) = (b, a)` en `ℝⁿ⁺ᵐ → ℝᵐ⁺ⁿ`. -/
noncomputable def simetria (n m : ℕ) : ParaMor (n + m) (m + n) :=
  ⟨0, fun _ ab => juntar (partir ab).2 (partir ab).1⟩

/-- **Reindexación de coordenadas** por una biyección `π : Fin n ≃ Fin m`, sin parámetros:
`x ↦ (x_{π⁻¹ j})_j` (Mathlib: `LinearIsometryEquiv.piLpCongrLeft`). Asociador y unitores de
`Para` son reindexaciones. -/
noncomputable def reindexar (π : Fin n ≃ Fin m) : ParaMor n m :=
  ⟨0, fun _ x => LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π x⟩

end ParaMor

/-! ## El funtor `L_{ε,e}` -/

/-- La biyección de comparación `ℝⁿ × ℝᵐ ≅ ℝⁿ⁺ᵐ` (inversa de `partir`). -/
noncomputable def comparacion (n m : ℕ) : Rn n × Rn m ≃ Rn (n + m) :=
  (partir (k := n) (l := m)).symm.toHomeomorph.toEquiv

/-- `f_{x₀}`: inversa de `y ↦ ∂e/∂x (x₀, y)`, con `∂e/∂x (x₀, y) = deriv (fun x ↦ e x y) x₀`
(Fong et al., Teorema III.2). Se toma `Function.invFun`, que es la inversa cuando la función es
biyectiva (hipótesis del teorema). -/
noncomputable def inversaParcial (e : ℝ → ℝ → ℝ) (x₀ : ℝ) : ℝ → ℝ :=
  Function.invFun fun y => deriv (fun x => e x y) x₀

/-- **Error total** `E_I(p, a, b) = ∑ⱼ e(I_j(p, a), b_j)` (Fong et al., Teorema III.2). -/
def errorTotal {n m : ℕ} (e : ℝ → ℝ → ℝ) (F : ParaMor n m) (p : Rn F.k) (a : Rn n)
    (b : Rn m) : ℝ :=
  ∑ j, e (F.I p a j) (b j)

/-- **Retropropagación** `L_{ε,e}` sobre representantes (Fong–Spivak–Tuyéras, Teorema III.2;
*Categories for AGI*, pp. 66–67): manda `(ℝᵏ, I)` al aprendiz `(ℝᵏ, I, U_I, r_I)` con

* `U_I(p, a, b) = p - ε ∇_p E_I(p, a, b)`,
* `r_I(p, a, b) = f_a(∇_a E_I(p, a, b))`, donde `f_a` aplica en la coordenada `i` la inversa de
  `∂e/∂x (a_i, -)`.

El gradiente es `gradient` de Mathlib en `EuclideanSpace`. -/
noncomputable def retropropagacion {n m : ℕ} (ε : ℝ) (e : ℝ → ℝ → ℝ) (F : ParaMor n m) :
    Aprendiz (Rn n) (Rn m) where
  P := Rn F.k
  I := F.I
  U p a b := p - ε • ∇ (fun p' => errorTotal e F p' a b) p
  r p a b := WithLp.toLp 2 fun i =>
    inversaParcial e (a i) (∇ (fun a' => errorTotal e F p a' b) a i)

/-- **Leyes de la retropropagación sobre representantes euclídeos, módulo isometrías afines.**
Son las leyes de funtor monoidal simétrico fuerte de `L_{ε,e}` (Fong–Spivak–Tuyéras,
Teorema III.2; *Categories for AGI*, pp. 66–67), pero con la reparametrización de `Para` por
isometrías afines y no por difeomorfismos o biyecciones diferenciables como en la fuente (con
ésas `L` no está bien definido; ver el docstring del módulo). No afirma fidelidad ni
inyectividad en objetos. Para `ε > 0` y `e : ℝ × ℝ → ℝ`
diferenciable con `y ↦ ∂e/∂x (x₀, y)` biyectiva para todo `x₀`, y morfismos de `Para`
diferenciables, `L = retropropagacion ε e` cumple, módulo la equivalencia completa de `Learn`:

1. respeta la reparametrización por isometrías afines (está bien definido en el cociente por
   isometrías afines, no en el de la fuente);
2. `L(id) ≈ id`;
3. `L(F·G) ≈ L(F)·L(G)` (la regla de la cadena: el pedido de `G` es lo que actualiza a `F`);
4. `c · L(F ‖ G) ≈ (L F ⊗ L G) · c`, con `c` la comparación `ℝⁿ × ℝⁿ' ≅ ℝⁿ⁺ⁿ'`;
5. `c · L(σ) ≈ σ · c`: manda la simetría de `Para` a la de `Learn`;
6. manda cada reindexación de coordenadas al aprendiz de su biyección (de esto y de 4 sale la
   coherencia con asociadores y unitores). -/
def RetropropagacionFuntor : Prop :=
  ∀ (ε : ℝ) (e : ℝ → ℝ → ℝ), 0 < ε → Differentiable ℝ (Function.uncurry e) →
    (∀ x₀ : ℝ, Function.Bijective fun y => deriv (fun x => e x y) x₀) →
    -- 1. bien definido
    (∀ (n m : ℕ) (F F' : ParaMor n m), F.Diferenciable → F'.Diferenciable →
      F.Equivalentes F' → (retropropagacion ε e F).Equivalentes (retropropagacion ε e F')) ∧
    -- 2. identidades
    (∀ n : ℕ, (retropropagacion ε e (ParaMor.id n)).Equivalentes (Aprendiz.id (Rn n))) ∧
    -- 3. composición
    (∀ (n m l : ℕ) (F : ParaMor n m) (G : ParaMor m l), F.Diferenciable → G.Diferenciable →
      (retropropagacion ε e (F.comp G)).Equivalentes
        ((retropropagacion ε e F).comp (retropropagacion ε e G))) ∧
    -- 4. producto paralelo (monoidal fuerte)
    (∀ (n m n' m' : ℕ) (F : ParaMor n m) (G : ParaMor n' m'), F.Diferenciable →
      G.Diferenciable →
      ((deBiyeccion (comparacion n n')).comp (retropropagacion ε e (F.tensor G))).Equivalentes
        (((retropropagacion ε e F).tensor (retropropagacion ε e G)).comp
          (deBiyeccion (comparacion m m')))) ∧
    -- 5. simetría
    (∀ n m : ℕ,
      ((deBiyeccion (comparacion n m)).comp (retropropagacion ε e (ParaMor.simetria n m))).Equivalentes
        ((deBiyeccion (Equiv.prodComm (Rn n) (Rn m))).comp (deBiyeccion (comparacion m n)))) ∧
    -- 6. reindexaciones
    (∀ (n m : ℕ) (π : Fin n ≃ Fin m),
      (retropropagacion ε e (ParaMor.reindexar π)).Equivalentes
        (deBiyeccion (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π).toEquiv))

/-- **A5. `Learn` y la retropropagación.**

Enunciado informal (objetivo A5 de `hoja-de-ruta.toml`): `Learn`, con la relación de
equivalencia completa entre aprendices, es una categoría monoidal simétrica, y la
retropropagación `L_{ε,e}`, definida con gradientes y con la inversa de `∂e/∂x`, cumple las
leyes de funtor monoidal simétrico fuerte sobre representantes euclídeos de `Para` módulo
isometrías afines.

Fuente: Fong–Spivak–Tuyéras, Prop. II.4 y Teorema III.2; Mahadevan, *Categories for AGI*,
Defs. 31–32 y pp. 66–67. La primera mitad es la Prop. II.4. La segunda **no** es el Teorema III.2
tal como está publicado: éste afirma un funtor desde `Para` cociente por biyecciones
diferenciables (o difeomorfismos, en el libro), y con esa reparametrización `L` no está bien
definido (véase `LeanGaia.ReglaDelta.ReparametrizacionPorEscalaFalla`). Además se omiten
la fidelidad (es falsa) y la inyectividad en objetos (expresable como
`Function.Injective (fun n : ℕ => Rn n)`, pero se deja fuera).

Formalización: `LearnMonoidalSimetrica ∧ RetropropagacionFuntor`. -/
def RetropropagacionFuntorial : Prop :=
  LearnMonoidalSimetrica.{u} ∧ RetropropagacionFuntor

end LeanGaia.Retropropagacion
