import Mathlib.AlgebraicTopology.SimplicialSet.Basic
import Mathlib.CategoryTheory.Elements
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Functor.KanExtension.Basic

/-!
# Q6.3. Cuándo una coálgebra por grado viene de una por símplice (enunciado)

Paso de la pregunta abierta P6 («Reporte sobre GAIA», §5.3: «¿Bajo qué condiciones se
relacionan ambas construcciones?» y «¿Puede la segunda reconstruirse a partir de la primera
mediante fibras?»). Q6.2 (`LeanGaia.Coalgebras.CoalgebraPorGrado`) va de una coálgebra por
símplice a una por grado, por extensión de Kan izquierda a lo largo de `π : ∫X → Δᵒᵖ`.
Este paso dice qué objetos simpliciales en `Coalg(F)` se obtienen así: exactamente los que
se reparten sobre `X` en fibras que son subcoálgebras, y entonces las fibras mismas forman
la coálgebra por símplice.

El informe plantea la pregunta, no este resultado: el enunciado es reconstrucción propia.
Es la versión coalgebraica de la equivalencia entre diagramas sobre `∫X` y conjuntos
simpliciales sobre `X` (en Mathlib, `CategoryOfElements.costructuredArrowYonedaEquivalence`
y `overEquivPresheafCostructuredArrow`, sin coálgebras).

Lo que se usa de Mathlib: `SSet` (que es `SimplexCategoryᵒᵖ ⥤ Type w`), su categoría de
elementos `X.Elements` con `CategoryOfElements.π X`, `Endofunctor.Coalgebra F` con
`Coalgebra.forget F`, y `Functor.IsLeftKanExtension`. La única definición nueva es la
condición (b), `FibrasSubcoalgebras`, que es sólo una abreviatura del enunciado informal.
-/

namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor

universe w

/-- Condición (b) de Q6.3: las fibras de `q : US → X` son subcoálgebras.

Sean `F : Type w ⥤ Type w`, `S` un objeto simplicial en `Coalg(F)`, con conjunto
simplicial subyacente `US = S ⋙ Coalgebra.forget F` y estructuras
`c_n = (S.obj n).str : S_n → F(S_n)`, y `q : US ⟶ X` un morfismo de conjuntos
simpliciales. La condición dice: para todo `n`, todo `σ ∈ X_n` y todo `s ∈ S_n` con
`q_n(s) = σ`, `c_n(s)` está en la imagen de `F(ι_σ) : F(q_n⁻¹(σ)) → F(S_n)`, donde
`ι_σ = Subtype.val` es la inclusión de la fibra `q_n⁻¹(σ) = {t // q_n(t) = σ}`.

Definición propia (no está en Mathlib ni en la fuente con este nombre): es la condición
(b) del enunciado informal de Q6.3, escrita una vez para no repetirla. -/
def FibrasSubcoalgebras {F : Type w ⥤ Type w} {X : SSet.{w}}
    (S : SimplexCategoryᵒᵖ ⥤ Coalgebra F) (q : S ⋙ Coalgebra.forget F ⟶ X) : Prop :=
  ∀ (n : SimplexCategoryᵒᵖ) (σ : X.obj n) (s : (S.obj n).V), q.app n s = σ →
    (S.obj n).str s ∈
      Set.range (F.map (Subtype.val : {t : (S.obj n).V // q.app n t = σ} → (S.obj n).V))

/-- **Q6.3. Cuándo una coálgebra por grado viene de una por símplice.**

Enunciado informal: sean `F : Type → Type` un endofuntor, `X` un conjunto simplicial,
`π : ∫X → Δᵒᵖ` la proyección desde su categoría de elementos (como en Q6.2) y `S` un
objeto simplicial en `Coalg(F)`, con conjunto simplicial subyacente `US` y estructuras
`c_n : S_n → F(S_n)`. Son equivalentes:

* (a) `S ≅ Lan_π M` para algún `M : ∫X → Coalg(F)`;
* (b) hay un morfismo de conjuntos simpliciales `q : US → X` cuyas fibras son
  subcoálgebras (`FibrasSubcoalgebras S q`).

Para cada `q` fijo, sus fibras son subcoálgebras si y sólo si existe una presentación de Kan
cuyas inclusiones `M([n], σ) → S_n` son inyectivas y tienen imagen exactamente `q_n⁻¹(σ)`.
En tal caso se puede tomar como `M` el diagrama de las propias fibras.

Si `X` tiene un vértice `v`, la existencia de algún `q` con fibras estables vale para todo `S`.
En grado `n`, se envía todo `S_n` al símplice obtenido de `v` por el único mapa `[n] → [0]`.
Su fibra es todo `S_n` y las demás son vacías. El bicondicional para `q` fijo caracteriza
cuándo la descomposición prescrita por ese morfismo admite la estructura de coálgebra.

Fuente: informe §5.3 (pregunta P6). Reconstrucción propia (ver el docstring del módulo).

Decisiones de formalización:
* `F : Type w ⥤ Type w` y `X : SSet.{w}`, en el mismo universo, como pide el enunciado
  informal (la condición (b) usa elementos y fibras, así que la base es `Type`).
* «`S ≅ Lan_π M`» se escribe como «hay `α : M ⟶ π ⋙ S` que hace de `S` una extensión de
  Kan izquierda de `M` a lo largo de `π`» (`S.IsLeftKanExtension α`). Es lo mismo que un
  isomorfismo con `Lan_π M` (dos extensiones de Kan izquierdas son isomorfas, y una
  isomorfa a una de Kan lo es), pero no obliga a elegir `Lan_π` con instancias: los
  coproductos de `Coalg(F)` salen de Q6.1, que es otro enunciado.
* La imagen y la inyectividad de `α_([n], σ)` identifican a `M([n], σ)` con la fibra.
  La naturalidad de `α` da los operadores simpliciales restringidos. En sentido recíproco,
  la ecuación de morfismo de coálgebras de cada `α_([n], σ)` da (b) para ese mismo `q`. -/
def CoalgebraPorGradoDesdeFibras : Prop :=
  ∀ (F : Type w ⥤ Type w) (X : SSet.{w}) (S : SimplexCategoryᵒᵖ ⥤ Coalgebra F),
    ((∃ (M : X.Elements ⥤ Coalgebra F) (α : M ⟶ CategoryOfElements.π X ⋙ S),
        S.IsLeftKanExtension α) ↔
      ∃ q : S ⋙ Coalgebra.forget F ⟶ X, FibrasSubcoalgebras S q) ∧
    ∀ q : S ⋙ Coalgebra.forget F ⟶ X, FibrasSubcoalgebras S q ↔
      ∃ (M : X.Elements ⥤ Coalgebra F) (α : M ⟶ CategoryOfElements.π X ⋙ S),
        S.IsLeftKanExtension α ∧
        ∀ (n : SimplexCategoryᵒᵖ) (σ : X.obj n),
          Function.Injective (α.app ⟨n, σ⟩).f ∧
          Set.range (α.app ⟨n, σ⟩).f = {s | q.app n s = σ}

end LeanGaia.Coalgebras
