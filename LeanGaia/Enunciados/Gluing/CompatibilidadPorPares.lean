import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.CategoryTheory.Limits.Final
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.CategoryTheory.Types.Basic

/-!
# Q16.1. Una familia compatible por pares es un estado global (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §5.6 («Compatibilidad local y
ensamblaje global»): «La organización simplicial permite pensar una arquitectura como
módulos que comparten interfaces. […] Consideremos un diagrama de coalgebras
`P₁ ⟶ P₁₂ ⟵ P₂`. Un posible espacio de estados global es el pullback `P = P₁ ×_{P₁₂} P₂`»,
y sus «Preguntas posteriores»: «¿La compatibilidad por pares es suficiente para la
compatibilidad global?», «¿Qué obstrucciones aparecen en dimensiones superiores?».

Objetivo Q16.1 de `hoja-de-ruta.toml`, paso de la pregunta abierta P16.

## Lo que dice la fuente y lo que es reconstrucción propia

El informe sólo plantea el cospan `P₁ ⟶ P₁₂ ⟵ P₂` (dos módulos y una interfaz) y deja las
dos preguntas abiertas. **Todo el enunciado es reconstrucción propia**: el diagrama de
módulos e interfaces sobre un complejo simplicial, la reducción al 1-esqueleto y la lectura
de «compatibilidad» que se responde acá (la de una familia de estados, uno por módulo). El
criterio «un funtor es inicial si y sólo si sus categorías coma son conexas» es el dual de
Mac Lane, *Categories for the Working Mathematician*, IX.3 (funtores finales), y en Mathlib
es la definición de `Functor.Initial`.

## Decisiones de formalización

* **El complejo.** `K : PreAbstractSimplicialComplex V` de Mathlib: una familia de `Finset V`
  no vacíos, cerrada por subconjuntos no vacíos. Es exactamente la definición del objetivo.
  No se pide que todo `v : V` sea vértice de `K` (`AbstractSimplicialComplex V`, que
  extiende a la anterior): el enunciado vale igual y ese caso queda incluido vía
  `AbstractSimplicialComplex.toPreAbstractSimplicialComplex`.
* **El poset de caras como categoría.** `Caras K` es el subtipo `{σ : Finset V // σ ∈ K}`
  con el orden de inclusión de `Finset` (`Subtype.partialOrder`) y la categoría que Mathlib
  le da a todo preorden (`Preorder.smallCategory`): hay un único morfismo `σ ⟶ τ`
  exactamente cuando `σ ⊆ τ`. No se construye ninguna categoría nueva.
* **El 1-esqueleto.** `𝒦_{≤1}` es la subcategoría plena de las caras con a lo sumo dos
  elementos (`ObjectProperty.FullSubcategory`), y `ι` es su inclusión `ObjectProperty.ι`
  de Mathlib (`inclusionEsqueleto K`).
* **Diagramas.** Un diagrama de módulos e interfaces sobre `K` en `C` es un funtor
  `D : Caras K ⥤ C`, covariante: de cada cara hacia las caras que la contienen (del módulo
  `D_{v}` a la interfaz `D_{v,w}`), como en el cospan `P₁ ⟶ P₁₂ ⟵ P₂` del informe, que es el
  caso de una sola arista.
* **Punto 1.** `(inclusionEsqueleto K).Initial`. Por definición de `Functor.Initial`, dice
  que para toda cara `τ` la categoría `CostructuredArrow ι τ` (los vértices y aristas de
  `K` contenidos en `τ`, ordenados por inclusión) es conexa (`IsConnected`: no vacía y
  conexa).
* **Punto 2.** Para toda categoría `C` (universos arbitrarios) y todo `D : Caras K ⥤ C`.
  «Un cono es límite» se escribe `Nonempty (IsLimit c)`, y «su restricción a `𝒦_{≤1}`» es
  `c.whisker ι`, un cono sobre `ι ⋙ D`. El caso `C = Coalg(F)` del objetivo es
  `C := CategoryTheory.Endofunctor.Coalgebra F` (la categoría de T1); no se enuncia aparte
  porque es una instancia del `∀ C`.
* **Punto 3.** Las secciones son `Functor.sections` de Mathlib. Los *vértices de `K`* son los
  `v : V` con `{v} ∈ K` (`Vertices K`). Una familia `(p_v)` es `∀ v : Vertices K, D_{v}`;
  es dependiente porque cada módulo tiene su propio tipo de estados.
* **Compatibilidad por pares, sin `DecidableEq`.** El objetivo la escribe con la arista
  `{v, w}`; en Lean, el `Finset` `{v, w}` necesita `DecidableEq V`. Para no cargar esa
  hipótesis se cuantifica sobre las aristas `e` de `K` (caras con exactamente dos
  elementos) y sobre los vértices `v`, `w` contenidos en `e`. Es la misma condición: si
  `v ≠ w` entonces `e = {v, w}`, y si `v = w` la ecuación es trivial.
* **«Restringir a los vértices es una biyección».** Se define la función
  `restringirAVertices D` de las secciones de `D` en las familias compatibles por pares
  (que la restricción de una sección sea compatible por pares es parte de la definición) y
  se pide `Function.Bijective`. Inyectiva: un estado global queda determinado por los
  estados de los módulos. Sobreyectiva: toda familia compatible por pares viene de un
  estado global.

## Diferencias con el objetivo

Ninguna de contenido. El punto 1 implica el 2 por resultados de Mathlib
(`Functor.Initial.isLimitWhiskerEquiv`, `Functor.Initial.hasLimit_of_comp`,
`Functor.Initial.comp_hasLimit`); se enuncian los dos porque el objetivo los pide. El
punto 3 se enuncia directamente sobre `D : Caras K ⥤ Type w` y no como corolario del 2.

## Lo que no se afirma

Que haya familias compatibles por pares: `restringirAVertices D` puede ser una biyección
entre dos tipos vacíos (Q16.2, Q16.3). Tampoco se afirma nada sobre endofuntores ni sobre
la dinámica del ensamblado (T5, Q16.4).
-/

namespace LeanGaia.CompatibilidadPorPares

open CategoryTheory CategoryTheory.Limits

universe w w' v' u'

variable {V : Type w}

/-- **El poset de caras** de un complejo simplicial abstracto `K`, ordenado por inclusión.
Es el subtipo de los `Finset V` que son caras de `K`, con el orden heredado de `Finset V`;
Mathlib lo ve como categoría (`Preorder.smallCategory`): hay un único morfismo `σ ⟶ τ`
exactamente cuando `σ ⊆ τ`.

Sólo le da nombre al subtipo: Mathlib tiene `PreAbstractSimplicialComplex` con su instancia
`SetLike`, pero no nombra el poset de caras. -/
abbrev Caras (K : PreAbstractSimplicialComplex V) : Type w :=
  {σ : Finset V // σ ∈ K}

/-- **Los vértices de `K`**: los `v : V` cuyo singulete `{v}` es una cara de `K`. En un
`PreAbstractSimplicialComplex` no todo `v : V` tiene que ser vértice (sí en un
`AbstractSimplicialComplex`). Definición propia: Mathlib no le da nombre. -/
abbrev Vertices (K : PreAbstractSimplicialComplex V) : Type w :=
  {v : V // ({v} : Finset V) ∈ K}

/-- La cara `{v}` de un vértice `v` de `K`: el índice del módulo `D_{v}` de un diagrama
`D : Caras K ⥤ C`. -/
def caraDeVertice {K : PreAbstractSimplicialComplex V} (v : Vertices K) : Caras K :=
  ⟨{v.1}, v.2⟩

/-- La propiedad «ser un vértice o una arista»: las caras de `K` con a lo sumo dos
elementos (dimensión `≤ 1`). -/
def EsVerticeOArista (K : PreAbstractSimplicialComplex V) : ObjectProperty (Caras K) :=
  fun σ => σ.1.card ≤ 2

/-- **El 1-esqueleto** `𝒦_{≤1}` del poset de caras: la subcategoría plena de los vértices y
las aristas de `K` (`ObjectProperty.FullSubcategory` de Mathlib). -/
abbrev Esqueleto (K : PreAbstractSimplicialComplex V) : Type w :=
  (EsVerticeOArista K).FullSubcategory

/-- **La inclusión** `ι : 𝒦_{≤1} ⥤ 𝒦` del 1-esqueleto en el poset de caras: es
`ObjectProperty.ι` de Mathlib. -/
abbrev inclusionEsqueleto (K : PreAbstractSimplicialComplex V) : Esqueleto K ⥤ Caras K :=
  (EsVerticeOArista K).ι

/-- **Compatibilidad por pares** de una familia de estados `(p_v)`, uno por vértice de `K`,
para un diagrama de tipos `D : Caras K ⥤ Type w'`: para toda arista `e` de `K` (cara con
exactamente dos elementos) y todo par de vértices `v`, `w` contenidos en `e`, los estados
`p_v` y `p_w` tienen la misma imagen en la interfaz `D_e`:
`D({v} ⊆ e)(p_v) = D({w} ⊆ e)(p_w)`.

Es la condición «`D({v} ⊆ {v,w})(p_v) = D({w} ⊆ {v,w})(p_w)` para toda arista `{v, w}` de
`K`» del objetivo Q16.1, escrita sin `DecidableEq V`: si `v ≠ w` entonces `e = {v, w}`, y
si `v = w` la ecuación es trivial. Reconstrucción propia (el informe, §5.6, sólo pregunta
por «la compatibilidad por pares»). -/
def CompatiblePorPares {K : PreAbstractSimplicialComplex V} (D : Caras K ⥤ Type w')
    (p : ∀ v : Vertices K, D.obj (caraDeVertice v)) : Prop :=
  ∀ (e : Caras K), e.1.card = 2 →
    ∀ (v w : Vertices K) (hv : caraDeVertice v ≤ e) (hw : caraDeVertice w ≤ e),
      D.map (homOfLE hv) (p v) = D.map (homOfLE hw) (p w)

/-- **Restringir un estado global a los vértices**: una sección `(p_σ)_{σ ∈ K}` de
`D : Caras K ⥤ Type w'` va a la familia `(p_{v})_v` de sus valores en los vértices, que es
compatible por pares porque `D({v} ⊆ e)(p_{v}) = p_e = D({w} ⊆ e)(p_{w})`. -/
def restringirAVertices {K : PreAbstractSimplicialComplex V} (D : Caras K ⥤ Type w')
    (s : D.sections) :
    {p : ∀ v : Vertices K, D.obj (caraDeVertice v) // CompatiblePorPares D p} :=
  ⟨fun v => s.1 (caraDeVertice v), fun _ _ _ _ hv hw =>
    (s.2 (homOfLE hv)).trans (s.2 (homOfLE hw)).symm⟩

/-- **Q16.1. Una familia compatible por pares es un estado global.**

Enunciado informal (reconstrucción propia sobre el informe, §5.6): sea `K` un complejo
simplicial abstracto con vértices en `V` (una familia de subconjuntos finitos no vacíos de
`V`, cerrada por subconjuntos no vacíos), `𝒦 = Caras K` su poset de caras, ordenado por
inclusión y visto como categoría, y `ι : 𝒦_{≤1} ⥤ 𝒦` la inclusión del subposet de los
vértices y las aristas. Un diagrama de módulos e interfaces sobre `K` es un funtor
`D : 𝒦 ⥤ C`: un módulo `D_{v}` por vértice, una interfaz `D_σ` por cada cara de dimensión
`≥ 1` y un morfismo `D_σ ⟶ D_τ` por cada inclusión `σ ⊆ τ`.

1. `ι` es un funtor inicial: para toda cara `τ`, la categoría de los vértices y aristas de
   `K` contenidos en `τ` es conexa.
2. Para toda categoría `C` (en particular `Coalg(F)`) y todo `D : 𝒦 ⥤ C`: un cono sobre `D`
   es límite si y sólo si su restricción a `𝒦_{≤1}` es límite de `ι ⋙ D`; y `D` tiene
   límite si y sólo si lo tiene `ι ⋙ D`.
3. Para todo `D : 𝒦 ⥤ Type w'`, restringir a los vértices (`restringirAVertices D`) es una
   biyección entre las secciones de `D` (las familias `(p_σ)_{σ ∈ K}` con
   `D(σ ⊆ τ)(p_σ) = p_τ` para toda inclusión: los estados globales) y las familias `(p_v)`,
   indexadas por los vértices de `K`, compatibles por pares (`CompatiblePorPares`).

Interpretación: para una familia de estados, uno por módulo, ser compatible por pares ya es
ser compatible globalmente; las interfaces de dimensión `≥ 2` no agregan condiciones y el
espacio de estados global depende sólo de los módulos y de las interfaces por pares. Lo que
la compatibilidad por pares no garantiza es que tal familia exista (Q16.2, Q16.3).

Fuente: informe, §5.6, «¿La compatibilidad por pares es suficiente para la compatibilidad
global?» y «¿Qué obstrucciones aparecen en dimensiones superiores?». El informe sólo hace
las preguntas; el enunciado y la reducción al 1-esqueleto son reconstrucción propia. El
criterio de funtor inicial por comas conexas es el dual de Mac Lane, *Categories for the
Working Mathematician*, IX.3. -/
def FamiliaCompatiblePorParesEsEstadoGlobal : Prop :=
  ∀ (V : Type w) (K : PreAbstractSimplicialComplex V),
    (inclusionEsqueleto K).Initial ∧
    (∀ (C : Type u') [Category.{v'} C] (D : Caras K ⥤ C),
      (∀ c : Cone D,
        Nonempty (IsLimit c) ↔ Nonempty (IsLimit (c.whisker (inclusionEsqueleto K)))) ∧
      (HasLimit D ↔ HasLimit (inclusionEsqueleto K ⋙ D))) ∧
    (∀ D : Caras K ⥤ Type w', Function.Bijective (restringirAVertices D))

end LeanGaia.CompatibilidadPorPares
