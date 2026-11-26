import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Limits.Preserves.Basic

/-!
# T5. Dinámicas sobre límites (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §7, T5 («Levantamiento de dinámicas
sobre límites»): «Sea `D : J → Coalg(F)` un diagrama. Si su diagrama subyacente admite
límite en `C` y `F` preserva dicho límite, entonces el límite subyacente admite una
estructura coalgebraica compatible con sus proyecciones. Aplicar el resultado a diagramas
de módulos simpliciales. Prioridad: alta. Comprobar antes si Mathlib ya contiene el
resultado general.» El caso motivador es el de §5 del informe: el pullback
`P = P₁ ×_{P₁₂} P₂` de un diagrama de coálgebras `P₁ ⟶ P₁₂ ⟵ P₂`, que el informe
presenta como «instancia de resultados conocidos sobre límites de coalgebras bajo
condiciones de preservación».

Qué hay en Mathlib (relevado para este enunciado): la categoría
`CategoryTheory.Endofunctor.Coalgebra F` y su funtor de olvido `Coalgebra.forget F`
(ver T1, `LeanGaia.Coalgebras.CategoriaDeCoalgebras`), los conos y límites
(`Limits.Cone`, `Limits.IsLimit`) y la preservación (`Limits.PreservesLimit`). El
resultado general no está: Mathlib tiene límites para coálgebras de una *comónada*
(`CategoryTheory/Monad/Limits.lean`), que es otro objeto, y para coálgebras de un
endofuntor sólo trata el objeto terminal (lema de Lambek). No se define nada nuevo.

Decisiones de formalización (reconstrucción propia, no del informe):

* «Su diagrama subyacente» es `D ⋙ Coalgebra.forget F`; «admite límite en `C`» se
  expresa con un cono `c` de ese diagrama y una prueba `IsLimit c`.
* «`F` preserva dicho límite» es `PreservesLimit (D ⋙ Coalgebra.forget F) F` de Mathlib:
  `F` manda conos límite de ese diagrama en conos límite.
* «Compatible con sus proyecciones» es que cada proyección `c.π.app j` sea un morfismo de
  coálgebras hacia `D.obj j`, con la convención de Mathlib y de T1:
  `str ≫ F.map (c.π.app j) = c.π.app j ≫ (D.obj j).str`.
* El enunciado pide, además de la existencia que afirma el informe, dos cosas que el
  informe no escribe pero que forman parte del «resultado conocido» al que remite: que
  la estructura compatible es **única**, y que con ella el límite subyacente es un
  **límite en `Coalg(F)`** (propiedad universal escrita explícitamente, sin construir el
  cono en `Coalg(F)`). Sin la segunda parte, «compatible con las proyecciones» no diría
  que el ensamblado sea el estado global de los módulos, que es el uso que le da el
  informe en §5.
* La aplicación a «diagramas de módulos simpliciales» (segunda oración de T5) no está
  incluida: es un corolario para diagramas concretos, que depende de cómo se formalicen
  los módulos simpliciales (T2).
-/

namespace LeanGaia.Limites

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe v u w' w

/-- **T5. Dinámicas sobre límites.**

Enunciado informal (informe, §7 T5): sean `F : C ⥤ C` un endofuntor y `D : J ⥤ Coalg(F)`
un diagrama de coálgebras. Si el diagrama subyacente `D ⋙ forget F` tiene un cono límite
`c` en `C` y `F` preserva ese límite, entonces:

1. (informe) existe una estructura de coálgebra `str : c.pt ⟶ F (c.pt)` compatible con
   las proyecciones, es decir, `str ≫ F (π_j) = π_j ≫ str_{D j}` para todo `j`;
   (reconstrucción propia) y es la única con esa propiedad;
2. (reconstrucción propia) con cualquier estructura compatible, `(c.pt, str)` es un límite
   de `D` en `Coalg(F)`: para toda coálgebra `W` y toda familia de morfismos de
   coálgebras `φ_j : W ⟶ D j` compatible con el diagrama (`φ_j ≫ D f = φ_{j'}`), hay un
   único morfismo de coálgebras `ψ : W ⟶ (c.pt, str)` con `ψ ≫ π_j = φ_j` en `C`.

Diferencias con la fuente: más fuerte (agrega unicidad y la propiedad universal en
`Coalg(F)`); no incluye la aplicación a diagramas de módulos simpliciales. -/
def DinamicasSobreLimites : Prop :=
  ∀ (C : Type u) [Category.{v} C] (F : C ⥤ C) (J : Type w) [Category.{w'} J]
    (D : J ⥤ Coalgebra F) (c : Cone (D ⋙ Coalgebra.forget F)) (_ : IsLimit c)
    [PreservesLimit (D ⋙ Coalgebra.forget F) F],
    (∃! str : c.pt ⟶ F.obj c.pt,
      ∀ j : J, str ≫ F.map (c.π.app j) = c.π.app j ≫ (D.obj j).str) ∧
    (∀ str : c.pt ⟶ F.obj c.pt,
      (∀ j : J, str ≫ F.map (c.π.app j) = c.π.app j ≫ (D.obj j).str) →
      ∀ (W : Coalgebra F) (φ : ∀ j : J, W ⟶ D.obj j),
        (∀ (j j' : J) (f : j ⟶ j'), φ j ≫ D.map f = φ j') →
        ∃! ψ : W ⟶ Coalgebra.mk c.pt str,
          ∀ j : J, Coalgebra.Hom.f ψ ≫ c.π.app j = Coalgebra.Hom.f (φ j))

end LeanGaia.Limites
