import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.FinCategory.Basic
import Mathlib.CategoryTheory.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.HasPullback
import Mathlib.CategoryTheory.Limits.Shapes.Terminal

/-!
# Q16.4. Preservar pullbacks alcanza para ensamblar diagramas conexos finitos (enunciado)

Fuentes:

* «Reporte sobre GAIA» (documento de trabajo), §5.6 («Compatibilidad local y ensamblaje
  global»): «Si el endofuntor `F` preserva el pullback correspondiente, se puede construir una
  estructura coalgebraica sobre `P` compatible con las proyecciones», y la pregunta «¿La
  compatibilidad por pares es suficiente para la compatibilidad global?». §7, T5
  («Levantamiento de dinámicas sobre límites»).
* El punto (1) es un hecho conocido (folklore): en una categoría con objeto terminal, un funtor
  preserva pullbacks si y sólo si preserva límites conexos finitos. Contexto: Paré, *Simply
  connected limits* (Canad. J. Math. 42, 1990); Carboni y Johnstone, *Connected limits, familial
  representability and Artin glueing* (Math. Structures Comput. Sci. 5, 1995).

Objetivo Q16.4 de `hoja-de-ruta.toml`, cuarto paso de la pregunta abierta P16. Depende de T5
(`LeanGaia.Limites.DinamicasSobreLimites`).

## Lo que dice la fuente

El informe da la hipótesis para un par de módulos `P₁ ⟶ P₁₂ ⟵ P₂` («si `F` preserva el pullback
correspondiente») y pregunta si lo que vale por pares alcanza para el ensamblaje global. No
afirma nada sobre diagramas con más de dos módulos ni sobre límites conexos. Los dos puntos de
este enunciado son reconstrucción propia: el (1) es el hecho folklórico aplicado a la hipótesis
del informe, y el (2) es su consecuencia para coálgebras por T5.

## Qué hay en Mathlib

`Limits.preservesFiniteLimits_of_preservesTerminal_and_pullbacks` (preservar terminal y
pullbacks da todos los límites finitos), `Over.post`, `Over.equivalenceOfIsTerminal`,
`Over.preservesLimitsOfShape_forget_of_isConnected` y
`Over.createsLimitsOfShapeForgetOfIsConnected` (el olvido de una rebanada preserva y crea
límites conexos). No está el enunciado «preservar pullbacks implica preservar límites conexos
finitos» (sin pedir el terminal), ni límites de coálgebras de un endofuntor (ver T5). No se
define nada nuevo: todo el enunciado usa `IsConnected`, `FinCategory`, `HasTerminal`,
`HasPullbacks`, `PreservesLimitsOfShape`, `HasLimitsOfShape`, `Endofunctor.Coalgebra` y
`Coalgebra.forget`.

## Decisiones de formalización (reconstrucción propia)

* **«`C` con objeto terminal y pullbacks»** es `[HasTerminal C] [HasPullbacks C]`. El terminal
  se le pide a `C`, no a `F`: no hay hipótesis de que `F` lo preserve.
* **«`F` preserva pullbacks»** es `PreservesLimitsOfShape WalkingCospan F`, igual que en Q15.1
  (`LeanGaia.PreservacionFuntorAprendiz.FuntorAprendizPreservaPullbacks`, punto 1): así el
  enunciado se aplica sin traducción al funtor de aprendices.
* **«`J` finita y conexa»** es `[SmallCategory J] [FinCategory J] [IsConnected J]` con
  `J : Type w` en un universo cualquiera (`FinCategory` de Mathlib pide una categoría pequeña:
  objetos y morfismos en el mismo universo). `IsConnected` incluye que `J` no es vacía; por eso
  el objeto terminal (límite del diagrama vacío) queda afuera, como debe ser.
* **Punto (1)** es `PreservesLimitsOfShape J F` para toda `J` así. Los casos que nombra el
  objetivo son instancias y no se enuncian aparte: los igualadores son `J = WalkingParallelPair`
  (Mathlib tiene `IsConnected WalkingParallelPair` y su `FinCategory`), y un ciclo finito de
  módulos e interfaces es un diagrama sobre un poset finito conexo (el zigzag
  `M₁ ⟶ I₁ ⟵ M₂ ⟶ ⋯ ⟵ M₁`), que es una `J` finita y conexa.
* **Punto (2)** se enuncia de dos maneras, que dicen lo mismo:
  - con las clases de Mathlib: `HasLimitsOfShape J (Coalgebra F)` («todo `D : J ⥤ Coalg(F)`
    tiene límite») y `PreservesLimitsOfShape J (Coalgebra.forget F)` («el olvido lo preserva»).
    Acá «límite en `Coalg(F)`» es el `IsLimit` de Mathlib, no una propiedad escrita a mano;
  - explícita, con la conclusión de T5 copiada tal cual: para todo cono límite `c` del
    diagrama subyacente `D ⋙ Coalgebra.forget F`, hay una única estructura `str` sobre `c.pt`
    compatible con las proyecciones, y con ella `(c.pt, str)` tiene la propiedad universal del
    límite de `D`. La diferencia con T5 es exactamente la que pide el objetivo: no está la
    hipótesis `PreservesLimit (D ⋙ Coalgebra.forget F) F`, que sale del punto (1).
  La segunda forma da la unicidad literal de la estructura (la primera sólo la da salvo
  isomorfismo a primera vista) y la primera da las instancias que usa quien siga trabajando
  con Mathlib. Que haya un cono límite `c` en `C` no es hipótesis de fondo: `C` tiene límites
  finitos (`hasFiniteLimits_of_hasTerminal_and_pullbacks`).

## En qué difiere de la fuente y del objetivo

* Respecto del informe: es más fuerte y más general. El informe sólo trata el pullback de un
  par y deja la pregunta global abierta.
* Respecto del enunciado informal del objetivo: es el mismo, con `F` endofuntor. No se
  formalizan como puntos aparte las frases de la interpretación: «vale para el funtor de
  aprendices `F_{A,B}`» es instanciar este enunciado con el punto 1 de Q15.1 (en `Type u`, que
  tiene terminal y pullbacks); «conexa no se puede quitar» es el punto 3 de Q15.1 (`F_{A,B}` no
  preserva `PUnit × PUnit`, un límite finito no conexo); y «un ciclo puede obstruir que haya
  estados globales» es Q16.2 y Q16.3. Tampoco se enuncia la recíproca de (1) (preservar límites
  conexos finitos implica preservar pullbacks), que es inmediata porque `WalkingCospan` es
  finita y conexa.
* El punto (1) vale igual para un funtor `F : C ⥤ D` entre categorías distintas, con la misma
  prueba; se enuncia para endofuntores porque es lo que pide el objetivo y lo que usa (2).
-/

namespace LeanGaia.LimitesConexos

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe v u w

/-- **Q16.4. Preservar pullbacks alcanza para ensamblar diagramas conexos finitos.**

Enunciado informal (objetivo Q16.4 de `hoja-de-ruta.toml`): sea `C` una categoría con objeto
terminal y pullbacks, y `F : C ⥤ C` un endofuntor que preserva pullbacks (la hipótesis de T5
para ensamblar un par de módulos `P₁ ⟶ P₁₂ ⟵ P₂`). No se pide que `F` preserve el objeto
terminal. Entonces, para toda categoría `J` finita y conexa:

1. `F` preserva los límites de forma `J`. En particular preserva igualadores
   (`J = WalkingParallelPair`) y el límite de cualquier ciclo finito de módulos e interfaces.
2. Todo diagrama `D : J ⥤ Coalg(F)` tiene límite en `Coalg(F)`, y el olvido
   `Coalg(F) ⥤ C` lo preserva. Explícitamente (la conclusión de T5,
   `LeanGaia.Limites.DinamicasSobreLimites`, sin suponer que `F` preserva el límite): para
   todo cono límite `c` del diagrama subyacente `D ⋙ forget F` en `C`,
   - hay una única estructura de coálgebra `str : c.pt ⟶ F (c.pt)` compatible con las
     proyecciones, `str ≫ F (π_j) = π_j ≫ str_{D j}` para todo `j`;
   - con cualquier estructura compatible, `(c.pt, str)` es el límite de `D`: para toda
     coálgebra `W` y toda familia de morfismos de coálgebras `φ_j : W ⟶ D j` compatible con
     el diagrama, hay un único morfismo de coálgebras `ψ : W ⟶ (c.pt, str)` con
     `ψ ≫ π_j = φ_j` en `C`.

Interpretación: en cuanto a la dinámica, la hipótesis por pares alcanza para el ensamblaje
global de toda arquitectura conexa finita, con o sin ciclos.

Fuente: «Reporte sobre GAIA», §5.6 (la hipótesis «si el endofuntor `F` preserva el pullback
correspondiente» y la pregunta «¿La compatibilidad por pares es suficiente para la
compatibilidad global?») y §7 T5. El informe no afirma ninguno de los dos puntos. El (1) es un
hecho conocido (folklore; contexto en Paré 1990 y Carboni–Johnstone 1995); la aplicación a
coálgebras (2) es reconstrucción propia.

Diferencias con la fuente: más fuerte (el informe sólo trata el pullback de un par). Respecto
del objetivo: el mismo enunciado; el punto (2) va dos veces, con las clases de Mathlib y con la
propiedad universal explícita de T5. -/
def PullbacksAlcanzanParaLimitesConexosFinitos : Prop :=
  ∀ (C : Type u) [Category.{v} C] [HasTerminal C] [HasPullbacks C] (F : C ⥤ C)
    [PreservesLimitsOfShape WalkingCospan F]
    (J : Type w) [SmallCategory J] [FinCategory J] [IsConnected J],
    -- 1. `F` preserva los límites conexos finitos
    PreservesLimitsOfShape J F ∧
    -- 2. `Coalg(F)` tiene esos límites y el olvido los preserva…
    HasLimitsOfShape J (Coalgebra F) ∧
    PreservesLimitsOfShape J (Coalgebra.forget F) ∧
    -- … explícitamente: la conclusión de T5 para todo cono límite del diagrama subyacente
    ∀ (D : J ⥤ Coalgebra F) (c : Cone (D ⋙ Coalgebra.forget F)) (_ : IsLimit c),
      (∃! str : c.pt ⟶ F.obj c.pt,
        ∀ j : J, str ≫ F.map (c.π.app j) = c.π.app j ≫ (D.obj j).str) ∧
      (∀ str : c.pt ⟶ F.obj c.pt,
        (∀ j : J, str ≫ F.map (c.π.app j) = c.π.app j ≫ (D.obj j).str) →
        ∀ (W : Coalgebra F) (φ : ∀ j : J, W ⟶ D.obj j),
          (∀ (j j' : J) (f : j ⟶ j'), φ j ≫ D.map f = φ j') →
          ∃! ψ : W ⟶ Coalgebra.mk c.pt str,
            ∀ j : J, Coalgebra.Hom.f ψ ≫ c.π.app j = Coalgebra.Hom.f (φ j))

end LeanGaia.LimitesConexos
