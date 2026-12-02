import Mathlib.Combinatorics.SimpleGraph.Acyclic

/-!
# Q16.3. Sobre un árbol la compatibilidad por pares alcanza; con un ciclo, no (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §5.6 («Compatibilidad local y
ensamblaje global»). El informe considera módulos que comparten interfaces, `P₁ → P₁₂ ← P₂`,
y deja como «Preguntas posteriores»: «¿La compatibilidad por pares es suficiente para la
compatibilidad global?» y «¿Qué papel desempeñan los ciclos del complejo simplicial?».

Objetivo Q16.3 de `hoja-de-ruta.toml`, paso de la pregunta abierta P16.

## Lo que dice la fuente y lo que es reconstrucción propia

El informe sólo hace las dos preguntas. **Todo el enunciado es reconstrucción propia**: la
noción de diagrama sobre un grafo, las de estado global y de compatibilidad por pares, y
los tres puntos. Es el análogo, para diagramas de tipos, del resultado clásico de bases de
datos relacionales: un esquema es acíclico si y sólo si toda base consistente por pares es
globalmente consistente (Beeri, Fagin, Maier y Yannakakis, *On the desirability of acyclic
database schemes*, J. ACM 30, 1983). Acá el esquema es un grafo (interfaces sólo entre dos
módulos), no un hipergrafo.

## Qué hay en Mathlib

`SimpleGraph`, `SimpleGraph.edgeSet` (las aristas, como pares no ordenados `Sym2 V`),
`SimpleGraph.Walk`, `SimpleGraph.Walk.IsCycle`, `SimpleGraph.IsAcyclic`,
`SimpleGraph.Connected` y `SimpleGraph.IsTree` (conexo y acíclico; `Connected` incluye que
haya algún vértice). Para diagramas con dos flechas por interfaz, `MulticospanIndex` designa
un primer y un segundo extremo, y `Multifork.ofι` construye un cono a partir de las patas
compatibles hacia los módulos. En tipos, `MulticospanIndex.sectionsEquiv` identifica las
familias de estados compatibles con las secciones del diagrama. Aquí `Diagrama` indexa cada
restricción por un extremo de una arista no orientada y permite universos independientes
para los tipos de módulos e interfaces.

## Decisiones de formalización

* **El grafo de módulos e interfaces** es un `SimpleGraph V`, con `V` un tipo cualquiera
  (finito o no), en un universo cualquiera. Un `SimpleGraph` no tiene lazos ni aristas
  múltiples: hay a lo sumo una interfaz entre dos módulos distintos.
* **Un diagrama** (`Diagrama G`) da un tipo por vértice, un tipo por arista (indexados por
  `G.edgeSet`) y, por cada arista `e` y cada extremo `v ∈ e`, una función
  `r_{v,e} : P_v → Q_e`. Indexar por «arista y extremo» (`v ∈ e`) en lugar de por pares
  adyacentes ordenados evita transportar a lo largo de `s(v, w) = s(w, v)`: las dos
  restricciones de una arista llegan al mismo tipo sin `cast`. Los módulos y las interfaces
  pueden vivir en universos distintos.
* **Estado global** y **compatibilidad por pares** cuantifican sobre una arista `e` y dos
  extremos `v, w ∈ e`. Como `e` tiene exactamente dos extremos distintos, el caso `v ≠ w`
  es la condición del objetivo sobre `e = {v, w}`, en los dos sentidos, y el caso `v = w`
  es trivial (igualdad reflexiva; `y = x`).
* **«`G` es un árbol»** es `SimpleGraph.IsTree`; **«`G` tiene un ciclo»** se escribe
  explícitamente: hay un vértice `v` y un camino cerrado `c : G.Walk v v` con
  `c.IsCycle` (equivale, clásicamente, a `¬ G.IsAcyclic`).
* **Punto 2.** El diagrama es literalmente el de módulos e interfaces `Bool`
  (`Diagrama.booleano`), determinado por sus restricciones `r`; se evita así escribir
  `P_v = Bool` como igualdad de tipos. Que sea compatible por pares se afirma además de la
  biyectividad (se sigue de la sobreyectividad), para que el punto se lea solo. Los módulos
  son no vacíos por ser `Bool`.
* **Universos.** Los puntos 1 y 3 valen para diagramas en universos arbitrarios `w₁`, `w₂`;
  el contraejemplo del punto 2 vive en `Type` (universo 0). La vuelta del punto 3 en otros
  universos se obtiene levantando ese contraejemplo con `ULift`.

## Lo que no se afirma

* No se trata el caso no conexo (bosques): ahí hace falta además que haya algún estado en
  cada componente, y el objetivo no lo pide.
* No se afirma nada sobre coálgebras: es un enunciado sobre tipos (los espacios de estados).
  La relación con las interfaces de dimensión mayor es Q16.1, y el ejemplo con coálgebras
  de un ciclo que obstruye es Q16.2.
-/

namespace LeanGaia.ArbolCompatibilidadPares

universe u w₁ w₂

/-- **Diagrama de módulos e interfaces sobre un grafo simple `G`.** Da un tipo `P_v`
(`modulo v`, el espacio de estados del módulo `v`) por cada vértice, un tipo `Q_e`
(`interfaz e`) por cada arista y, por cada arista `e` y cada extremo `v ∈ e`, una función
de restricción `r_{v,e} : P_v → Q_e` (`restr e v hv`). Para una sola arista `e = {v, w}` es
el cospan `P_v → Q_e ← P_w` del informe (§5.6).

Esta presentación de `MulticospanIndex` para un grafo simple usa la pertenencia
`v ∈ e` para especificar los extremos y admite universos distintos para `P_v` y `Q_e`.
Reconstrucción propia. -/
structure Diagrama {V : Type u} (G : SimpleGraph V) where
  /-- El módulo `P_v` (espacio de estados) de cada vértice. -/
  modulo : V → Type w₁
  /-- La interfaz `Q_e` de cada arista. -/
  interfaz : G.edgeSet → Type w₂
  /-- La restricción `r_{v,e} : P_v → Q_e`, para cada arista `e` y cada extremo `v ∈ e`. -/
  restr : ∀ (e : G.edgeSet) (v : V), v ∈ (e : Sym2 V) → modulo v → interfaz e

namespace Diagrama

variable {V : Type u} {G : SimpleGraph V}

/-- **Estado global** de un diagrama: una familia `(p_v)`, un estado por módulo, tal que en
cada arista `e = {v, w}` los dos extremos se restringen al mismo elemento de la interfaz:
`r_{v,e}(p_v) = r_{w,e}(p_w)`. Son las secciones del diagrama (su límite en tipos).
Reconstrucción propia. -/
def EsEstadoGlobal (D : Diagrama.{u, w₁, w₂} G) (p : ∀ v, D.modulo v) : Prop :=
  ∀ (e : G.edgeSet) (v w : V) (hv : v ∈ (e : Sym2 V)) (hw : w ∈ (e : Sym2 V)),
    D.restr e v hv (p v) = D.restr e w hw (p w)

/-- **Compatibilidad por pares**: en cada arista `e = {v, w}`, todo estado de un extremo es
compatible con algún estado del otro. Es decir, para todo `x ∈ P_v` hay `y ∈ P_w` con
`r_{v,e}(x) = r_{w,e}(y)`, y lo mismo cambiando `v` por `w` (la definición cuantifica sobre
los dos extremos en cualquier orden). Equivale a que las dos proyecciones del pullback
`P_v ×_{Q_e} P_w` sean sobreyectivas. Reconstrucción propia. -/
def CompatiblePorPares (D : Diagrama.{u, w₁, w₂} G) : Prop :=
  ∀ (e : G.edgeSet) (v w : V) (hv : v ∈ (e : Sym2 V)) (hw : w ∈ (e : Sym2 V))
    (x : D.modulo v), ∃ y : D.modulo w, D.restr e v hv x = D.restr e w hw y

/-- **Todo estado local se extiende a uno global**: para todo vértice `v₀` y todo estado
`x ∈ P_{v₀}` hay un estado global `p` con `p_{v₀} = x`. Reconstrucción propia. -/
def TodoLocalSeExtiende (D : Diagrama.{u, w₁, w₂} G) : Prop :=
  ∀ (v₀ : V) (x : D.modulo v₀), ∃ p : ∀ v, D.modulo v, D.EsEstadoGlobal p ∧ p v₀ = x

/-- **El diagrama booleano** sobre `G` con restricciones `r`: todos los módulos y todas las
interfaces son `Bool`, y `r e v hv : Bool → Bool` es la restricción del extremo `v` a la
arista `e`. Es la forma de los contraejemplos del punto 2 de Q16.3. Reconstrucción
propia. -/
def booleano (G : SimpleGraph V)
    (r : ∀ (e : G.edgeSet) (v : V), v ∈ (e : Sym2 V) → Bool → Bool) :
    Diagrama.{u, 0, 0} G where
  modulo _ := Bool
  interfaz _ := Bool
  restr := r

end Diagrama

/-- **Q16.3. Sobre un árbol la compatibilidad por pares alcanza; con un ciclo, no.**

Enunciado informal (objetivo Q16.3 de `hoja-de-ruta.toml`): sea `G` un grafo simple con
vértices `V`. Un diagrama sobre `G` (`Diagrama G`) da un módulo `P_v` por vértice, una
interfaz `Q_e` por arista y funciones `r_{v,e} : P_v → Q_e` para cada extremo `v` de cada
arista `e`. Un estado global (`Diagrama.EsEstadoGlobal`) es una familia `(p_v)` con
`r_{v,e}(p_v) = r_{w,e}(p_w)` en toda arista `e = {v, w}`. El diagrama es compatible por
pares (`Diagrama.CompatiblePorPares`) si en toda arista todo estado de un extremo es
compatible con alguno del otro. Entonces:

1. Si `G` es un árbol (conexo y sin ciclos, finito o no), en todo diagrama compatible por
   pares sobre `G` todo estado local se extiende a uno global: para todo `v₀` y todo
   `x ∈ P_{v₀}` hay un estado global con `p_{v₀} = x`.
2. Si `G` tiene un ciclo, hay un diagrama sobre `G` con `P_v = Q_e = Bool` y todas las
   `r_{v,e}` biyectivas (por lo tanto compatible por pares, con módulos no vacíos) que no
   tiene ningún estado global.
3. En consecuencia, para `G` conexo: `G` es un árbol si y sólo si en todo diagrama
   compatible por pares sobre `G` todo estado local se extiende a un estado global.

Interpretación: en una arquitectura cuyo grafo de módulos e interfaces no tiene ciclos (una
cadena de capas, un árbol de módulos) alcanza con chequear las interfaces de a pares; un
ciclo de ese grafo es exactamente lo que puede obstruir.

Fuente: «Reporte sobre GAIA», §5.6, preguntas «¿La compatibilidad por pares es suficiente
para la compatibilidad global?» y «¿Qué papel desempeñan los ciclos del complejo
simplicial?». El informe sólo pregunta; las definiciones y los tres puntos son
reconstrucción propia, análoga al teorema de Beeri, Fagin, Maier y Yannakakis (J. ACM 30,
1983) sobre esquemas acíclicos de bases de datos.

Diferencias con el objetivo de la hoja de ruta: ninguna de contenido. Los puntos 1 y 3 se
enuncian para módulos e interfaces en universos arbitrarios (`w₁`, `w₂`), con `V` en
cualquier universo `u`; el diagrama del punto 2 está en `Type`. En el punto 2 la
compatibilidad por pares se afirma explícitamente además de la biyectividad. -/
def ParesAlcanzanSiYSoloSiArbol : Prop :=
  ∀ (V : Type u) (G : SimpleGraph V),
    -- 1. sobre un árbol, compatible por pares ⟹ todo estado local se extiende
    (G.IsTree →
      ∀ D : Diagrama.{u, w₁, w₂} G, D.CompatiblePorPares → D.TodoLocalSeExtiende) ∧
    -- 2. con un ciclo, hay un diagrama booleano biyectivo sin estados globales
    ((∃ (v : V) (c : G.Walk v v), c.IsCycle) →
      ∃ r : ∀ (e : G.edgeSet) (v : V), v ∈ (e : Sym2 V) → Bool → Bool,
        (∀ (e : G.edgeSet) (v : V) (hv : v ∈ (e : Sym2 V)),
          Function.Bijective (r e v hv)) ∧
        (Diagrama.booleano G r).CompatiblePorPares ∧
        ∀ p : V → Bool, ¬ (Diagrama.booleano G r).EsEstadoGlobal p) ∧
    -- 3. para `G` conexo: árbol ⟺ compatible por pares siempre alcanza
    (G.Connected →
      (G.IsTree ↔
        ∀ D : Diagrama.{u, w₁, w₂} G, D.CompatiblePorPares → D.TodoLocalSeExtiende))

end LeanGaia.ArbolCompatibilidadPares
