import LeanGaia.Enunciados.Foundations.AprendicesCoalgebras
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Defs
import Mathlib.Data.Set.Function
import Mathlib.Dynamics.FixedPoints.Basic

/-!
# Q16.2. El triángulo torcido: compatibles por pares, sin estado global (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §5.6 («Compatibilidad local y ensamblaje
global»), «Preguntas posteriores»: «¿La compatibilidad por pares es suficiente para la
compatibilidad global?» y «¿Qué papel desempeñan los ciclos del complejo simplicial?».

Objetivo Q16.2 de `hoja-de-ruta.toml`, paso de la pregunta abierta P16. Usa la categoría
`CategoryTheory.Endofunctor.Coalgebra F` de Mathlib (T1,
`LeanGaia.Coalgebras.CategoriaDeCoalgebras`) y `Aprendiz`, `funtorAprendiz` y `coalgebraDe`
(A5 y Q1.1, `LeanGaia.AprendicesCoalgebras`).

## Lo que dice la fuente y lo que es reconstrucción propia

El informe sólo hace las dos preguntas; no da respuesta ni ejemplo. **Todo el contraejemplo es
reconstrucción propia**: el triángulo torcido de una coálgebra con un automorfismo y el aprendiz
con un bit oculto. La idea es clásica: el límite de un ciclo es un igualador (acá, el de `s` y
la identidad); con `X = Bool` y `s = ¬` es el recubrimiento doble no trivial del círculo, que no
tiene secciones globales.

## El contraejemplo

Sean `F` un endofuntor de tipos, `(X, c)` una `F`-coálgebra y `s` un automorfismo suyo. El
*triángulo torcido* tiene tres módulos y tres interfaces, todos iguales a `(X, c)`, y como
morfismos `Mᵢ → Mᵢⱼ`, `Mⱼ → Mᵢⱼ` la identidad en los seis casos salvo `M₃ → M₁₃`, que es `s`.
La compatibilidad de estados queda `x₁ = x₂` en `M₁₂`, `x₂ = x₃` en `M₂₃` y `x₁ = s(x₃)` en
`M₁₃`.

## Decisiones de formalización

* **El diagrama (`Triangulo`).** Mathlib representa diagramas de dos flechas por interfaz
  mediante `MulticospanIndex`. `Multifork.ofι` construye sus conos a partir de patas compatibles
  hacia los módulos, y en tipos `MulticospanIndex.sectionsEquiv` identifica las familias
  compatibles con las secciones del diagrama. Para el borde del 2-símplice, `Triangulo`
  presenta el esquema finito explícito de tres módulos, tres interfaces y seis morfismos de
  `Coalgebra F`. Así se nombran las seis flechas y se leen directamente las tres ecuaciones
  de compatibilidad. Al especializar a `torcido V s` resultan `x₁ = x₂`, `x₂ = x₃` y
  `x₁ = s(x₃)`.
* **El automorfismo** es `s : V ≅ V` (`CategoryTheory.Iso` en `Coalgebra F`; `CategoryTheory.Aut V`
  es por definición ese tipo). Su función subyacente es `s.hom.f : V.V → V.V`.
* **«Cada par es compatible» (`UnoAUno`, `Triangulo.ParesCompatibles`).** Para un cospan
  `M → Q ← N`: todo estado de `M` es compatible con exactamente un estado de `N` y todo estado de
  `N` con exactamente uno de `M` (`∃!` en los dos sentidos).
* **Los pullbacks por pares (`PullbacksPorPares`)** van con `IsPullback` de Mathlib en
  `Coalgebra F`, y con las proyecciones explícitas: `(𝟙, 𝟙)` para `M₁₂` y `M₂₃`, y `(s, 𝟙)` para
  `M₁₃`. El objetivo pide «un pullback con vértice `(X, c)` y proyecciones que son
  isomorfismos»: acá se dice cuáles son (identidades y `s.hom`, que son isomorfismos), lo que es
  más fuerte que la existencia.
* **Estados globales (`Triangulo.EstadoGlobal`)**: ternas `(x₁, x₂, x₃)` de estados de los
  módulos, compatibles en las tres interfaces. La biyección con los puntos fijos se enuncia con
  `Set.BijOn` de Mathlib, y se dice cuál es: la diagonal `x ↦ (x, x, x)` restringida a
  `Function.fixedPoints s`. Más fuerte que «están en biyección».
* **Conos y límite (`Triangulo.EsCono`, `Triangulo.EsLimite`).** Un cono sobre el triángulo es
  una coálgebra `W` con morfismos `φᵢ : W ⟶ Mᵢ` que coinciden en las tres interfaces (las patas
  hacia las interfaces quedan determinadas por las de los módulos, así que no se listan). La
  propiedad universal va escrita a mano, como el punto 2 de T5
  (`LeanGaia.Limites.DinamicasSobreLimites`) y el punto 3 de Q15.3: existe un único morfismo
  inducido. «El límite es la coálgebra vacía» se enuncia con `vacia F`, la coálgebra sobre
  `PEmpty` (Mathlib no la trae con nombre como objeto de `Coalgebra F`).
* **La cadena (punto 3).** Sin la interfaz `M₁₃` quedan las dos primeras condiciones
  (`Triangulo.EstadoCadena`); los estados de la cadena son las ternas constantes, otra vez con
  `Set.BijOn` y la diagonal, ahora desde todo `X`.
* **El aprendiz con un bit oculto (`conBitOculto`, `voltear`).** `voltear (p, h) = (p, ¬h)`.
  «Preserva `I`, `U` y `r`» son las tres ecuaciones del punto 2 de Q1.1; además se pide que
  `voltear` sea el subyacente de un automorfismo de `coalgebraDe (conBitOculto L₀)` (por Q1.1 las
  dos cosas van juntas; acá se piden las dos para no depender de Q1.1 al leer el enunciado). El
  automorfismo queda determinado por su función subyacente, así que el `∃ s` del punto 4 no
  deja nada libre.

## En qué difiere del objetivo de la hoja de ruta

* Más fuerte en (1) y (2): proyecciones explícitas de los pullbacks y biyección explícita (la
  diagonal).
* En (2), «el límite del triángulo es la coálgebra vacía» se enuncia como propiedad universal
  (`EsLimite`), además de «todo cono es vacío».
* En (4), lo que no depende de `P₀ ≠ ∅` (pares compatibles, pullbacks, ningún estado global,
  todo cono vacío) se afirma sin esa hipótesis; `P₀ ≠ ∅` sólo se usa para que los módulos (y
  con ellos los tres pullbacks, que tienen el mismo espacio de estados) no sean vacíos. Se
  agrega que todo cono sobre ese triángulo es vacío (es el punto 2 aplicado al caso).

## Lo que no se afirma

No se afirma nada sobre complejos simpliciales generales ni sobre otros ciclos: sólo el
triángulo. Cuándo la compatibilidad por pares alcanza en general es Q16.1 y Q16.3.
-/

namespace LeanGaia.TrianguloTorcido

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits
open LeanGaia.Retropropagacion LeanGaia.AprendicesCoalgebras

universe u

/-- **Triángulo de coálgebras**: tres módulos `M₁`, `M₂`, `M₃`, tres interfaces `M₁₂`, `M₂₃`,
`M₁₃` y, por cada interfaz `Mᵢⱼ` (`i < j`), los morfismos de coálgebras `iᵢⱼ : Mᵢ ⟶ Mᵢⱼ` y
`jᵢⱼ : Mⱼ ⟶ Mᵢⱼ`. Es un diagrama en `Coalgebra F` sobre el poset de caras del borde del
2-símplice. La presentación directa del multicospan enumera las flechas de ese esquema finito.
Reconstrucción propia, a partir de «módulos que comparten interfaces» del informe, §5.6. -/
structure Triangulo (F : Type u ⥤ Type u) where
  /-- Módulo 1. -/
  M₁ : Coalgebra F
  /-- Módulo 2. -/
  M₂ : Coalgebra F
  /-- Módulo 3. -/
  M₃ : Coalgebra F
  /-- Interfaz entre los módulos 1 y 2. -/
  M₁₂ : Coalgebra F
  /-- Interfaz entre los módulos 2 y 3. -/
  M₂₃ : Coalgebra F
  /-- Interfaz entre los módulos 1 y 3. -/
  M₁₃ : Coalgebra F
  /-- `M₁ ⟶ M₁₂`. -/
  i₁₂ : M₁ ⟶ M₁₂
  /-- `M₂ ⟶ M₁₂`. -/
  j₁₂ : M₂ ⟶ M₁₂
  /-- `M₂ ⟶ M₂₃`. -/
  i₂₃ : M₂ ⟶ M₂₃
  /-- `M₃ ⟶ M₂₃`. -/
  j₂₃ : M₃ ⟶ M₂₃
  /-- `M₁ ⟶ M₁₃`. -/
  i₁₃ : M₁ ⟶ M₁₃
  /-- `M₃ ⟶ M₁₃`. -/
  j₁₃ : M₃ ⟶ M₁₃

variable {F : Type u ⥤ Type u}

/-- **Par compatible uno a uno**: para un cospan de coálgebras `M ⟶ Q ⟵ N`, todo estado de `M`
es compatible (tiene la misma imagen en la interfaz `Q`) con exactamente un estado de `N`, y
todo estado de `N` con exactamente uno de `M`. Reconstrucción propia. -/
def UnoAUno {M N Q : Coalgebra F} (f : M ⟶ Q) (g : N ⟶ Q) : Prop :=
  (∀ x : M.V, ∃! y : N.V, f.f x = g.f y) ∧ (∀ y : N.V, ∃! x : M.V, f.f x = g.f y)

namespace Triangulo

/-- **Los tres pares de módulos son compatibles**: en cada una de las tres interfaces, todo
estado de un módulo es compatible con exactamente un estado del otro (`UnoAUno`). -/
def ParesCompatibles (T : Triangulo F) : Prop :=
  UnoAUno T.i₁₂ T.j₁₂ ∧ UnoAUno T.i₂₃ T.j₂₃ ∧ UnoAUno T.i₁₃ T.j₁₃

/-- **Estado global** de un triángulo: una terna `(x₁, x₂, x₃)` de estados de los tres módulos
compatible en las tres interfaces. -/
def EstadoGlobal (T : Triangulo F) (x : T.M₁.V × T.M₂.V × T.M₃.V) : Prop :=
  T.i₁₂.f x.1 = T.j₁₂.f x.2.1 ∧ T.i₂₃.f x.2.1 = T.j₂₃.f x.2.2 ∧ T.i₁₃.f x.1 = T.j₁₃.f x.2.2

/-- **Estado global de la cadena** `M₁ ⟶ M₁₂ ⟵ M₂ ⟶ M₂₃ ⟵ M₃` (el triángulo sin la interfaz
`M₁₃`): una terna compatible en `M₁₂` y en `M₂₃`. -/
def EstadoCadena (T : Triangulo F) (x : T.M₁.V × T.M₂.V × T.M₃.V) : Prop :=
  T.i₁₂.f x.1 = T.j₁₂.f x.2.1 ∧ T.i₂₃.f x.2.1 = T.j₂₃.f x.2.2

/-- **Cono sobre el triángulo** con vértice `W`: morfismos de coálgebras `φᵢ : W ⟶ Mᵢ` que
coinciden en las tres interfaces. (Las patas hacia las interfaces son las composiciones, así
que no hace falta darlas.) -/
def EsCono (T : Triangulo F) {W : Coalgebra F} (φ₁ : W ⟶ T.M₁) (φ₂ : W ⟶ T.M₂)
    (φ₃ : W ⟶ T.M₃) : Prop :=
  φ₁ ≫ T.i₁₂ = φ₂ ≫ T.j₁₂ ∧ φ₂ ≫ T.i₂₃ = φ₃ ≫ T.j₂₃ ∧ φ₁ ≫ T.i₁₃ = φ₃ ≫ T.j₁₃

/-- **`(E, e₁, e₂, e₃)` es un límite del triángulo en `Coalgebra F`**: es un cono y todo cono
`(W, φ₁, φ₂, φ₃)` se factoriza por él a través de un único morfismo de coálgebras. Propiedad
universal escrita a mano, como en el punto 2 de T5. -/
def EsLimite (T : Triangulo F) {E : Coalgebra F} (e₁ : E ⟶ T.M₁) (e₂ : E ⟶ T.M₂)
    (e₃ : E ⟶ T.M₃) : Prop :=
  T.EsCono e₁ e₂ e₃ ∧
    ∀ (W : Coalgebra F) (φ₁ : W ⟶ T.M₁) (φ₂ : W ⟶ T.M₂) (φ₃ : W ⟶ T.M₃), T.EsCono φ₁ φ₂ φ₃ →
      ∃! ψ : W ⟶ E, ψ ≫ e₁ = φ₁ ∧ ψ ≫ e₂ = φ₂ ∧ ψ ≫ e₃ = φ₃

end Triangulo

/-- **El triángulo torcido** de una coálgebra `V = (X, c)` con un automorfismo `s`: los tres
módulos y las tres interfaces son `V`, y los seis morfismos son la identidad salvo
`M₃ ⟶ M₁₃`, que es `s`. Reconstrucción propia (no está en el informe). -/
abbrev torcido (V : Coalgebra F) (s : V ≅ V) : Triangulo F where
  M₁ := V
  M₂ := V
  M₃ := V
  M₁₂ := V
  M₂₃ := V
  M₁₃ := V
  i₁₂ := 𝟙 V
  j₁₂ := 𝟙 V
  i₂₃ := 𝟙 V
  j₂₃ := 𝟙 V
  i₁₃ := 𝟙 V
  j₁₃ := s.hom

/-- **Los tres pullbacks por pares del triángulo torcido** en `Coalgebra F`: cada cospan
`Mᵢ ⟶ Mᵢⱼ ⟵ Mⱼ` tiene como pullback a `V`, con proyecciones `(𝟙, 𝟙)` hacia `(M₁, M₂)` y hacia
`(M₂, M₃)`, y `(s, 𝟙)` hacia `(M₁, M₃)`. Las proyecciones son isomorfismos (identidades y
`s.hom`). -/
def PullbacksPorPares (V : Coalgebra F) (s : V ≅ V) : Prop :=
  IsPullback (𝟙 V) (𝟙 V) (torcido V s).i₁₂ (torcido V s).j₁₂ ∧
    IsPullback (𝟙 V) (𝟙 V) (torcido V s).i₂₃ (torcido V s).j₂₃ ∧
    IsPullback s.hom (𝟙 V) (torcido V s).i₁₃ (torcido V s).j₁₃

/-- **La coálgebra vacía** de `F`: espacio de estados `PEmpty`, con la única estructura
posible. Mathlib tiene `PEmpty` como objeto inicial de tipos, pero no esta coálgebra con
nombre. -/
def vacia (F : Type u ⥤ Type u) : Coalgebra F where
  V := PEmpty
  str := fun x => x.elim

variable {A B : Type u}

/-- **El aprendiz con un bit oculto**: para `L₀ = (P₀, I₀, U₀, r₀)`, el aprendiz con parámetros
`P₀ × Bool`, `I((p, h), a) = I₀(p, a)`, `U((p, h), a, b) = (U₀(p, a, b), h)` y
`r((p, h), a, b) = r₀(p, a, b)`. El bit `h` no cambia el comportamiento ni se actualiza.
Reconstrucción propia. -/
def conBitOculto (L₀ : Aprendiz A B) : Aprendiz A B where
  P := L₀.P × Bool
  I := fun p a => L₀.I p.1 a
  U := fun p a b => (L₀.U p.1 a b, p.2)
  r := fun p a b => L₀.r p.1 a b

/-- **Dar vuelta el bit oculto**: `(p, h) ↦ (p, ¬h)`, sobre los parámetros de
`conBitOculto L₀`. -/
def voltear (L₀ : Aprendiz A B) : (conBitOculto L₀).P → (conBitOculto L₀).P :=
  fun p => (p.1, !p.2)

/-- **Q16.2. El triángulo torcido: compatibles por pares, sin estado global.**

Enunciado informal (objetivo Q16.2 de `hoja-de-ruta.toml`): sean `F` un endofuntor de tipos,
`V = (X, c)` una `F`-coálgebra y `s : V ≅ V` un automorfismo de coálgebras. El triángulo torcido
(`torcido V s`) tiene módulos `M₁ = M₂ = M₃ = V`, interfaces `M₁₂ = M₂₃ = M₁₃ = V` y, como
morfismos `Mᵢ ⟶ Mᵢⱼ`, `Mⱼ ⟶ Mᵢⱼ`, la identidad en los seis casos salvo `M₃ ⟶ M₁₃`, que es
`s`. Entonces:

1. Cada par de módulos es compatible: en cada una de las tres interfaces, todo estado de un
   módulo es compatible con exactamente un estado del otro. Más aún, cada cospan
   `Mᵢ ⟶ Mᵢⱼ ⟵ Mⱼ` tiene como pullback en `Coalg(F)` a `V`, con proyecciones que son
   isomorfismos (`(𝟙, 𝟙)`, `(𝟙, 𝟙)` y `(s, 𝟙)`).
2. Los estados globales (ternas `(x₁, x₂, x₃)` compatibles en las tres interfaces) están en
   biyección con los puntos fijos de `s`, por `x ↦ (x, x, x)`. Para toda coálgebra `W` con un
   cono `φᵢ : W ⟶ Mᵢ` sobre el triángulo, todo valor de `φ₁` es un punto fijo de `s`. En
   particular, si `s` no tiene puntos fijos: no hay ningún estado global, el vértice de todo
   cono es vacío y la coálgebra vacía es el límite del triángulo en `Coalg(F)`, aunque los
   tres pullbacks por pares sean `V`.
3. Sin la interfaz `M₁₃` (la cadena `M₁ ⟶ M₁₂ ⟵ M₂ ⟶ M₂₃ ⟵ M₃`), los estados globales son las
   ternas constantes `(x, x, x)`, una por cada `x`: la obstrucción es el ciclo.
4. Hay aprendices con esa simetría: para todo aprendiz `L₀ : A → B`, el aprendiz con un bit
   oculto `L = conBitOculto L₀` tiene la simetría `voltear (p, h) = (p, ¬h)`, que preserva `I`,
   `U` y `r`, no tiene puntos fijos y es (el subyacente de) un automorfismo `s` de la coálgebra
   `c_L` de `F_{A,B}` (Q1.1). El triángulo torcido de `(c_L, s)` tiene sus tres pares
   compatibles, con pullbacks `c_L`, ningún estado global y ningún cono con vértice no vacío; y
   si `P₀` no es vacío, los módulos y los pullbacks (cuyo espacio de estados es `P₀ × Bool`) no
   son vacíos.

Interpretación: que los módulos sean compatibles de a dos, incluso uno a uno, no alcanza para
que exista un estado global; al recorrer el ciclo de interfaces se acumula la torsión `s`.

Fuente: «Reporte sobre GAIA», §5.6, «Preguntas posteriores» («¿La compatibilidad por pares es
suficiente para la compatibilidad global?»; «¿Qué papel desempeñan los ciclos del complejo
simplicial?»). El informe sólo pregunta; el triángulo torcido, el aprendiz con un bit oculto y
los cuatro puntos son reconstrucción propia.

Diferencias con el objetivo de la hoja de ruta: más fuerte en (1) (proyecciones explícitas) y
en (2) (la biyección es la diagonal; el límite vacío va como propiedad universal); en (4) sólo
la no vacuidad depende de `P₀ ≠ ∅`, y se agrega que todo cono es vacío. -/
def CompatiblesPorParesSinEstadoGlobal : Prop :=
  (∀ (F : Type u ⥤ Type u) (V : Coalgebra F) (s : V ≅ V),
    -- 1. los tres pares son compatibles uno a uno y sus pullbacks son `V`
    (torcido V s).ParesCompatibles ∧
    PullbacksPorPares V s ∧
    -- 2. estados globales = puntos fijos de `s`; los conos caen en los puntos fijos
    Set.BijOn (fun x : V.V => (x, x, x)) (Function.fixedPoints s.hom.f)
      {x | (torcido V s).EstadoGlobal x} ∧
    (∀ (W : Coalgebra F) (φ₁ φ₂ φ₃ : W ⟶ V), (torcido V s).EsCono φ₁ φ₂ φ₃ →
      ∀ w : W.V, Function.IsFixedPt s.hom.f (φ₁.f w)) ∧
    ((∀ x : V.V, ¬ Function.IsFixedPt s.hom.f x) →
      (∀ x, ¬ (torcido V s).EstadoGlobal x) ∧
      (∀ (W : Coalgebra F) (φ₁ φ₂ φ₃ : W ⟶ V), (torcido V s).EsCono φ₁ φ₂ φ₃ → IsEmpty W.V) ∧
      ∃ e₁ e₂ e₃ : vacia F ⟶ V, (torcido V s).EsLimite e₁ e₂ e₃) ∧
    -- 3. sin la interfaz `M₁₃`, los estados globales son las ternas constantes
    Set.BijOn (fun x : V.V => (x, x, x)) Set.univ {x | (torcido V s).EstadoCadena x}) ∧
  -- 4. el aprendiz con un bit oculto
  (∀ (A B : Type u) (L₀ : Aprendiz A B),
    -- `voltear` preserva `I`, `U` y `r` (las ecuaciones del punto 2 de Q1.1)
    (∀ p a, (conBitOculto L₀).I (voltear L₀ p) a = (conBitOculto L₀).I p a) ∧
    (∀ p a b, (conBitOculto L₀).U (voltear L₀ p) a b = voltear L₀ ((conBitOculto L₀).U p a b)) ∧
    (∀ p a b, (conBitOculto L₀).r (voltear L₀ p) a b = (conBitOculto L₀).r p a b) ∧
    -- y no tiene puntos fijos
    (∀ p, ¬ Function.IsFixedPt (voltear L₀) p) ∧
    -- es un automorfismo de la coálgebra del aprendiz, y su triángulo torcido es el contraejemplo
    ∃ s : coalgebraDe (conBitOculto L₀) ≅ coalgebraDe (conBitOculto L₀),
      s.hom.f = voltear L₀ ∧
      (torcido _ s).ParesCompatibles ∧
      PullbacksPorPares _ s ∧
      (∀ x, ¬ (torcido _ s).EstadoGlobal x) ∧
      (∀ (W : Coalgebra (funtorAprendiz A B)) (φ₁ φ₂ φ₃ : W ⟶ coalgebraDe (conBitOculto L₀)),
        (torcido _ s).EsCono φ₁ φ₂ φ₃ → IsEmpty W.V) ∧
      (Nonempty L₀.P → Nonempty (coalgebraDe (conBitOculto L₀)).V))

end LeanGaia.TrianguloTorcido
