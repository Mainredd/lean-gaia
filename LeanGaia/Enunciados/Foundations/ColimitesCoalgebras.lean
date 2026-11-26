import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Limits.Creates

/-!
# Q6.1. Colímites de coálgebras (enunciado)

Paso de la pregunta abierta P6 («Reporte sobre GAIA», §5.3: relación entre objetos
simpliciales en `Coalg(F)` y diagramas `M : (Δ/X)ᵒᵖ → Coalg(F)`). Para comparar las dos
construcciones, la coálgebra de un grado se arma sumando las de sus símplices; este paso
previo dice que esa suma (y cualquier colímite) se calcula en la categoría base.

El informe no enuncia este resultado: lo motiva (§5.3, diagramas sobre los símplices de
un conjunto simplicial), y el enunciado es reconstrucción propia. Lo que afirma la fuente
clásica es el caso `C = Set`: Rutten, *Universal coalgebra: a theory of systems*,
Theoret. Comput. Sci. 249 (2000), Teorema 4.5 (§4.4, p. 29), dice que el olvido de las
coálgebras de un endofuntor de **Set** crea colímites. La extensión a una categoría base
`C` cualquiera, con el colímite subyacente dado, es la generalización categórica que pide
el objetivo; es dual de que el olvido de las álgebras de un endofuntor crea límites.

Mathlib tiene `Endofunctor.Coalgebra F` y su olvido `Coalgebra.forget F`, pero no sus
colímites. Los análogos que sí están son `Monad.forgetCreatesLimits` (álgebras de una
mónada) y `Comonad.forgetCreatesColimits` (coálgebras de una comónada, que pide además que
la comónada preserve el colímite; acá no hace falta ninguna hipótesis sobre `F`).
-/

namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe w w' v u

/-- El cocono de coálgebras que resulta de dotar al vértice de un cocono `c` de
`D ⋙ Coalgebra.forget F` de una estructura `str : c.pt ⟶ F.obj c.pt` que hace de cada
inclusión `c.ι.app j` un morfismo de coálgebras (hipótesis `h`).

Definición auxiliar del enunciado, sin contenido matemático propio: sólo empaqueta
`(c.pt, str)` y las inclusiones de `c` como un `Cocone D`. No existe en Mathlib, porque
Mathlib no trata los colímites de `Coalgebra F`. -/
def coconoLevantado {C : Type u} [Category.{v} C] {F : C ⥤ C} {J : Type w} [Category.{w'} J]
    (D : J ⥤ Coalgebra F)
    (c : Cocone (D ⋙ Coalgebra.forget F)) (str : c.pt ⟶ F.obj c.pt)
    (h : ∀ j, (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str) : Cocone D where
  pt := ⟨c.pt, str⟩
  ι :=
    { app := fun j => ⟨c.ι.app j, h j⟩
      naturality := fun _ _ f => by
        ext
        simpa using c.w f }

/-- **Q6.1. Colímites de coálgebras.**

Enunciado informal: sea `F : C ⥤ C` un endofuntor cualquiera y
`U = Coalgebra.forget F : Coalgebra F ⥤ C` el olvido. `U` crea colímites:

1. (creación estricta) para toda categoría `J` y todo diagrama `D : J ⥤ Coalgebra F`, si
   un cocono `c` de `U ∘ D` es colímite en `C`, hay una única estructura
   `str : c.pt ⟶ F c.pt` que hace de cada inclusión `c.ι.app j` un morfismo de
   coálgebras, y con ella el cocono levantado `((c.pt, str), c.ι)` es colímite de `D` en
   `Coalgebra F`;
2. en el sentido de Mathlib, `U` crea colímites de todo tamaño
   (`CreatesColimitsOfSize`, que pide el levantamiento sólo salvo isomorfismo);
3. en particular, si `C` tiene colímites de forma `J`, también los tiene `Coalgebra F`,
   y `U` los preserva.

No hay ninguna hipótesis sobre `F`.

Fuente: el informe (§5.3) motiva el problema con diagramas sobre símplices, sin
enunciarlo. Rutten (2000), Teorema 4.5 (§4.4, p. 29), lo afirma sólo para coálgebras
sobre **Set**; la base `C` arbitraria, con el colímite subyacente dado, es generalización
categórica propia (reconstrucción). La fuente habla de categorías `J` pequeñas; acá `J`
es de cualquier tamaño (`J : Type w` con morfismos en `Type w'`), lo que es más general.

Las tres cláusulas hablan de la misma clase de diagramas: en Mathlib,
`CreatesColimitsOfSize.{v₁, u₁}` recibe primero el universo de los morfismos de `J` y
después el de sus objetos, así que la cláusula 2 es `CreatesColimitsOfSize.{w', w}`, y
de ella se proyecta `CreatesColimitsOfShape J (Coalgebra.forget F)` para el mismo
`J : Type w` con `[Category.{w'} J]` de las cláusulas 1 y 3.

El punto 2 no agrega contenido al punto 1, pero deja el resultado en la forma que usan
`hasColimit_of_created` y los objetivos siguientes (Q6.2). -/
def ColimitesDeCoalgebras : Prop :=
  ∀ (C : Type u) [Category.{v} C] (F : C ⥤ C),
    (∀ (J : Type w) [Category.{w'} J] (D : J ⥤ Coalgebra F)
        (c : Cocone (D ⋙ Coalgebra.forget F)), IsColimit c →
      (∃! str : c.pt ⟶ F.obj c.pt,
          ∀ j, (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str) ∧
      ∀ (str : c.pt ⟶ F.obj c.pt)
        (h : ∀ j, (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str),
        Nonempty (IsColimit (coconoLevantado D c str h))) ∧
    Nonempty (CreatesColimitsOfSize.{w', w} (Coalgebra.forget F)) ∧
    (∀ (J : Type w) [Category.{w'} J], HasColimitsOfShape J C →
      HasColimitsOfShape J (Coalgebra F) ∧
        PreservesColimitsOfShape J (Coalgebra.forget F))

end LeanGaia.Coalgebras
