import LeanGaia.Enunciados.Foundations.Retropropagacion
import Mathlib.CategoryTheory.Limits.Types.Pullbacks

/-!
# Q15.2. Ensamblaje de aprendices por pullback (enunciado)

Fuentes:

* «Reporte sobre GAIA» (documento de trabajo), §5.6 («Compatibilidad local y ensamblaje
  global»): «Consideremos un diagrama de coalgebras `P₁ ⟶ P₁₂ ⟵ P₂`. Un posible espacio de
  estados global es el pullback `P = P₁ ×_{P₁₂} P₂`. Si el endofuntor `F` preserva el pullback
  correspondiente, se puede construir una estructura coalgebraica sobre `P` compatible con las
  proyecciones. […] El objetivo no sería presentar ese hecho como un teorema nuevo, sino
  aplicarlo a la composición de módulos de aprendizaje e identificar cuándo las hipótesis son
  razonables.»
* Fong, Spivak y Tuyéras, *Backprop as Functor* (LICS 2019, arXiv 1711.10455), Def. II.1
  (aprendices `(P, I, U, r)`).

Objetivo Q15.2 de `hoja-de-ruta.toml`, segundo paso de la pregunta abierta P15. Usa `Aprendiz`
de A5 (`LeanGaia.Retropropagacion`).

## Lo que dice la fuente

El informe da el caso general (es T5, `LeanGaia.Limites.DinamicasSobreLimites`) y pide
«aplicarlo a la composición de módulos de aprendizaje». No escribe qué aprendiz resulta ni qué
les exige a los módulos. Todo lo explícito de este enunciado es reconstrucción propia: la
fórmula del aprendiz ensamblado, el punto (2) y la propiedad universal dicha con aprendices.

## Decisiones de formalización (reconstrucción propia)

* **«Preserva `I`, `U` y `r`» (`Preserva`).** Para `f : P → P'` son las tres ecuaciones
  `I'(f p, a) = I(p, a)`, `U'(f p, a, b) = f (U(p, a, b))` y `r'(f p, a, b) = r(p, a, b)`:
  literalmente el lado derecho del punto 2 de Q1.1
  (`LeanGaia.AprendicesCoalgebras.AprendicesComoCoalgebras`), que prueba que son las funciones
  subyacentes a los morfismos de coálgebras `coalgebraDe L ⟶ coalgebraDe L'` de `F_{A,B}`. El
  enunciado se escribe con estas ecuaciones y no con morfismos de
  `CategoryTheory.Endofunctor.Coalgebra`, como en el objetivo: es «T5 hecho explícito». Pasar de
  una forma a la otra es Q1.1.
* **El espacio de parámetros.** `P = {(p₁, p₂) : f₁ p₁ = f₂ p₂}` es
  `CategoryTheory.Limits.Types.PullbackObj f₁ f₂` de Mathlib (el subtipo del producto), y las
  proyecciones son `x ↦ x.1.1` y `x ↦ x.1.2`, las de `Limits.Types.pullbackCone`.
* **El aprendiz ensamblado (`ensamblado`).** Es una definición, con las fórmulas del objetivo:
  `I(x, a) = I₁(x₁, a)`, `U(x, a, b) = (U₁(x₁, a, b), U₂(x₂, a, b))` y `r(x, a, b) = r₁(x₁, a, b)`.
  Que `U` «queda en `P`» es parte de la definición: sale de que `f₁` y `f₂` preservan `U`
  (`f₁ (U₁(p₁, a, b)) = U₁₂(f₁ p₁, a, b) = U₁₂(f₂ p₂, a, b) = f₂ (U₂(p₂, a, b))`), y por eso la
  definición toma las dos hipótesis `Preserva`. En `I` y `r` se elige el módulo 1; por el punto
  (2) da lo mismo elegir el 2.
* **Unicidad en (1).** Como en Q1.1, «un aprendiz con espacio de parámetros `P`» es un triple
  `(I, U, r)` de funciones sobre `P`: así no se comparan aprendices con igualdades de tipos. La
  unicidad dice que todo triple para el que las dos proyecciones preservan `I`, `U` y `r` es,
  campo por campo, el de `ensamblado`.
* **Punto (2).** Se enuncia sobre pares `p₁`, `p₂` con `f₁ p₁ = f₂ p₂`, sin pasar por el subtipo.
* **Punto (3).** La propiedad universal va escrita a mano, como el punto 2 de T5: para todo
  aprendiz `L` y funciones `g₁`, `g₂` que preservan `I`, `U` y `r` con `f₁ (g₁ p) = f₂ (g₂ p)`,
  hay una única `h` que preserva `I`, `U` y `r` y tiene componentes `g₁` y `g₂`. Las igualdades
  de funciones `f₁ ∘ g₁ = f₂ ∘ g₂`, `π₁ ∘ h = g₁` y `π₂ ∘ h = g₂` van punto a punto (es lo mismo
  por extensionalidad). Por Q1.1 es la propiedad universal del pullback en `Coalg(F_{A,B})`.

## En qué difiere de la fuente

Es más fuerte y más concreto que la oración del informe. El informe sólo afirma, bajo la
hipótesis de que `F` preserva el pullback, que existe una estructura compatible; acá no hay
hipótesis de preservación (para `F_{A,B}` vale siempre: es Q15.1, y este enunciado no la usa),
se da la estructura, se pide que sea única y que sea el pullback de aprendices, y se agrega el
punto (2), que no está en el informe: lo que ensamblar con un solo `F_{A,B}` les exige a los
módulos. No se deduce de T5 dentro del enunciado; la relación con T5 queda en la prueba o en el
paper.
-/

namespace LeanGaia.EnsamblajeAprendices

open CategoryTheory
open LeanGaia.Retropropagacion

universe u

variable {A B : Type u}

/-- **`f` preserva `I`, `U` y `r`**: para aprendices `L = (P, I, U, r)` y `L' = (P', I', U', r')`
de `A` en `B` y una función `f : P → P'`, las tres ecuaciones `I'(f p, a) = I(p, a)`,
`U'(f p, a, b) = f (U(p, a, b))` y `r'(f p, a, b) = r(p, a, b)`. Por el punto 2 de Q1.1
(`AprendicesComoCoalgebras`), son las funciones subyacentes a los morfismos de coálgebras
`coalgebraDe L ⟶ coalgebraDe L'` del funtor `F_{A,B}` («Reporte sobre GAIA», §5.1). Mathlib no
tiene aprendices; se le da nombre porque el enunciado la usa en cada punto. -/
structure Preserva (L L' : Aprendiz A B) (f : L.P → L'.P) : Prop where
  /-- `f` preserva la implementación. -/
  I : ∀ p a, L'.I (f p) a = L.I p a
  /-- `f` conmuta con la actualización. -/
  U : ∀ p a b, L'.U (f p) a b = f (L.U p a b)
  /-- `f` preserva el pedido. -/
  r : ∀ p a b, L'.r (f p) a b = L.r p a b

/-- **Aprendiz ensamblado** de dos módulos `L₁`, `L₂` sobre una interfaz común `L₁₂`
(reconstrucción propia de «Reporte sobre GAIA», §5.6: «Un posible espacio de estados global es
el pullback `P = P₁ ×_{P₁₂} P₂`»). Sus parámetros son los pares compatibles
`{(p₁, p₂) : f₁ p₁ = f₂ p₂}` (`Limits.Types.PullbackObj f₁ f₂` de Mathlib) y actualiza por
componentes: `I((p₁, p₂), a) = I₁(p₁, a)`, `U((p₁, p₂), a, b) = (U₁(p₁, a, b), U₂(p₂, a, b))` y
`r((p₁, p₂), a, b) = r₁(p₁, a, b)`. El par actualizado vuelve a ser compatible porque `f₁` y
`f₂` conmutan con la actualización; por eso la definición pide que preserven `I`, `U` y `r`. -/
def ensamblado {L₁ L₂ L₁₂ : Aprendiz A B} {f₁ : L₁.P → L₁₂.P} {f₂ : L₂.P → L₁₂.P}
    (h₁ : Preserva L₁ L₁₂ f₁) (h₂ : Preserva L₂ L₁₂ f₂) : Aprendiz A B where
  P := Limits.Types.PullbackObj f₁ f₂
  I x a := L₁.I x.1.1 a
  U x a b := ⟨(L₁.U x.1.1 a b, L₂.U x.1.2 a b),
    (h₁.U x.1.1 a b).symm.trans
      ((congrArg (fun q => L₁₂.U q a b) x.2).trans (h₂.U x.1.2 a b))⟩
  r x a b := L₁.r x.1.1 a b

/-- **Q15.2. Ensamblaje de aprendices por pullback.**

Enunciado informal (objetivo Q15.2 de `hoja-de-ruta.toml`): sean `L₁`, `L₂`, `L₁₂` aprendices
`A → B` y `f₁ : P₁ → P₁₂`, `f₂ : P₂ → P₁₂` funciones que preservan `I`, `U` y `r` (por Q1.1,
morfismos de coálgebras de `F_{A,B}`). Sea `P = {(p₁, p₂) : f₁ p₁ = f₂ p₂}`.

1. Hay un único aprendiz con espacio de parámetros `P` para el que las dos proyecciones
   preservan `I`, `U` y `r`: es el que actualiza por componentes (`ensamblado`),
   `I((p₁, p₂), a) = I₁(p₁, a)`, `U((p₁, p₂), a, b) = (U₁(p₁, a, b), U₂(p₂, a, b))` y
   `r((p₁, p₂), a, b) = r₁(p₁, a, b)`.
2. Las interfaces de los módulos coinciden sobre `P`: si `f₁ p₁ = f₂ p₂`, entonces
   `I₁(p₁, a) = I₂(p₂, a)` y `r₁(p₁, a, b) = r₂(p₂, a, b)` para todos `a`, `b`.
3. Es el pullback de aprendices: para todo aprendiz `L` y funciones `g₁ : L.P → P₁`,
   `g₂ : L.P → P₂` que preservan `I`, `U` y `r` con `f₁ ∘ g₁ = f₂ ∘ g₂`, hay una única
   `h : L.P → P` que preserva `I`, `U` y `r` con `π₁ ∘ h = g₁` y `π₂ ∘ h = g₂`.

Fuente: «Reporte sobre GAIA», §5.6 (el pullback `P = P₁ ×_{P₁₂} P₂` de un diagrama de coálgebras
y «aplicarlo a la composición de módulos de aprendizaje»); Fong–Spivak–Tuyéras, *Backprop as
Functor*, Def. II.1. El informe sólo afirma que existe una estructura compatible cuando `F`
preserva el pullback; la descripción explícita, la unicidad, el punto 2 y la propiedad universal
son reconstrucción propia (más fuerte que la fuente, y sin hipótesis de preservación). -/
def EnsamblajeDeAprendicesPorPullback : Prop :=
  ∀ (A B : Type u) (L₁ L₂ L₁₂ : Aprendiz A B) (f₁ : L₁.P → L₁₂.P) (f₂ : L₂.P → L₁₂.P)
    (h₁ : Preserva L₁ L₁₂ f₁) (h₂ : Preserva L₂ L₁₂ f₂),
    -- 1. las dos proyecciones preservan `I`, `U` y `r` del aprendiz ensamblado…
    (Preserva (ensamblado h₁ h₂) L₁ (fun x => x.1.1) ∧
      Preserva (ensamblado h₁ h₂) L₂ (fun x => x.1.2)) ∧
    -- … y es el único aprendiz sobre `P` con esa propiedad
    (∀ (I : Limits.Types.PullbackObj f₁ f₂ → A → B)
        (U : Limits.Types.PullbackObj f₁ f₂ → A → B → Limits.Types.PullbackObj f₁ f₂)
        (r : Limits.Types.PullbackObj f₁ f₂ → A → B → A),
      Preserva (Aprendiz.mk (Limits.Types.PullbackObj f₁ f₂) I U r) L₁ (fun x => x.1.1) →
      Preserva (Aprendiz.mk (Limits.Types.PullbackObj f₁ f₂) I U r) L₂ (fun x => x.1.2) →
        I = (ensamblado h₁ h₂).I ∧ U = (ensamblado h₁ h₂).U ∧ r = (ensamblado h₁ h₂).r) ∧
    -- 2. las interfaces de los módulos coinciden sobre los pares compatibles
    (∀ (p₁ : L₁.P) (p₂ : L₂.P), f₁ p₁ = f₂ p₂ →
      (∀ a, L₁.I p₁ a = L₂.I p₂ a) ∧ ∀ a b, L₁.r p₁ a b = L₂.r p₂ a b) ∧
    -- 3. propiedad universal: es el pullback de aprendices
    (∀ (L : Aprendiz A B) (g₁ : L.P → L₁.P) (g₂ : L.P → L₂.P),
      Preserva L L₁ g₁ → Preserva L L₂ g₂ → (∀ p, f₁ (g₁ p) = f₂ (g₂ p)) →
      ∃! h : L.P → (ensamblado h₁ h₂).P,
        Preserva L (ensamblado h₁ h₂) h ∧ (∀ p, (h p).1.1 = g₁ p) ∧ ∀ p, (h p).1.2 = g₂ p)

end LeanGaia.EnsamblajeAprendices
