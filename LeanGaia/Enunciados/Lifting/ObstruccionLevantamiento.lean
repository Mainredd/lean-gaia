import Mathlib.AlgebraicTopology.SimplicialSet.Horn
import Mathlib.CategoryTheory.Endofunctor.Algebra

/-!
# T9. Obstrucciones al levantamiento (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §7, T9: «Construir un contraejemplo
explícito en el cual un problema de levantamiento admita solución en la categoría
subyacente, pero no en la categoría de coalgebras. El objetivo es demostrar que agregar la
dinámica introduce restricciones no triviales sobre el problema simplicial. Prioridad: muy
alta.» El contexto está en §5.5 del mismo informe («Levantamientos compatibles con
coalgebras»): «Al olvidar la dinámica, podemos obtener un problema de levantamiento en la
categoría de conjuntos simpliciales. […] ¿Cuándo un filler de los conjuntos simpliciales
subyacentes se levanta a un filler que también preserve la estructura coalgebraica? […] Un
levantamiento en la categoría subyacente no tiene por qué ser un morfismo de coalgebras. Si
el filler es una aplicación `ℓ : A → B`, debe verificarse adicionalmente
`c_B ∘ ℓ = F(ℓ) ∘ c_A`.» Y al final de §5.4: «sería interesante obtener un contraejemplo en
el que exista un filler simplicial, pero no un filler compatible con la dinámica
coalgebraica».

Qué hay en Mathlib (relevado para este enunciado): los conjuntos simpliciales `SSet`, el
símplice estándar `Δ[n]` (`SSet.stdSimplex`), los cuernos `Λ[n, k]` (`SSet.horn`, un
subcomplejo de `Δ[n]`) con su inclusión `Λ[n, k].ι`; la categoría de coálgebras
`Endofunctor.Coalgebra F` con su olvido `Coalgebra.forget F` (ver T1,
`LeanGaia.Coalgebras.CategoriaDeCoalgebras`); los cuadrados conmutativos y sus
levantamientos (`CommSq`, `CommSq.HasLift`). El contraejemplo no está.

Decisiones de formalización (reconstrucción propia, no del informe):

* **Categoría subyacente.** El informe habla del «problema simplicial» y, en §5.5, de un
  problema de levantamiento «en la categoría de conjuntos simpliciales». Se toma
  `C = SSet` (conjuntos simpliciales de Mathlib, en un universo cualquiera `u`).
* **Endofuntor.** Se fija `F = 𝟭 SSet`: una coálgebra es un conjunto simplicial `X` con un
  endomorfismo simplicial `X ⟶ X`, la dinámica de tiempo discreto `x ↦ T x` (§5.2 del
  informe), y un morfismo de coálgebras es un morfismo simplicial que conmuta con las
  dinámicas. El informe no fija `F`; para un enunciado existencial, fijar el endofuntor más
  simple hace el enunciado *más fuerte* que «existe `F` tal que…», y descarta testigos
  artificiales con un `F` hecho a medida.
* **Problema de levantamiento.** Siguiendo el esquema de §5.4 (`Λᵏ[n] → E`, `Δ[n] → B`,
  «completar el símplice»), el lado izquierdo del cuadrado es una inclusión de cuerno
  `Λ[n, k] ⟶ Δ[n]` que además es morfismo de coálgebras para dinámicas `a` sobre `Λ[n, k]`
  y `b` sobre `Δ[n]` (condición `a ≫ ι = ι ≫ b`). El lado derecho `p : X ⟶ Y` y los
  morfismos horizontales `f`, `g` son morfismos de coálgebras cualesquiera, y el cuadrado
  conmuta en `Coalg(𝟭)`. El informe no exige cuernos internos; no se exige `0 < k < n` (con
  esa restricción el enunciado sería más fuerte que lo que pide la fuente).
* **«Admite solución en la categoría subyacente»**: existe un morfismo simplicial
  `ℓ : Δ[n] ⟶ X` con `ι ≫ ℓ = f` y `ℓ ≫ p = g` sobre los morfismos subyacentes (es
  `CommSq.HasLift` del cuadrado imagen por el olvido). **«No admite solución en la categoría
  de coálgebras»**: no existe un morfismo de coálgebras `L : (Δ[n], b) ⟶ X` con `i ≫ L = f`
  y `L ≫ p = g` (es la negación de `CommSq.HasLift` del cuadrado en `Coalg(𝟭)`). Se escriben
  las dos condiciones de forma explícita, en vez de con `CommSq`, para que se lean sin
  desplegar definiciones.

La prueba da un testigo de dimensión cero. En dimensión uno se puede tomar `Λ[1, 0] = {0}`
con la identidad, `b` constante en `0`, y `X` el nervio del poset `[1]²` con dinámica
`T_X(s, t) = (0, t)`. En `Y = Δ[1]` se toma la dinámica constante en `0`. Con `p = min`,
`g = 𝟙` y `f(0) = (0, 0)`, el cuadrado tiene una única diagonal subyacente. El cuerno fija
`ℓ(0) = (0, 0)` y `min(ℓ(1)) = 1` fuerza `ℓ(1) = (1, 1)`. Esos extremos determinan una
única arista en el nervio del poset. La compatibilidad falla en el vértice `1`, donde
`T_X(ℓ(1)) = (0, 1) ≠ (0, 0) = ℓ(b(1))`. Q13.1 exige que cada cuadrado entre `i.f`
y `F.map p.f` tenga a lo sumo una diagonal. Al sustituir `g` por la constante en `0`,
`T_X ∘ ℓ` y `ℓ ∘ b` son dos diagonales distintas de ese otro cuadrado.
-/

namespace LeanGaia.Levantamiento

open CategoryTheory CategoryTheory.Endofunctor Simplicial

universe u

/-- **T9. Obstrucciones al levantamiento.**

Enunciado informal (informe, §7 T9, con el contexto de §5.4–§5.5): existe un problema de
levantamiento entre coálgebras del endofuntor identidad de los conjuntos simpliciales (un
conjunto simplicial con un endomorfismo es un sistema dinámico de tiempo discreto) que tiene
solución al olvidar la dinámica, pero no en la categoría de coálgebras. Concretamente,
existen

* un cuerno `Λ[n, k] ⊆ Δ[n]` y dinámicas `a` sobre `Λ[n, k]` y `b` sobre `Δ[n]` para las
  que la inclusión `ι` es morfismo de coálgebras (`a ≫ ι = ι ≫ b`), llamado `i`;
* coálgebras `X`, `Y`, y morfismos de coálgebras `p : X ⟶ Y`, `f : (Λ[n, k], a) ⟶ X`,
  `g : (Δ[n], b) ⟶ Y` con `f ≫ p = i ≫ g`,

tales que existe un morfismo simplicial `ℓ : Δ[n] ⟶ X` con `ι ≫ ℓ = f` y `ℓ ≫ p = g`
(sobre los morfismos subyacentes), pero no existe un morfismo de coálgebras
`L : (Δ[n], b) ⟶ X` con `i ≫ L = f` y `L ≫ p = g`.

Fijar `F = 𝟭` y pedir que el lado izquierdo sea una inclusión de cuerno es reconstrucción
propia y hace el enunciado más fuerte que la lectura literal de la fuente (que sólo pide
algún problema de levantamiento en alguna categoría de coálgebras). -/
def ObstruccionAlLevantamiento : Prop :=
  ∃ (n : ℕ) (k : Fin (n + 1))
    (a : (Λ[n, k] : SSet.{u}) ⟶ (Λ[n, k] : SSet.{u})) (b : (Δ[n] : SSet.{u}) ⟶ Δ[n])
    (hab : a ≫ Λ[n, k].ι = Λ[n, k].ι ≫ b)
    (X Y : Coalgebra (𝟭 SSet.{u})) (p : X ⟶ Y)
    (f : (⟨Λ[n, k], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ X)
    (g : (⟨Δ[n], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ Y),
    let i : (⟨Λ[n, k], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨Δ[n], b⟩ := ⟨Λ[n, k].ι, hab⟩
    f ≫ p = i ≫ g ∧
    (∃ ℓ : (Δ[n] : SSet.{u}) ⟶ X.V, Λ[n, k].ι ≫ ℓ = f.f ∧ ℓ ≫ p.f = g.f) ∧
    ¬ ∃ L : (⟨Δ[n], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ X, i ≫ L = f ∧ L ≫ p = g

end LeanGaia.Levantamiento
