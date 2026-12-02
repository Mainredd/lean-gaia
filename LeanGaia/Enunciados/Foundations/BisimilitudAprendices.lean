import LeanGaia.Enunciados.Foundations.AprendicesCoalgebras

/-!
# Q1.3. Bisimilitud de aprendices (enunciado)

Fuentes:

* «Reporte sobre GAIA» (documento de trabajo), §5.1: tras proponer
  `F(X) = (A → B) × (X × A)^{A×B}`, dice que la construcción «deberá contrastarse con la
  literatura sobre máquinas de Mealy, lentes, coalgebras de interfaz y aprendizaje
  composicional».
* «Reporte sobre GAIA», §5.7 («Homotopía y equivalencia de modelos de aprendizaje»): en la tabla
  de nociones de equivalencia, «Bisimulación — Comportamientos observables», distinta de
  «Isomorfismo coalgebraico — Estados y estructura dinámica». El cuadro de estado del informe
  marca «Coinducción y bisimulación» como «Establecido».
* J. J. M. M. Rutten, *Universal coalgebra: a theory of systems* (TCS 249, 2000), define la
  bisimulación de Aczel–Mendler en §2, p. 11 (sin numerar). El Teorema 2.5 caracteriza los
  morfismos por sus gráficos y el Corolario 5.6 da la existencia de la mayor bisimulación.

Objetivo Q1.3 de `hoja-de-ruta.toml`, tercer paso de la pregunta abierta P1. Usa el funtor
`funtorAprendiz A B` y la coálgebra `coalgebraDe L` de Q1.1 (`LeanGaia.AprendicesCoalgebras`).

## Lo que dice la fuente

El informe sólo nombra la bisimulación como la equivalencia que preserva «comportamientos
observables» y pide contrastar la coálgebra de un aprendiz con las máquinas de Mealy. No define
la bisimilitud de aprendices ni enuncia nada sobre ella. Todo el enunciado es reconstrucción
propia: es el resultado clásico «bisimilitud = equivalencia de comportamiento» de la coálgebra
universal, para este funtor.

## Decisiones de formalización (reconstrucción propia)

* **Entrenamiento.** `entrenar L p w` actualiza `p` con la lista finita `w` de pares
  `(a, b)`, en orden y de izquierda a derecha: `p_{[]} = p`, `p_{(a,b) :: w} = (U(p, a, b))_w`.
  Es `List.foldl` de Mathlib/Lean core; no hace falta otra definición.
* **Bisimilitud (`Bisimilares`).** `p ∼ p'` si para toda lista `w`, los parámetros entrenados
  `p_w`, `p'_w` dan la misma implementación (`I(p_w, a) = I'(p'_w, a)` para todo `a`) y el mismo
  pedido (`r(p_w, a, b) = r'(p'_w, a, b)` para todos `a`, `b`). Es la equivalencia de
  comportamiento de una máquina de Mealy con entradas `A × B`: lo observable son `I` y `r`; `U`
  sólo mueve el estado. Se define de forma explícita (por listas) y no coinductiva, para que los
  puntos (1) y (2) tengan contenido: la definición no es «la mayor bisimulación».
* **Bisimulación de Aczel–Mendler (`EsBisimulacion`).** Una relación `R : P → P' → Prop` es
  bisimulación si su gráfico `{(p, p') // R p p'}` admite una estructura de
  `funtorAprendiz A B`-coálgebra para la que las dos proyecciones son (los subyacentes de)
  morfismos de `CategoryTheory.Endofunctor.Coalgebra` hacia `coalgebraDe L` y `coalgebraDe L'`.
  Es la definición de Rutten (§2, p. 11, sin numerar) con la categoría de coálgebras de Mathlib.
  Mathlib no tiene bisimulaciones para `Endofunctor.Coalgebra` (sólo `PFunctor.M.bisim` para la coálgebra
  final de un funtor polinomial, que no se usa: el funtor de Q1.1 no está escrito como
  `PFunctor`).
* **Los tres puntos.** (1) `Bisimilares L L'` es bisimulación; (2) toda bisimulación está
  contenida en `Bisimilares L L'`; (3) para todo morfismo de coálgebras
  `φ : coalgebraDe L ⟶ coalgebraDe L'`, `p ∼ φ.f p`. Con (1) y (2), `∼` es la mayor
  bisimulación; (3) dice que un morfismo de coálgebras (por Q1.1, una función que preserva `I`,
  `U` y `r`) no cambia el comportamiento observable.

## En qué difiere de la fuente

La fuente no enuncia ningún resultado sobre bisimulación de aprendices: este objetivo es la
lectura precisa de su tabla de §5.7 para la coálgebra de Q1.1. No afirma que `∼` sea más gruesa
que el isomorfismo (eso es fácil de ver con ejemplos, pero no está en el objetivo).
-/

namespace LeanGaia.Bisimilitud

open CategoryTheory CategoryTheory.Endofunctor
open LeanGaia.Retropropagacion LeanGaia.AprendicesCoalgebras

universe u

variable {A B : Type u}

/-- **Entrenamiento con una lista finita** de pares `(a, b)`: los parámetros que resultan de
actualizar `p` con `U` en el orden de la lista, `p_{[]} = p` y
`p_{(a,b) :: w} = (U(p, a, b))_w`. Reconstrucción propia (la fuente no la define); es
`List.foldl`. -/
def entrenar (L : Aprendiz A B) (p : L.P) (w : List (A × B)) : L.P :=
  w.foldl (fun q ab => L.U q ab.1 ab.2) p

/-- **Bisimilitud de aprendices** (equivalencia de comportamiento observable): `p ∼ p'` si, para
toda lista finita `w` de pares de entrenamiento, los parámetros entrenados `p_w` y `p'_w`
tienen la misma implementación y el mismo pedido. Reconstrucción propia de «Bisimulación —
Comportamientos observables» («Reporte sobre GAIA», §5.7) para la coálgebra de Q1.1. -/
def Bisimilares (L L' : Aprendiz A B) (p : L.P) (p' : L'.P) : Prop :=
  ∀ w : List (A × B),
    (∀ a, L.I (entrenar L p w) a = L'.I (entrenar L' p' w) a) ∧
      ∀ a b, L.r (entrenar L p w) a b = L'.r (entrenar L' p' w) a b

/-- **Bisimulación de Aczel–Mendler** entre las coálgebras de dos aprendices (Rutten,
*Universal coalgebra*, §2, p. 11, definición sin numerar). El gráfico `{(p, p') // R p p'}` tiene
una estructura de `funtorAprendiz A B`-coálgebra que hace de las proyecciones morfismos hacia
`coalgebraDe L` y `coalgebraDe L'`. Mathlib no tiene bisimulaciones para
`Endofunctor.Coalgebra`. -/
def EsBisimulacion (L L' : Aprendiz A B) (R : L.P → L'.P → Prop) : Prop :=
  ∃ str : {x : L.P × L'.P // R x.1 x.2} →
      (funtorAprendiz A B).obj {x : L.P × L'.P // R x.1 x.2},
    (∃ φ : (⟨_, str⟩ : Coalgebra (funtorAprendiz A B)) ⟶ coalgebraDe L,
        φ.f = fun x => x.1.1) ∧
      ∃ ψ : (⟨_, str⟩ : Coalgebra (funtorAprendiz A B)) ⟶ coalgebraDe L',
        ψ.f = fun x => x.1.2

/-- **Q1.3. Bisimilitud de aprendices.**

Enunciado informal (objetivo Q1.3 de `hoja-de-ruta.toml`): con `F_{A,B}` y `c_L` como en Q1.1,
para aprendices `L` (parámetros `P`) y `L'` (parámetros `P'`) de `A` en `B`, sea `p ∼ p'` si
para toda lista finita `w` de pares de entrenamiento `(a_i, b_i)`, los parámetros `p_w` y `p'_w`
que resultan de actualizar en orden con `w` cumplen `I(p_w, a) = I'(p'_w, a)` y
`r(p_w, a, b) = r'(p'_w, a, b)` para todos `a`, `b`. Entonces:

1. `∼` es una bisimulación de Aczel–Mendler (hay una estructura de `F_{A,B}`-coálgebra sobre
   `{(p, p') | p ∼ p'}` que hace de las dos proyecciones morfismos de coálgebras hacia `c_L` y
   `c_{L'}`);
2. toda bisimulación `R ⊆ P × P'` está contenida en `∼`;
3. si `f : P → P'` es un morfismo de coálgebras `c_L → c_{L'}`, entonces `p ∼ f(p)` para todo
   `p`.

Fuente: «Reporte sobre GAIA», §5.1 (contrastar con máquinas de Mealy y coálgebras) y §5.7
(bisimulación). Reconstrucción propia: es «bisimilitud = equivalencia de comportamiento» de la
coálgebra universal para este funtor (Rutten, 2000, §2, p. 11, Teorema 2.5 y Corolario 5.6). -/
def BisimilitudAprendices : Prop :=
  ∀ (A B : Type u) (L L' : Aprendiz A B),
    -- 1. la bisimilitud es una bisimulación
    EsBisimulacion L L' (Bisimilares L L') ∧
    -- 2. es la mayor: contiene a toda bisimulación
    (∀ R : L.P → L'.P → Prop, EsBisimulacion L L' R →
      ∀ p p', R p p' → Bisimilares L L' p p') ∧
    -- 3. un morfismo de coálgebras no cambia el comportamiento
    (∀ (φ : coalgebraDe L ⟶ coalgebraDe L') (p : L.P), Bisimilares L L' p (φ.f p))

end LeanGaia.Bisimilitud
