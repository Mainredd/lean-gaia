# lean-gaia

Lean GAIA is a Lean 4 formalization of results related to *GAIA* (Mahadevan 2024), *Categories for AGI* (Mahadevan 2026), and the Transformer.

In this repository, a result counts as *proved* when it compiles in the Lean kernel without `sorry`. Continuous integration forbids `admit`, `axiom`, and `native_decide` (and other escapes) in the formalization.

The library is built by an automated factory that combines Lean kernel checking, adversarial review, and CI. Project rules are in [AGENTS.md](AGENTS.md).

Formalización en Lean 4 de resultados vinculados a *GAIA* (Mahadevan 2024), al
libro *Categories for AGI* (Mahadevan 2026) y al Transformer, trabajando con
agentes. Las reglas, para personas y agentes, están en [AGENTS.md](AGENTS.md).

Ciclo: se aprueba un enunciado → un agente escribe la prueba → se integra sola
si compila sin trampas. Diseño en
[`docs/superpowers/specs/`](docs/superpowers/specs/2026-11-25-ciclo-automatico-design.md).

## Qué hay en el repositorio

| Carpeta | Contenido |
|---|---|
| `LeanGaia/Enunciados/` | Definiciones y enunciados (`Foundations/`, `Simplicial/`, `Lifting/`, `Gluing/`, `Dynamics/`, `Transformers/`) |
| `LeanGaia/Pruebas/` | Las pruebas, con la misma estructura por área |
| [`fuentes/`](fuentes/README.md) | El paper, el libro, el reporte de trabajo y la bibliografía consultada |
| [`notas/libro/`](notas/README.md) | Una nota por capítulo del libro (extracción asistida, sin revisar) |
| [`notas/consultas/`](notas/README.md) | Libro frente a paper; auditoría de `catagi` y Mathlib; auditoría bibliográfica independiente |

## Conclusión: qué está probado, qué se rompe en GAIA y qué sigue

No existe una única prueba que refute *todo* GAIA como programa (es un marco programático amplio, no un solo teorema falsable). Lo que sí muestran las pruebas en Lean 4 de este repositorio —junto con la auditoría del libro de 2026 y la literatura independiente— es que **las afirmaciones literales del paper GAIA (2024) fallan tal como están escritas**, y que las piezas que sí cierran coinciden en gran medida con resultados ya conocidos bajo otros nombres.

### 1. Qué está probado directamente en Lean 4 *(sin `sorry`, pendiente de revisión humana de los enunciados `Q*` y `A5`)*

- **Los horns en `Learn` no dan un mecanismo nuevo de aprendizaje (`Q10.1–Q10.4`):** sobre representantes de `Learn`, llenar el horn interno $\Lambda^2_1$ es simplemente la composición usual de dos aprendices —en sus coordenadas originales ([`HornInternoLineal.lean`](LeanGaia/Pruebas/Simplicial/HornInternoLineal.lean), `Q10.2`)—, y llenar el horn externo $\Lambda^2_0$ con segunda arista $\mathrm{id}_A$ exige una inversa a izquierda que **nunca existe si hay al menos un parámetro entrenable** ([`HornsExternosInversas.lean`](LeanGaia/Pruebas/Simplicial/HornsExternosInversas.lean), `Q10.3`).
- **La dinámica coalgebraica obstruye el levantamiento simplicial (`T9`, `Q13.1–Q13.3`):** existen problemas de levantamiento (en dimensión 0 en `T9` y en un horn externo de dimensión 2 sobre un nervio en `Q13.2`) con solución simplicial pero **ninguna solución compatible con la actualización coalgebraica** ([`ObstruccionLevantamiento.lean`](LeanGaia/Pruebas/Lifting/ObstruccionLevantamiento.lean), [`HornsInternosNervios.lean`](LeanGaia/Pruebas/Simplicial/HornsInternosNervios.lean)). Dos condiciones suficientes verificadas son la unicidad a lo sumo contra $F(Up)$ (`Q13.1`) y la transferencia adjunta contra flechas $R(q)$ hacia espacios colibres de trayectorias (`Q13.3`).
- **El ensamblaje local–global ingenuo falla (`Q16.2`, `Q15.3`):** la compatibilidad por pares en todas las interfaces no garantiza que exista siquiera un estado global —contraejemplo explícito con un aprendiz de 1 bit oculto en un ciclo ([`TrianguloTorcido.lean`](LeanGaia/Pruebas/Gluing/TrianguloTorcido.lean))— y sin preservación de pullbacks del endofuntor el ensamblaje **puede perder la unicidad y la propiedad universal** ([`EnsamblajeSym2.lean`](LeanGaia/Pruebas/Gluing/EnsamblajeSym2.lean)).
- **Bug heredado en *Backprop as Functor* (`A5`):** el cociente por difeomorfismos o reparametrizaciones lineales arbitrarias de Fong–Spivak–Tuyéras (2019) rompe el descenso por gradiente —contraejemplo formalizado por escala `p ↦ 2p` en [`ReglaDelta.lean`](LeanGaia/Pruebas/Dynamics/ReglaDelta.lean) (`ReparametrizacionPorEscalaFalla`)—; la versión formalizada en [`Retropropagacion.lean`](LeanGaia/Pruebas/Foundations/Retropropagacion.lean) exige restringirse a isometrías afines.

### 2. Qué es relevamiento preliminar *(presunto, sin lectura completa de los PDFs externos)*

La auditoría bibliográfica ([`03-auditoria-literatura-independiente.md`](notas/consultas/03-auditoria-literatura-independiente.md)) indica —a nivel de relevamiento web y referencias primarias, sin cotejo teorema a teorema de los PDFs completos— que lo que sí funciona en GAIA ya está cubierto en literatura independiente:
- aprendices como coálgebras (`Q1`) → coálgebras polinomiales (**Spivak 2021**, `Poly`; **Rutten 2000**);
- ensamblaje sobre complejos simpliciales (`T5`, `Q15–Q16`) y el 2-símplice cuadrático (`§6`, `P24–P28`) → **haces celulares** y optimización distribuida sobre haces (**Curry 2014**; **Hansen & Ghrist 2019, 2021**; **Bodnar et al. 2022**);
- estabilidad aproximada (`T8`) → bisimulación aproximada (**Girard & Pappas 2007**);
- extensiones de Kan métricas (`P22`) → extensiones clásicas de McShane–Whitney (**Lawvere 1973**).

### 3. ¿Se podría continuar si uno pidiera menos?

**Sí.** Las obstrucciones probadas acá (`Q10.3`, `T9`, `Q13.2`, `Q16.2`) aplican a la **versión estricta y 1-categórica** de GAIA 2024. Se podría continuar debilitando las exigencias:
- **Compatibilidad laxa o aproximada (`P9`, `P18`):** en lugar de exigir conmutatividad exacta ($r T_X = T_Y r$) o existencia de secciones globales exactas, medir y penalizar la incompatibilidad (como la energía de Dirichlet del haz $\|\delta^0 x\|^2$).
- **Pasar a 2-categorías (`P30`):** en vez de llenar horns externos en la 1-categoría `Learn` (donde falla `Q10.3`), estudiar rellenos «a menos de 2-celda» en $\mathbf{Para}(\mathbf{Lens})$.
- **Verificar antes de descartar `L8` (`P24–P28`):** leer el PDF de Hansen & Ghrist (Allerton 2019) para comprobar si la condición exacta de semiconjugación de pasos de gradiente (`T6`) queda absorbida o deja un recorte propio.

### 4. Qué propone el propio autor (2025–2026) y qué avances hay por otro lado

- **El propio Mahadevan se corrió de GAIA 2024:** en *Categories for AGI* (2026, pp. 87–89; ver [`01-libro-y-paper.md`](notas/consultas/01-libro-y-paper.md)) retira «backprop = horn filler» y lo reemplaza por *Diagrammatic Backpropagation* (una pérdida que penaliza residuos entre caminos conmutativos) y arquitecturas heurísticas (*Geometric Transformer* / `GT-Lite`, *Kan Extension Transformer*, *TopoCoend*). Sus preprints recientes (2025–2026) desplazan el foco hacia **topos, causalidad y homotopía sobre categorías de Markov para LLMs**: *Topos Causal Models* (`arXiv:2508.08295`), *Categorical Homotopy Theory for LLMs* (`arXiv:2508.10018`), *DEMOCRITUS* (`arXiv:2512.07796`) y *PROMETHEUS* (`arXiv:2605.12835`, *Topos World Models* con mapas de restricción y *gluing diagnostics*).
- **Avances independientes por otro lado:**
  - **Categorical Deep Learning** (**Gavranović, Lessard, Dudzik, von Glehn, Araújo y Veličković**, ICML 2024, `arXiv:2402.15332`, continuando **Cruttwell et al. 2021**): resuelve los límites 1-categóricos pasando a la **2-categoría** $\mathbf{Para}(\mathcal C)$ junto con **mónadas** y (co)álgebras laxas (unificando equivarianza, *weight tying* y arquitecturas recurrentes).
  - **Haces celulares y difusión en haces** (**Hansen & Ghrist 2019, 2021**; **Hansen & Gebhart 2020**; **Bodnar et al. 2022**, *Neural Sheaf Diffusion*): desarrollan el ensamblaje local–global con restricciones aprendidas y regularización vía Laplaciano del haz.

## De dónde partimos

Detalle en [`notas/consultas/`](notas/consultas/).

- **El libro corrige al paper pero no agrega teoremas sobre el Transformer.**
  Retira o rebaja «retropropagación como coálgebra», «el aprendizaje resuelve
  horns» y el Yoneda métrico; redefine $\mathcal C_T$ (Def. 27) de forma bien
  tipada.
- **`catagi`, la formalización del autor, compila pero no sirve de base.** Sus
  enunciados son mucho más débiles que los del libro: su $\mathcal C_T$ son
  todas las funciones entre arreglos de `Float`, y su funtor de
  retropropagación no involucra derivadas.
- **Mathlib ya tiene** coálgebras de un endofuntor con Lambek, semiconjugación e
  iteradas, punto fijo de Banach, conjuntos simpliciales, horns, cuasicategorías,
  nervio y propiedades de levantamiento.
- **Mathlib no tiene** softmax, atención, `Learn`/`Para` ni retropropagación.

## Hoja de ruta y lista de enunciados

<details>
<summary>Desplegar hoja de ruta completa, diagrama y tablas de enunciados (T1–T10, A1–A5, Q*)</summary>

<!-- hoja-de-ruta:inicio (generado por scripts/hoja_de_ruta.py; no editar a mano) -->

## Hoja de ruta

Los objetivos T1–T10 son los del informe «GAIA: estado del arte, problemas abiertos y programa de formalización» (`fuentes/`), agrupados por su orden de prioridades (§10). Los A1–A5 estudian el Transformer y los aprendices de Fong–Spivak–Tuyéras. El estado se calcula solo a partir del código Lean; los datos están en [`hoja-de-ruta.toml`](hoja-de-ruta.toml). Resultados en detalle: [`CONTENTS.md`](CONTENTS.md); paper: [`paper/paper.pdf`](paper/paper.pdf).

**Progreso: 34 de 35 objetivos probados** `███████████████████░`

✅ Probado · ❌ Refutado · 📝 Enunciado aprobado, falta la prueba · 💬 Enunciado en discusión · ⬜ Pendiente

```mermaid
flowchart LR
  subgraph E1["1. Auditoría bibliográfica y de Lean ✅"]
    E1x["GAIA 2024, libro 2026, Mathlib y catagi. Hecha: ver notas/consultas/."]
  end
  subgraph E2["2. Definiciones y compatibilidad"]
    T1["T1 · Categoría de sistemas dinámicos"]:::probado
    T2["T2 · Compatibilidad simplicial–coalgebraica"]:::probado
    Q1_1["Q1.1 · Aprendices como coálgebras"]:::probado
    Q1_2["Q1.2 · La coálgebra de actualización y lo que pierde"]:::probado
    Q1_3["Q1.3 · Bisimilitud de aprendices"]:::probado
    Q6_1["Q6.1 · Colímites de coálgebras"]:::probado
    Q6_2["Q6.2 · De una coálgebra por símplice a una por grado"]:::probado
    Q6_3["Q6.3 · Cuándo una coálgebra por grado viene de una por símplice"]:::probado
  end
  subgraph E3["3. Modelo concreto de aprendizaje"]
    T3["T3 · Compatibilidad de iteraciones"]:::probado
    T4["T4 · Preservación de puntos fijos"]:::probado
    T6["T6 · Actualizaciones cuadráticas"]:::probado
    Q10_1["Q10.1 · La regla delta es la retropropagación de una capa lineal"]:::probado
    Q10_2["Q10.2 · El horn interno de dos capas lineales"]:::probado
  end
  subgraph E4["4. Existencia, convergencia y estabilidad"]
    T5["T5 · Dinámicas sobre límites"]:::probado
    T7["T7 · Convergencia compatible"]:::probado
    T8["T8 · Estabilidad ante incompatibilidad aproximada"]:::probado
    Q15_1["Q15.1 · El funtor de aprendices preserva pullbacks"]:::probado
    Q15_2["Q15.2 · Ensamblaje de aprendices por pullback"]:::probado
    Q15_3["Q15.3 · Sin preservación, el ensamblaje puede perder la unicidad"]:::probado
    Q16_1["Q16.1 · Una familia compatible por pares es un estado global"]:::probado
    Q16_4["Q16.4 · Preservar pullbacks alcanza para ensamblar diagramas conexos finitos"]:::probado
  end
  subgraph E5["5. Obstrucciones y homotopía"]
    T9["T9 · Obstrucciones al levantamiento"]:::probado
    T10["T10 · Invariancia homotópica"]:::discusion
    Q10_3["Q10.3 · Horns externos de `Learn`: inversas a izquierda"]:::probado
    Q10_4["Q10.4 · Isomorfismos de `Learn` y horns externos con solución única"]:::probado
    Q13_1["Q13.1 · La unicidad hace compatible el levantamiento"]:::probado
    Q13_2["Q13.2 · Horns internos de nervios con dinámica"]:::probado
    Q13_3["Q13.3 · Coálgebras de trayectorias: levantar sin obstrucción"]:::probado
    Q16_2["Q16.2 · El triángulo torcido: compatibles por pares, sin estado global"]:::probado
    Q16_3["Q16.3 · Sobre un árbol la compatibilidad por pares alcanza; con un ciclo, no"]:::probado
  end
  subgraph E6["6. Transformers y aprendizaje composicional"]
    A1["A1 · Softmax y permutaciones"]:::probado
    A2["A2 · Autoatención equivariante"]:::probado
    A3["A3 · Bloque equivariante"]:::probado
    A4["A4 · C_T es una categoría"]:::probado
    A5["A5 · Learn y retropropagación"]:::probado
  end
  T1 --> T2
  T3 --> T6
  T1 --> T5
  T4 --> T7
  T7 --> T8
  T2 --> T9
  T2 --> T10
  A1 --> A2
  A2 --> A3
  A3 --> A4
  Q1_1 --> Q1_3
  Q6_1 --> Q6_2
  Q6_2 --> Q6_3
  A5 --> Q10_1
  Q10_1 --> Q10_2
  A5 --> Q10_3
  A5 --> Q10_4
  T1 --> Q13_1
  Q13_1 --> Q13_2
  T1 --> Q13_3
  Q1_1 --> Q15_1
  Q1_1 --> Q15_2
  T5 --> Q15_2
  T1 --> Q15_3
  T5 --> Q15_3
  T1 --> Q16_2
  Q1_1 --> Q16_2
  T5 --> Q16_4
  classDef probado fill:#1a7f37,stroke:#1a7f37,color:#ffffff
  classDef refutado fill:#cf222e,stroke:#cf222e,color:#ffffff
  classDef aprobado fill:#0969da,stroke:#0969da,color:#ffffff
  classDef discusion fill:#bf8700,stroke:#bf8700,color:#ffffff
  classDef pendiente fill:#f6f8fa,stroke:#8c959f,color:#24292f
  click T1 "https://github.com/Mainredd/lean-gaia/issues/28"
  click T2 "https://github.com/Mainredd/lean-gaia/issues/33"
  click T6 "https://github.com/Mainredd/lean-gaia/issues/29"
  click T5 "https://github.com/Mainredd/lean-gaia/issues/32"
  click T7 "https://github.com/Mainredd/lean-gaia/issues/30"
  click T8 "https://github.com/Mainredd/lean-gaia/issues/31"
  click T9 "https://github.com/Mainredd/lean-gaia/issues/38"
  click T10 "https://github.com/Mainredd/lean-gaia/issues/40"
  click A1 "https://github.com/Mainredd/lean-gaia/issues/34"
  click A2 "https://github.com/Mainredd/lean-gaia/issues/35"
  click A3 "https://github.com/Mainredd/lean-gaia/issues/36"
  click A4 "https://github.com/Mainredd/lean-gaia/issues/39"
  click A5 "https://github.com/Mainredd/lean-gaia/issues/37"
  click Q1_1 "https://github.com/Mainredd/lean-gaia/issues/78"
  click Q1_2 "https://github.com/Mainredd/lean-gaia/issues/79"
  click Q1_3 "https://github.com/Mainredd/lean-gaia/issues/80"
  click Q6_1 "https://github.com/Mainredd/lean-gaia/issues/90"
  click Q6_2 "https://github.com/Mainredd/lean-gaia/issues/91"
  click Q6_3 "https://github.com/Mainredd/lean-gaia/issues/92"
  click Q10_1 "https://github.com/Mainredd/lean-gaia/issues/99"
  click Q10_2 "https://github.com/Mainredd/lean-gaia/issues/100"
  click Q10_3 "https://github.com/Mainredd/lean-gaia/issues/101"
  click Q10_4 "https://github.com/Mainredd/lean-gaia/issues/102"
  click Q13_1 "https://github.com/Mainredd/lean-gaia/issues/120"
  click Q13_2 "https://github.com/Mainredd/lean-gaia/issues/121"
  click Q13_3 "https://github.com/Mainredd/lean-gaia/issues/122"
  click Q15_1 "https://github.com/Mainredd/lean-gaia/issues/133"
  click Q15_2 "https://github.com/Mainredd/lean-gaia/issues/134"
  click Q15_3 "https://github.com/Mainredd/lean-gaia/issues/135"
  click Q16_1 "https://github.com/Mainredd/lean-gaia/issues/149"
  click Q16_2 "https://github.com/Mainredd/lean-gaia/issues/150"
  click Q16_3 "https://github.com/Mainredd/lean-gaia/issues/151"
  click Q16_4 "https://github.com/Mainredd/lean-gaia/issues/152"
```

### 1. Auditoría bibliográfica y de Lean ✅

GAIA 2024, libro 2026, Mathlib y catagi. Hecha: ver notas/consultas/.

### 2. Definiciones y compatibilidad — 8/8 `██████████`

Objetos simpliciales coalgebraicos y correspondencia con transformaciones naturales.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| ✅ | **T1** Categoría de sistemas dinámicos | Dado un endofuntor $F : \mathcal C \to \mathcal C$, las coálgebras de $F$ con los morfismos compatibles con la dinámica forman una categoría (identidades y composición). | Ya está: `CategoryTheory.Endofunctor.Coalgebra`. | [#28](https://github.com/Mainredd/lean-gaia/issues/28) | `Coalgebras.CategoriaDeCoalgebras` |
| ✅ | **T2** Compatibilidad simplicial–coalgebraica | Los objetos simpliciales en $\mathrm{Coalg}(F)$ corresponden a objetos simpliciales $S$ de $\mathcal C$ con una transformación natural $c : S \Rightarrow F \circ S$; la naturalidad respecto de caras y degeneraciones equivale a la compatibilidad con todos los morfismos de $\Delta$. | `SimplicialObject` existe; la correspondencia no. | [#33](https://github.com/Mainredd/lean-gaia/issues/33) | `Simplicial.CompatibilidadSimplicialCoalgebraica` |
| ✅ | **Q1.1** Aprendices como coálgebras | Para tipos $A$, $B$ sea $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$, endofuntor de tipos que actúa sobre funciones en el factor $X$. (1) $c_L(p) = \bigl(I(p,-),\ (a,b) \mapsto (U(p,a,b),\ r(p,a,b))\bigr)$ da una biyección entre los aprendices $L = (P, I, U, r) : A \to B$ con espacio de parámetros $P$ y las estructuras de $F_{A,B}$-coálgebra $P \to F_{A,B}(P)$. (2) Una función $f : P \to P'$ es un morfismo de coálgebras $c_L \to c_{L'}$ si y sólo si $I'(f(p), a) = I(p, a)$, $U'(f(p), a, b) = f(U(p, a, b))$ y $r'(f(p), a, b) = r(p, a, b)$ para todos $p, a, b$. (3) Dos aprendices son equivalentes (biyección compatible con $I$, $U$ y $r$) si y sólo si $c_L$ y $c_{L'}$ son isomorfas en $\mathrm{Coalg}(F_{A,B})$. | `CategoryTheory.Endofunctor.Coalgebra` (con `Coalgebra.isoMk`). `Aprendiz` y `Aprendiz.Equivalentes` ya están en `LeanGaia.Retropropagacion` (A5): reusarlos. | [#78](https://github.com/Mainredd/lean-gaia/issues/78) | `AprendicesCoalgebras.AprendicesComoCoalgebras` |
| ✅ | **Q1.2** La coálgebra de actualización y lo que pierde | Sea $F_D(X) = X^{A \times B}$ y, para un aprendiz $L = (P, I, U, r) : A \to B$, $c_U : P \to P^{A \times B}$ con $c_U(p)(a,b) = U(p,a,b)$. (1) Una función $f : P \to P'$ es un morfismo de coálgebras $c_U \to c_{U'}$ si y sólo si $U'(f(p), a, b) = f(U(p, a, b))$ para todos $p, a, b$. (2) Si $L$ y $L'$ son equivalentes, $c_U$ y $c_{U'}$ son isomorfas en $\mathrm{Coalg}(F_D)$. (3a) Existen aprendices con coálgebras de actualización isomorfas que no son equivalentes si y sólo si ($A$ es no vacío y $B$ tiene al menos dos elementos) o ($A$ tiene al menos dos elementos y $B$ es no vacío). (3b) Bajo la primera condición hay un par que difiere sólo en $I$. (3c) Bajo la segunda hay un par que difiere sólo en $r$. En ambos pares se conservan $P$ y $U$ y los aprendices son inequivalentes. | `CategoryTheory.Endofunctor.Coalgebra`; el funtor $X \mapsto X^{A \times B}$ sobre tipos no tiene nombre propio. `Aprendiz` y `Aprendiz.Equivalentes` ya están en `LeanGaia.Retropropagacion` (A5): reusarlos. | [#79](https://github.com/Mainredd/lean-gaia/issues/79) | `CoalgebraActualizacion.CoalgebraActualizacionPierde` |
| ✅ | **Q1.3** Bisimilitud de aprendices | Con $F_{A,B}$ y $c_L$ como en Q1.1, para aprendices $L$ (parámetros $P$) y $L'$ (parámetros $P'$) de $A$ en $B$, sea $p \sim p'$ si para toda lista finita $w$ de pares de entrenamiento $(a_i, b_i)$, los parámetros $p_w$ y $p'_w$ que resultan de actualizar en orden con $w$ cumplen $I(p_w, a) = I'(p'_w, a)$ y $r(p_w, a, b) = r'(p'_w, a, b)$ para todos $a$, $b$. Entonces: (1) $\sim$ es una bisimulación de Aczel–Mendler (hay una estructura de $F_{A,B}$-coálgebra sobre $\{(p, p') \mid p \sim p'\}$ que hace de las dos proyecciones morfismos de coálgebras hacia $c_L$ y $c_{L'}$); (2) toda bisimulación $R \subseteq P \times P'$ está contenida en $\sim$; (3) si $f : P \to P'$ es un morfismo de coálgebras $c_L \to c_{L'}$, entonces $p \sim f(p)$ para todo $p$. | No hay bisimulaciones para `Endofunctor.Coalgebra`. Referencia: `PFunctor.M` (coálgebra final de un funtor polinomial) y `PFunctor.M.bisim`; $F_{A,B}$ es polinomial. | [#80](https://github.com/Mainredd/lean-gaia/issues/80) | `Bisimilitud.BisimilitudAprendices` |
| ✅ | **Q6.1** Colímites de coálgebras | Sea $F : C \to C$ un endofuntor cualquiera y $U : \mathrm{Coalg}(F) \to C$ el funtor olvido. $U$ crea colímites: para toda categoría pequeña $J$ y todo diagrama $D : J \to \mathrm{Coalg}(F)$, si $U \circ D$ tiene un cocono colímite $(L, \iota_j)$ en $C$, hay una única estructura $c : L \to F(L)$ que hace de cada $\iota_j$ un morfismo de coálgebras, y con ella $((L, c), \iota_j)$ es colímite de $D$ en $\mathrm{Coalg}(F)$. En particular, si $C$ tiene colímites de forma $J$, también los tiene $\mathrm{Coalg}(F)$, y $U$ los preserva. No hace falta ninguna hipótesis sobre $F$. | Para una comónada, `Comonad.forgetCreatesColimit` crea colímites sin hipótesis de preservación. Q6.1 trata las coálgebras de un endofuntor arbitrario (`Endofunctor.Coalgebra`, `Coalgebra.forget`) mediante `CreatesColimitsOfSize`. | [#90](https://github.com/Mainredd/lean-gaia/issues/90) | `Coalgebras.ColimitesDeCoalgebras` |
| ✅ | **Q6.2** De una coálgebra por símplice a una por grado | Sea $X$ un conjunto simplicial, $\pi : \int X \to \Delta^{op}$ la proyección desde su categoría de elementos (objetos: pares $([n], \sigma)$ con $\sigma \in X_n$; es $(\Delta/X)^{op}$, así que los diagramas $M : (\Delta/X)^{op} \to \mathrm{Coalg}(F)$ del informe son funtores $\int X \to \mathrm{Coalg}(F)$), $C$ una categoría con coproductos indexados por los $X_n$ y $F : C \to C$. (1) Todo $M : \int X \to \mathrm{Coalg}(F)$ tiene extensión de Kan izquierda puntual $\mathrm{Lan}_\pi M$ a lo largo de $\pi$ (un objeto simplicial en $\mathrm{Coalg}(F)$), y en cada grado $n$ los morfismos $M([n], \sigma) \to (\mathrm{Lan}_\pi M)_n$ de la unidad, con $\sigma \in X_n$, forman un coproducto en $\mathrm{Coalg}(F)$: $(\mathrm{Lan}_\pi M)_n \cong \coprod_{\sigma \in X_n} M([n], \sigma)$. (2) En consecuencia $\mathrm{Lan}_\pi$ es adjunto a izquierda de la restricción $\pi^* : S \mapsto S \circ \pi$, de objetos simpliciales en $\mathrm{Coalg}(F)$ a diagramas $\int X \to \mathrm{Coalg}(F)$. (3) Si $X$ es terminal (cada $X_n$ tiene un único elemento: $X$ es canónicamente isomorfo a $\Delta^0$), $\pi^*$ es una equivalencia de categorías: una coálgebra por grado es lo mismo que una coálgebra por símplice de $\Delta^0$. | `CategoryTheory.CategoryOfElements.π` (`X.Elements` para `X : SSet`, que es `SimplicialObject (Type u)`), `Functor.HasPointwiseLeftKanExtension`, `Functor.lan` y `Functor.lanAdjunction`, `Limits.Cofan.IsColimit`. Los coproductos en `Coalgebra F` salen de Q6.1. | [#91](https://github.com/Mainredd/lean-gaia/issues/91) | `Coalgebras.CoalgebraPorGrado` |
| ✅ | **Q6.3** Cuándo una coálgebra por grado viene de una por símplice | Sean $F$ un endofuntor de tipos, $X$ un conjunto simplicial, $\pi:\int X\to\Delta^{op}$ y $S$ un objeto simplicial en $\mathrm{Coalg}(F)$ con subyacente $US$ y estructuras $c_n$. Existe $M$ con $S\cong\mathrm{Lan}_\pi M$ si y sólo si existe $q:US\to X$ cuyas fibras son subcoálgebras. Para un $q$ fijo vale un segundo bicondicional. La condición de fibras ($c_n(s)$ pertenece a la imagen de $F(\iota_{n,\sigma})$ para cada $s\in q_n^{-1}(\sigma)$, con $\iota_{n,\sigma}$ la inclusión) equivale a que existan $M$ y una unidad $\alpha:M\to S\circ\pi$ que exhiba a $S$ como extensión de Kan izquierda y cuyas componentes subyacentes sean inyectivas con imagen exactamente $q_n^{-1}(\sigma)$. El primer criterio sólo exige alguna graduación $q$. El segundo identifica los sumandos para la graduación prescrita. | `CategoryOfElements.π`, `overEquivPresheafCostructuredArrow` y `CategoryOfElements.costructuredArrowYonedaEquivalence` (diagramas sobre los elementos de $X$ frente a prehaces sobre $X$, sin coálgebras). En `Type`, $F(\iota_\sigma)$ es inyectiva si la fibra no es vacía, porque $\iota_\sigma$ tiene inversa a izquierda. | [#92](https://github.com/Mainredd/lean-gaia/issues/92) | `Coalgebras.CoalgebraPorGradoDesdeFibras` |

### 3. Modelo concreto de aprendizaje — 5/5 `██████████`

2-símplice de sistemas dinámicos con pérdidas cuadráticas.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| ✅ | **T3** Compatibilidad de iteraciones | Si $r\,T_X = T_Y\,r$, entonces $r\,T_X^n = T_Y^n\,r$ para todo $n \in \mathbb N$. | Ya está: `Function.Semiconj.iterate_right`. | — | `Control.SemiconjIterado` |
| ✅ | **T4** Preservación de puntos fijos | Si $r\,T_X = T_Y\,r$ y $T_X(x) = x$, entonces $T_Y(r(x)) = r(x)$. | Ya está: `Function.IsFixedPt.map`. | — | `Control.SemiconjPuntoFijo` |
| ✅ | **T6** Actualizaciones cuadráticas | En dimensión finita real, si $Q$ es simétrica, $L(p)=\tfrac12 p^\top Qp-b^\top p$ es diferenciable en todo $p$, con $DL(p)[w]=(Qp-b)^\top w$ y paso de gradiente $T(p)=p-\eta(Qp-b)$. Para las actualizaciones afines $T_i(p)=(I-\eta_i Q_i)p+\eta_i b_i$ y una restricción lineal $r$, $r T_\sigma=T_\tau r$ si y sólo si $\eta_\sigma rQ_\sigma=\eta_\tau Q_\tau r$ y $\eta_\sigma rb_\sigma=\eta_\tau b_\tau$. Este criterio vale para matrices arbitrarias. | `Matrix.toQuadraticMap'`, `Matrix.mulVec` y `Matrix.ext_of_mulVec_single`. | [#29](https://github.com/Mainredd/lean-gaia/issues/29) | `Cuadraticas.ActualizacionesCuadraticas` |
| ✅ | **Q10.1** La regla delta es la retropropagación de una capa lineal | Sea $e(x, y) = (x - y)^2/2$ el error cuadrático y $\varepsilon \in \mathbb R$. Para la capa lineal $\mathbb R^n \to \mathbb R^m$ de `Para` (parámetros $W \in \mathbb R^{m \times n}$, codificados en $\mathbb R^{mn}$; implementación $I(W, a) = W a$), el aprendiz $L_{\varepsilon,e}$ de la retropropagación de A5 es equivalente, en `Learn`, al aprendiz de la regla delta de Widrow–Hoff: parámetros $\mathbb R^{m \times n}$, $I(W, a) = W a$, $U(W, a, b) = W - \varepsilon\,(W a - b)\,a^{\top}$ y $r(W, a, b) = a - W^{\top}(W a - b)$. Es decir, con error cuadrático la retropropagación de Fong–Spivak–Tuyéras en una capa lineal es exactamente la regla LMS, y su pedido es el objetivo retropropagado. | `gradient` (`∇`) en `EuclideanSpace`, `Matrix.mulVec`, `Matrix.vecMulVec`, `Matrix.transpose`, `finProdFinEquiv` para codificar $\mathbb R^{m \times n}$ en $\mathbb R^{mn}$. `Aprendiz`, `Aprendiz.Equivalentes`, `ParaMor` y `retropropagacion` están en `LeanGaia.Retropropagacion` (A5): reusarlos. | [#99](https://github.com/Mainredd/lean-gaia/issues/99) | `ReglaDelta.ReglaDeltaEsRetropropagacion` |
| ✅ | **Q10.2** El horn interno de dos capas lineales | En la descripción del nervio de `Learn` por representantes módulo equivalencia, el horn interno $\Lambda^2_1$ con aristas $f : \mathbb R^n \to \mathbb R^m$ y $g : \mathbb R^m \to \mathbb R^l$ se llena, de forma única a menos de equivalencia, con la composición $f \cdot g$. Sean $f$ y $g$ los aprendices de la regla delta de Q10.1 con la misma tasa $\varepsilon$. (1) $f \cdot g$ tiene parámetros $(W_1, W_2)$, implementación $W_2 W_1 a$, actualización $U((W_1, W_2), a, c) = (W_1 - \varepsilon\, W_2^{\top} \delta\, a^{\top},\ W_2 - \varepsilon\, \delta\, (W_1 a)^{\top})$ con $\delta = W_2 W_1 a - c$, y pedido $r((W_1, W_2), a, c) = a - W_1^{\top} W_2^{\top} \delta$: es el paso de descenso por gradiente de $\tfrac12 \lVert W_2 W_1 a - c \rVert^2$ en $(W_1, W_2)$, la retropropagación clásica de una red lineal de dos capas. La identificación canónica que parte las coordenadas euclídeas y las reordena en $(W_1,W_2)$ es biyectiva y respeta $I,U,r$ punto a punto. (2) El filler no es la regla delta del producto: hay $\varepsilon$, $W_1$, $W_2$, $a$, $c$ (con $n = m = l = 1$) para los que $W_2' W_1' \neq W_2 W_1 - \varepsilon\, \delta\, a^{\top}$, donde $(W_1', W_2') = U((W_1, W_2), a, c)$. | `Matrix.mulVec`, `Matrix.vecMulVec`, `Matrix.transpose`. Nervios: `CategoryTheory.nerve`, `SSet.horn` y `CategoryTheory.Nerve.quasicategory` (los horns internos del nervio de una categoría se llenan), pero `Learn` no es una categoría de Mathlib: el horn se expresa sobre representantes, con `Aprendiz.comp` de A5. El aprendiz de la regla delta sale de Q10.1. | [#100](https://github.com/Mainredd/lean-gaia/issues/100) | `HornInternoLineal.HornInternoDosCapasLinealesEnCoordenadas` |

### 4. Existencia, convergencia y estabilidad — 8/8 `██████████`

Límites, puntos fijos y compatibilidad aproximada.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| ✅ | **T5** Dinámicas sobre límites | Sea $D : J \to \mathrm{Coalg}(F)$. Si el diagrama subyacente tiene límite en $\mathcal C$ y $F$ lo preserva, el límite admite una estructura de coálgebra compatible con las proyecciones. | No está (hay límites para coálgebras de comónadas, otro objeto). | [#32](https://github.com/Mainredd/lean-gaia/issues/32) | `Limites.DinamicasSobreLimites` |
| ✅ | **T7** Convergencia compatible | Si cada $P_\sigma$ es métrico completo no vacío, cada $T_\sigma$ es una contracción y $r_{\sigma,\tau} T_\sigma = T_\tau r_{\sigma,\tau}$, los puntos fijos de Banach cumplen $r_{\sigma,\tau}(p^*_\sigma) = p^*_\tau$. | Casi: `ContractingWith.fixedPoint`, `fixedPoint_unique`. | [#30](https://github.com/Mainredd/lean-gaia/issues/30) | `Convergencia.ConvergenciaCompatible` |
| ✅ | **T8** Estabilidad ante incompatibilidad aproximada | Si $d_Y(r T_X x, T_Y r x) \le \varepsilon$ para todo $x \in X$ y $T_Y$ es contracción de constante $q<1$, entonces $d_Y(r T_X^n x, T_Y^n r x) \le \varepsilon\,\frac{1-q^n}{1-q}$; con puntos fijos, $d_Y(r(x^*), y^*) \le \frac{\varepsilon}{1-q}$. | Cercano: `ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`. | [#31](https://github.com/Mainredd/lean-gaia/issues/31) | `Estabilidad.EstabilidadAproximada` |
| ✅ | **Q15.1** El funtor de aprendices preserva pullbacks | Sea $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$ el endofuntor de tipos de Q1.1 (`funtorAprendiz A B`). (1) $F_{A,B}$ preserva pullbacks: para todo cospan $X_1 \to X_{12} \leftarrow X_2$ de tipos, la imagen por $F_{A,B}$ del pullback es un pullback (en Mathlib, `PreservesLimitsOfShape WalkingCospan`). (2) $F_{A,B}$ preserva el objeto terminal si y sólo si $A$ es vacío o $A$ y $B$ tienen exactamente un elemento cada uno. (3) Si $A$ y $B$ no son vacíos y alguno de los dos tiene al menos dos elementos, $F_{A,B}$ tampoco preserva productos binarios (ya falla con dos copias del terminal). (4) Si $A$ o $B$ es vacío, o si ambos tienen un único elemento, $F_{A,B}$ preserva todos los productos binarios. Así, T5 se aplica a todo pullback de aprendices. En el régimen no vacío con algún tipo no trivial, la preservación falla ya para $1\times1$ y T5 no garantiza un producto sobre el producto de parámetros de dos aprendices cualesquiera. El tensor de `Learn` de A5 es otra construcción. | `funtorAprendiz` (Q1.1), `Limits.PreservesLimitsOfShape`, `Limits.WalkingCospan`, `Limits.Types.pullbackLimitCone`, `Limits.Types.PullbackObj`, `CategoryTheory.prod_preservesConnectedLimits` (producto por un objeto fijo y límites conexos), `Limits.PreservesLimit`, `Limits.IsTerminal`. No está la preservación para este funtor. | [#133](https://github.com/Mainredd/lean-gaia/issues/133) | `PreservacionFuntorAprendiz.FuntorAprendizPreservaPullbacks` |
| ✅ | **Q15.2** Ensamblaje de aprendices por pullback | Sean $L_1$, $L_2$, $L_{12}$ aprendices $A \to B$ (A5) y $f_1 : P_1 \to P_{12}$, $f_2 : P_2 \to P_{12}$ funciones que preservan $I$, $U$ y $r$ (morfismos de coálgebras de $F_{A,B}$, Q1.1). Sea $P = \{(p_1, p_2) : f_1(p_1) = f_2(p_2)\}$. (1) Hay un único aprendiz con espacio de parámetros $P$ para el que las dos proyecciones preservan $I$, $U$ y $r$; es el que actualiza por componentes: $I((p_1,p_2), a) = I_1(p_1, a)$, $U((p_1,p_2), a, b) = (U_1(p_1,a,b), U_2(p_2,a,b))$ (que queda en $P$) y $r((p_1,p_2), a, b) = r_1(p_1,a,b)$. (2) Las interfaces de los módulos coinciden sobre $P$: $I_1(p_1, a) = I_2(p_2, a)$ y $r_1(p_1,a,b) = r_2(p_2,a,b)$ para todo $(p_1,p_2) \in P$. (3) Es el pullback de aprendices: para todo aprendiz $L$ y funciones $g_1 : L.P \to P_1$, $g_2 : L.P \to P_2$ que preservan $I$, $U$ y $r$ con $f_1 \circ g_1 = f_2 \circ g_2$, hay una única $h : L.P \to P$ que preserva $I$, $U$ y $r$ con $\pi_1 \circ h = g_1$ y $\pi_2 \circ h = g_2$. Interpretación: es T5 hecho explícito para aprendices; (2) muestra la limitación de usar un solo $F_{A,B}$: sólo se ensamblan módulos que, sobre los estados compatibles, implementan la misma función y piden lo mismo. | `Aprendiz` (A5), `funtorAprendiz`, `estructuraDe`, `coalgebraDe` (Q1.1), `DinamicasSobreLimites` (T5) para el caso general, `Limits.Types.PullbackObj`. No está el ensamblaje de aprendices. | [#134](https://github.com/Mainredd/lean-gaia/issues/134) | `EnsamblajeAprendices.EnsamblajeDeAprendicesPorPullback` |
| ✅ | **Q15.3** Sin preservación, el ensamblaje puede perder la unicidad | Sea $F = \mathrm{Sym}^2$ el endofuntor de tipos de pares no ordenados ($X \mapsto \mathrm{Sym2}\,X$, con `Sym2.map` en funciones). Sean $X_1 = X_2 = \mathrm{Bool}$ con la dinámica constante $c(x) = \{\mathrm{false}, \mathrm{true}\}$, $X_{12} = \mathrm{Unit}$ con su única dinámica y $X_i \to X_{12}$ las funciones constantes (morfismos de coálgebras), cuyo pullback en tipos es $P = \mathrm{Bool} \times \mathrm{Bool}$. (1) $F$ no preserva ese pullback. (2) Hay dos estructuras distintas $c, c' : P \to \mathrm{Sym}^2 P$ compatibles con las dos proyecciones: $c(p) = \{(\mathrm{f},\mathrm{f}), (\mathrm{t},\mathrm{t})\}$ y $c'(p) = \{(\mathrm{f},\mathrm{t}), (\mathrm{t},\mathrm{f})\}$. (3) Con ninguna estructura compatible $(P, c)$ es un límite del cospan en $\mathrm{Coalg}(\mathrm{Sym}^2)$ en el sentido del punto 2 de T5: para cada estructura compatible hay un cono sin morfismo mediador. En este ejemplo los dos emparejamientos de sucesores tienen las mismas proyecciones. La falta de preservación puede romper tanto la unicidad de la estructura como la propiedad universal. | `Sym2`, `Sym2.map`, `Sym2.map_mk`, `Sym2.eq_iff`, `Endofunctor.Coalgebra`, `Limits.PreservesLimit`, `Limits.Types.pullbackLimitCone`; `DinamicasSobreLimites` (T5). Mathlib no empaqueta `Sym2` como funtor `Type ⥤ Type`: se arma con `Sym2.map` (`Sym2.map_id`, `Sym2.map_comp`). | [#135](https://github.com/Mainredd/lean-gaia/issues/135) | `EnsamblajeSym2.EnsamblajeNoUnicoSinPreservacion` |
| ✅ | **Q16.1** Una familia compatible por pares es un estado global | Sea $K$ un complejo simplicial abstracto con vértices en $V$ (una familia de subconjuntos finitos no vacíos de $V$, cerrada por subconjuntos no vacíos), $\mathcal K$ su poset de caras, ordenado por inclusión y visto como categoría, y $\mathcal K_{\le 1}$ el subposet de los vértices y las aristas (las caras de a lo sumo dos elementos). Un diagrama de módulos e interfaces sobre $K$ es un funtor $D : \mathcal K \to C$: un módulo $D_{\{v\}}$ por vértice, una interfaz $D_\sigma$ por cada cara de dimensión $\ge 1$ y un morfismo $D_\sigma \to D_\tau$ por cada inclusión $\sigma \subseteq \tau$; para una sola arista es el cospan $P_1 \to P_{12} \leftarrow P_2$ del informe. (1) La inclusión $\iota : \mathcal K_{\le 1} \to \mathcal K$ es un funtor inicial: para toda cara $\tau$, la categoría de los vértices y aristas contenidos en $\tau$ es conexa. (2) En consecuencia, para toda categoría $C$ (en particular $\mathrm{Coalg}(F)$) y todo $D : \mathcal K \to C$, un cono sobre $D$ es límite si y sólo si su restricción a $\mathcal K_{\le 1}$ es límite de $D \circ \iota$, y $D$ tiene límite si y sólo si lo tiene $D \circ \iota$. (3) En tipos: para $D : \mathcal K \to \mathrm{Type}$, restringir a los vértices es una biyección entre las secciones de $D$ (familias $(p_\sigma)_{\sigma \in K}$ con $D(\sigma \subseteq \tau)(p_\sigma) = p_\tau$ para toda inclusión) y las familias $(p_v)$, indexadas por los vértices de $K$, compatibles por pares: $D(\{v\} \subseteq \{v,w\})(p_v) = D(\{w\} \subseteq \{v,w\})(p_w)$ para toda arista $\{v,w\}$ de $K$. Interpretación: para una familia de estados, uno por módulo, ser compatible por pares ya es ser compatible globalmente; las interfaces de dimensión $\ge 2$ no agregan condiciones y el espacio de estados global depende sólo de los módulos y de las interfaces por pares. Lo que la compatibilidad por pares no garantiza es que tal familia exista (Q16.2, Q16.3). | `PreAbstractSimplicialComplex` y `AbstractSimplicialComplex` (`Mathlib.AlgebraicTopology.SimplicialComplex.Basic`; las caras son `Finset`), `Functor.Initial` (comas `CostructuredArrow` conexas), `Functor.Initial.isLimitWhiskerEquiv`, `Functor.Initial.hasLimit_of_comp`, `Functor.Initial.comp_hasLimit`, `Functor.sections`, `Monotone.functor`, `IsConnected`. No están el poset de caras como categoría ni este resultado. | [#149](https://github.com/Mainredd/lean-gaia/issues/149) | `CompatibilidadPorPares.FamiliaCompatiblePorParesEsEstadoGlobal` |
| ✅ | **Q16.4** Preservar pullbacks alcanza para ensamblar diagramas conexos finitos | Sea $C$ una categoría con objeto terminal y pullbacks, y $F : C \to C$ un endofuntor que preserva todos los pullbacks de $C$. (1) $F$ preserva el límite de todo diagrama $J \to C$ con $J$ finita y conexa; en particular preserva igualadores y el límite de cualquier ciclo finito de módulos e interfaces. No se pide que $F$ preserve el objeto terminal. (2) En consecuencia, para toda $J$ finita y conexa y todo diagrama $D : J \to \mathrm{Coalg}(F)$, $D$ tiene límite en $\mathrm{Coalg}(F)$ y el olvido $U : \mathrm{Coalg}(F) \to C$ lo preserva: el límite en $C$ de los estados tiene una única estructura de coálgebra compatible con las proyecciones, y con ella es el límite de $D$ (la conclusión de T5, sin suponer que $F$ preserva ese límite). Por Q15.1 el resultado se aplica a $F_{A,B}$. Aun cuando un ciclo impida la existencia de estados globales, el límite lleva la dinámica descrita. La conexidad importa, porque para $A,B$ no vacíos con alguno no trivial este funtor falla ya en $1\times1$. | `Limits.preservesFiniteLimits_of_preservesTerminal_and_pullbacks` (preservar terminal y pullbacks da todos los límites finitos), `Over.lift` (factorización por la rebanada sobre $F(1)$), `Over.preservesLimitsOfShape_forget_of_isConnected` y `Over.createsLimitsOfShapeForgetOfIsConnected` (el olvido de una rebanada preserva y crea límites conexos), `IsConnected`, `FinCategory`, `PreservesLimitsOfShape`, `WalkingCospan`. `DinamicasSobreLimites` (T5) da el paso (2). No está el enunciado «preservar pullbacks implica preservar límites conexos finitos». | [#152](https://github.com/Mainredd/lean-gaia/issues/152) | `LimitesConexos.PullbacksAlcanzanParaLimitesConexosFinitos` |

### 5. Obstrucciones y homotopía — 8/9 `█████████░`

Qué restricciones introduce la estructura superior.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| ✅ | **T9** Obstrucciones al levantamiento | Contraejemplo explícito: un problema de levantamiento con solución en la categoría subyacente pero sin solución en la categoría de coálgebras. | Hay `SSet.horn`, `SSet.stdSimplex`, `Endofunctor.Coalgebra` y `CommSq.HasLift`; el contraejemplo no. | [#38](https://github.com/Mainredd/lean-gaia/issues/38) | `Levantamiento.ObstruccionAlLevantamiento` |
| 💬 | **T10** Invariancia homotópica | Definir una equivalencia entre arquitecturas coalgebraicas simpliciales y estudiar qué propiedades dinámicas son invariantes. El informe lo deja para una segunda etapa: faltan decisiones matemáticas. | Sin relevar. | [#40](https://github.com/Mainredd/lean-gaia/issues/40) | — |
| ✅ | **Q10.3** Horns externos de `Learn`: inversas a izquierda | Llenar en el nervio de `Learn` el horn externo $\Lambda^2_0$ con aristas $f : A \to B$ y $h : A \to C$ es hallar $g : B \to C$ con $f \cdot g \simeq h$. (1) Para un aprendiz $f = (P, I, U, r) : A \to B$, existe $g : B \to A$ con $f \cdot g \simeq \mathrm{id}_A$ (el horn $\Lambda^2_0$ con $h = \mathrm{id}_A$ se llena) si y sólo si $P$ tiene exactamente un elemento $p_0$, $I(p_0, -) : A \to B$ es inyectiva, $r(p_0, a, -) : B \to A$ es sobreyectiva para todo $a$, y $A$ no es vacío o $B$ es vacío. (2) $f$ tiene inversa a izquierda si y sólo si todo horn $\Lambda^2_0$ con primera arista $f$ se llena: para todo $C$ y todo $h : A \to C$ hay $g$ con $f \cdot g \simeq h$. (3) El horn con $h=\mathrm{id}_A$ puede quedar obstruido. En particular, para todo $\varepsilon$, todo $e$ y todo $F : \mathbb R^n \to \mathbb R^m$ de `Para` con al menos un parámetro, ningún $g$ cumple $L_{\varepsilon,e}(F) \cdot g \simeq \mathrm{id}$. Por tanto falla el relleno de todos los horns externos con esa primera arista. El enunciado formal expresa la obstrucción sobre representantes. | `Function.Injective`, `Function.Surjective`, `Function.invFun`. `Aprendiz`, `Aprendiz.comp`, `Aprendiz.id`, `Aprendiz.Equivalentes`, `retropropagacion` y las leyes de categoría (`LearnMonoidalSimetrica`) están en A5. Mathlib no tiene `Learn`; `SSet.KanComplex` y `SSet.horn` dan el vocabulario. | [#101](https://github.com/Mainredd/lean-gaia/issues/101) | `HornsExternos.HornsExternosInversasIzquierda` |
| ✅ | **Q10.4** Isomorfismos de `Learn` y horns externos con solución única | (1) Un aprendiz $f = (P, I, U, r) : A \to B$ es un isomorfismo de `Learn` (hay $g$ con $f \cdot g \simeq \mathrm{id}_A$ y $g \cdot f \simeq \mathrm{id}_B$) si y sólo si $P$ tiene exactamente un elemento $p_0$, $I(p_0, -)$ es biyectiva y $r(p_0, a, -) : B \to A$ es biyectiva para todo $a \in A$. (2) Hay isomorfismos de `Learn` que no son aprendices de una biyección: el aprendiz sin parámetros $\mathrm{Bool} \to \mathrm{Bool}$ con $I = \mathrm{id}$ y $r(a, b) = \neg b$ es un isomorfismo y no es equivalente a ningún `deBiyeccion e`. (3) $f$ es un isomorfismo si y sólo si todo horn $\Lambda^2_0$ con primera arista $f$ se llena de forma única: para todo $C$ y todo $h : A \to C$ hay $g$ con $f \cdot g \simeq h$, y dos cualesquiera de esos $g$ son equivalentes. Es la versión precisa de la observación de GAIA de que, si $f$ es invertible, el horn externo se reduce a uno interno. | `Function.Bijective`, `Equiv.ofBijective`. `Aprendiz`, `Aprendiz.comp`, `Aprendiz.id`, `deBiyeccion`, `Aprendiz.Equivalentes` y las leyes de categoría (`LearnMonoidalSimetrica`) están en A5. Mathlib no tiene `Learn`. | [#102](https://github.com/Mainredd/lean-gaia/issues/102) | `Isomorfismos.IsomorfismosLearn` |
| ✅ | **Q13.1** La unicidad hace compatible el levantamiento | Sean $F : C \to C$ un endofuntor, $U : \mathrm{Coalg}(F) \to C$ el olvido y, en $\mathrm{Coalg}(F)$, morfismos $i : A \to B$, $p : X \to Y$ y un cuadrado conmutativo $u : A \to X$, $v : B \to Y$ con $u \cdot p = i \cdot v$ (composición en orden diagramático, como `≫`). Supongamos que $U i$ tiene levantamientos *a lo sumo únicos* contra $F(U p)$: si $m, m' : UB \to F(UX)$ cumplen $Ui \cdot m = Ui \cdot m'$ y $m \cdot F(Up) = m' \cdot F(Up)$, entonces $m = m'$. (1) Todo levantamiento subyacente $\ell : UB \to UX$ ($Ui \cdot \ell = Uu$, $\ell \cdot Up = Uv$) es un morfismo de coálgebras: $c_B \cdot F(\ell) = \ell \cdot c_X$. En particular el cuadrado tiene levantamiento en $\mathrm{Coalg}(F)$ si y sólo si su imagen por $U$ lo tiene. (2) Si además $Ui$ tiene levantamientos únicos contra $Up$ (existencia y unicidad), entonces todo cuadrado de $i$ contra $p$ en $\mathrm{Coalg}(F)$ tiene un único levantamiento de coálgebras. (3) Para $F = \mathrm{id}_C$ basta que $Ui$ tenga levantamientos únicos contra $Up$: la ortogonalidad en $C$ implica la ortogonalidad en $\mathrm{Coalg}(\mathrm{id}_C)$. | `Endofunctor.Coalgebra`, `Coalgebra.forget`, `Coalgebra.Hom` (campo `h`), `CommSq`, `CommSq.HasLift`, `CommSq.LiftStruct`, `HasLiftingProperty`. No está el resultado de transferencia de levantamientos únicos a coálgebras. T1 da la categoría de coálgebras. | [#120](https://github.com/Mainredd/lean-gaia/issues/120) | `LevantamientosUnicos.UnicidadHaceCompatibleElLevantamiento` |
| ✅ | **Q13.2** Horns internos de nervios con dinámica | Con $F = \mathrm{id}$ sobre $\mathrm{SSet}$ (un sistema dinámico es un conjunto simplicial con un endomorfismo, como en T9). (1) Sean $X$ e $Y$ conjuntos simpliciales de Segal estrictos (por ejemplo nervios de categorías), con dinámicas $t_X$, $t_Y$, y $p : (X, t_X) \to (Y, t_Y)$ un morfismo de coálgebras. Para todo horn interno $\Lambda^n_k \subseteq \Delta^n$ ($0 < k < n$) con dinámicas $a$, $b$ que hacen de la inclusión $i$ un morfismo de coálgebras, todo cuadrado conmutativo de $i$ contra $p$ en $\mathrm{Coalg}(\mathrm{id})$ tiene un único levantamiento de coálgebras $(\Delta^n, b) \to (X, t_X)$, y es el filler simplicial. (2) La condición «interno» no se puede quitar, aun con nervios: hay una categoría $D$, un endofuntor de $D$ cuyo nervio da la dinámica $t$ de $N(D)$ y dinámicas $a$, $b$ sobre $\Lambda^2_0 \subseteq \Delta^2$ tales que un morfismo de coálgebras $(\Lambda^2_0, a) \to (N(D), t)$ se extiende a $\Delta^2$ como morfismo simplicial pero no como morfismo de coálgebras (con $Y = \Delta^0$). Para $F=\mathrm{id}$ y bases de Segal estrictas, la obstrucción al relleno compatible puede aparecer en horns externos y queda excluida para los internos. | `SSet.StrictSegal`, `SSet.IsStrictSegal`, `spine_injective`, `nerve`, `Nerve.strictSegal` (el nervio es de Segal estricto), `SSet.StrictSegal.quasicategory` (existencia de fillers internos; la unicidad sale de `spine_injective`), `SSet.horn`, `SSet.stdSimplex`, `Endofunctor.Coalgebra`. Q13.1 da el paso de unicidad a compatibilidad; T9 es el contraejemplo con un horn de dimensión 0. | [#121](https://github.com/Mainredd/lean-gaia/issues/121) | `HornsInternosNervios.HornsInternosDeNerviosConDinamica` |
| ✅ | **Q13.3** Coálgebras de trayectorias: levantar sin obstrucción | Sea $C$ una categoría con productos indexados por $\mathbb N$ y $F = \mathrm{id}_C$. Para $Z$ en $C$, la coálgebra colibre de trayectorias es $R(Z) = (\prod_{n \in \mathbb N} Z, \mathrm{desplazamiento})$, con $(z_0, z_1, \dots) \mapsto (z_1, z_2, \dots)$. (1) $R$ es un funtor $C \to \mathrm{Coalg}(\mathrm{id}_C)$ adjunto a derecha del olvido $U$: un morfismo de coálgebras $(A, a) \to R(Z)$ es lo mismo que un morfismo $A \to Z$ (la trayectoria $n \mapsto a^n \cdot h$, en orden diagramático). (2) Para todo morfismo de coálgebras $i$ y todo $q : Z \to W$ en $C$, $i$ tiene la propiedad de levantamiento a izquierda contra $R(q)$ en $\mathrm{Coalg}(\mathrm{id}_C)$ si y sólo si $Ui$ la tiene contra $q$ en $C$. (3) En $\mathrm{SSet}$: si $Z$ es un complejo de Kan, para todo horn $\Lambda^n_k \subseteq \Delta^n$ con $n\ge 1$ (interno o externo) con dinámicas $a$, $b$ compatibles con la inclusión, todo morfismo de coálgebras $(\Lambda^n_k, a) \to R(Z)$ se extiende a un morfismo de coálgebras $(\Delta^n, b) \to R(Z)$. La adjunción transfiere la propiedad de levantamiento contra las flechas $R(q)$. El caso de extensión del punto (3) corresponde a $q:Z\to *$. | `CategoryTheory.Adjunction.hasLiftingProperty_iff` (levantamientos y adjunciones), `Limits.HasProductsOfShape`, `Limits.Pi.lift`, `Endofunctor.Coalgebra`, `Coalgebra.forget`, `SSet.KanComplex`, `SSet.horn`. Mathlib no tiene la coálgebra colibre de un endofuntor (sólo colibre para comónadas). T1 da la categoría de coálgebras. | [#122](https://github.com/Mainredd/lean-gaia/issues/122) | `Trayectorias.CoalgebrasDeTrayectorias` |
| ✅ | **Q16.2** El triángulo torcido: compatibles por pares, sin estado global | Sean $F$ un endofuntor de tipos, $(X, c)$ una $F$-coálgebra y $s : (X, c) \to (X, c)$ un automorfismo de coálgebras. El *triángulo torcido* tiene tres módulos $M_1 = M_2 = M_3 = (X, c)$, tres interfaces $M_{12} = M_{23} = M_{13} = (X, c)$ y, como morfismos $M_i \to M_{ij}$ y $M_j \to M_{ij}$, la identidad en los seis casos salvo $M_3 \to M_{13}$, que es $s$. Así, la compatibilidad de estados es $x_1 = x_2$ en $M_{12}$, $x_2 = x_3$ en $M_{23}$ y $x_1 = s(x_3)$ en $M_{13}$. (1) Cada par de módulos es compatible: en cada una de las tres interfaces, todo estado de un módulo es compatible con exactamente un estado del otro; más aún, cada cospan $M_i \to M_{ij} \leftarrow M_j$ tiene un pullback en $\mathrm{Coalg}(F)$ con vértice $(X, c)$ y proyecciones que son isomorfismos. (2) Los estados globales, es decir las ternas $(x_1, x_2, x_3)$ compatibles en las tres interfaces, están en biyección con los puntos fijos de $s$; y para toda coálgebra $W$ con morfismos de coálgebras $\varphi_i : W \to M_i$ compatibles con el diagrama ($\varphi_1 = \varphi_2$, $\varphi_2 = \varphi_3$, $\varphi_1 = s \circ \varphi_3$), todo valor de $\varphi_1$ es un punto fijo de $s$. En particular, si $s$ no tiene puntos fijos no hay ningún estado global y toda tal $W$ es vacía: el límite del triángulo en $\mathrm{Coalg}(F)$ es la coálgebra vacía, aunque los tres pullbacks por pares sean $(X, c)$. (3) Sin la interfaz $M_{13}$ (la cadena $M_1 \to M_{12} \leftarrow M_2 \to M_{23} \leftarrow M_3$), los estados globales son las ternas constantes $(x, x, x)$: la obstrucción es el ciclo. (4) Hay aprendices con esa simetría: para todo aprendiz $L_0 = (P_0, I_0, U_0, r_0) : A \to B$, el aprendiz $L$ con parámetros $P_0 \times \mathrm{Bool}$, $I((p,h),a) = I_0(p,a)$, $U((p,h),a,b) = (U_0(p,a,b), h)$ y $r((p,h),a,b) = r_0(p,a,b)$ (un bit oculto que no cambia el comportamiento) tiene el automorfismo $s(p,h) = (p, \neg h)$, que preserva $I$, $U$ y $r$ y no tiene puntos fijos. Con $F = F_{A,B}$ y $c = c_L$ (Q1.1), si $P_0$ no es vacío el triángulo torcido de $L$ tiene sus tres pares compatibles, con pullbacks no vacíos, y ningún estado global. | `Endofunctor.Coalgebra`, `Coalgebra.Hom`, `CategoryTheory.Iso` y `CategoryTheory.Aut`, `IsPullback` (`IsPullback.of_vert_isIso`, `IsPullback.of_horiz_isIso`: un cuadrado conmutativo con dos lados opuestos isomorfismos es pullback), `Function.fixedPoints`, `Function.IsFixedPt`. `Aprendiz` (A5), `funtorAprendiz` y `coalgebraDe` (Q1.1). El triángulo se puede dar sin empaquetar (seis morfismos y sus ecuaciones), sin construir la categoría índice. | [#150](https://github.com/Mainredd/lean-gaia/issues/150) | `TrianguloTorcido.CompatiblesPorParesSinEstadoGlobal` |
| ✅ | **Q16.3** Sobre un árbol la compatibilidad por pares alcanza; con un ciclo, no | Sea $G$ un grafo simple con vértices $V$. Un *diagrama sobre $G$* da un tipo $P_v$ (módulo) por vértice, un tipo $Q_e$ (interfaz) por arista y, por cada arista $e = \{v, w\}$, funciones $r_{v,e} : P_v \to Q_e$ y $r_{w,e} : P_w \to Q_e$ (es un diagrama sobre $\mathcal K_{\le 1}$ como en Q16.1). Un *estado global* es una familia $(p_v)_{v \in V}$ con $r_{v,e}(p_v) = r_{w,e}(p_w)$ para toda arista $e = \{v, w\}$. El diagrama es *compatible por pares* si, para toda arista $e = \{v, w\}$ y todo $x \in P_v$, hay $y \in P_w$ con $r_{v,e}(x) = r_{w,e}(y)$ (en los dos sentidos de la arista): todo estado de un módulo es compatible con alguno de cada vecino. (1) Si $G$ es un árbol (conexo y sin ciclos, finito o no), en todo diagrama compatible por pares sobre $G$ todo estado local se extiende a uno global: para todo $v_0 \in V$ y todo $x \in P_{v_0}$ hay un estado global con $p_{v_0} = x$. (2) Si $G$ tiene un ciclo, hay un diagrama sobre $G$ con $P_v = Q_e = \mathrm{Bool}$ y todas las $r_{v,e}$ biyectivas (compatible por pares, con módulos no vacíos) que no tiene ningún estado global. (3) En consecuencia, para $G$ conexo: $G$ es un árbol si y sólo si en todo diagrama compatible por pares sobre $G$ todo estado local se extiende a un estado global. Interpretación: en una arquitectura cuyo grafo de módulos e interfaces no tiene ciclos (una cadena de capas, un árbol de módulos) alcanza con chequear las interfaces de a pares; un ciclo de ese grafo es exactamente lo que puede obstruir, y por Q16.1 las interfaces de dimensión mayor no cambian los estados globales. | `SimpleGraph`, `SimpleGraph.IsTree`, `SimpleGraph.IsAcyclic`, `SimpleGraph.Connected`, `SimpleGraph.isAcyclic_iff_forall_adj_isBridge` (acíclico = toda arista es puente), `SimpleGraph.IsTree.existsUnique_path`, `SimpleGraph.IsAcyclic.path_unique`, `SimpleGraph.Walk`, `SimpleGraph.Reachable`. No hay diagramas sobre un grafo ni este resultado. (1) usa elección; (2) tuerce una arista que no es puente. | [#151](https://github.com/Mainredd/lean-gaia/issues/151) | `ArbolCompatibilidadPares.ParesAlcanzanSiYSoloSiArbol` |

### 6. Transformers y aprendizaje composicional — 5/5 `██████████`

A1–A4 estudian el bloque Transformer del libro. A5 estudia aprendices parametrizados y retropropagación a partir de Fong–Spivak–Tuyéras. Son objetivos propuestos en este repositorio.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| ✅ | **A1** Softmax y permutaciones | $\mathrm{softmax}(P A P^\top) = P\,\mathrm{softmax}(A)\,P^\top$ (softmax por filas, $P$ de permutación). | No hay softmax. | [#34](https://github.com/Mainredd/lean-gaia/issues/34) | `Transformer.SoftmaxPermutacion` |
| ✅ | **A2** Autoatención equivariante | $\mathrm{Att}(P X) = P\,\mathrm{Att}(X)$. | No hay atención. | [#35](https://github.com/Mainredd/lean-gaia/issues/35) | `Transformer.AtencionEquivariante` |
| ✅ | **A3** Bloque equivariante | El bloque determinista de la Def. 26, sin términos posicionales ni máscara dependiente de posición, es equivariante al permutar tokens. Consta de atención multicabeza, conexiones residuales y una red por filas. La fórmula omite LayerNorm y se extiende a dimensiones finitas vacías. | — | [#36](https://github.com/Mainredd/lean-gaia/issues/36) | `Transformer.BloqueEquivariante` |
| ✅ | **A4** $\mathcal C_T$ es una categoría | $\mathcal C_T$ (libro, Def. 27) es una categoría y los bloques son morfismos. | — | [#39](https://github.com/Mainredd/lean-gaia/issues/39) | `Transformer.CategoriaCT` |
| ✅ | **A5** Learn y retropropagación | En aprendices módulo biyecciones de parámetros compatibles con $I,U,r$ se cumplen las leyes monoidales simétricas de `Learn`. Para $\varepsilon>0$ y error diferenciable con $y\mapsto\partial_1 e(x,y)$ biyectiva para cada $x$, la retropropagación satisface las leyes de funtor monoidal simétrico fuerte en representantes euclídeos diferenciables de `Para` módulo isometrías afines. El contraejemplo formalizado en `LeanGaia.ReglaDelta.ReparametrizacionPorEscalaFalla` muestra por qué la construcción falla para el cociente publicado por biyecciones diferenciables. La fidelidad falla en general y la inyectividad en objetos queda fuera del enunciado. | No hay `Learn` ni `Para`. | [#37](https://github.com/Mainredd/lean-gaia/issues/37) | `Retropropagacion.RetropropagacionFuntorial` |

### Preguntas abiertas

30 preguntas en [`PREGUNTAS.md`](PREGUNTAS.md) · ❓ 22 abierta · 🔄 0 en curso · ✅ 8 resuelta · ✖️ 0 descartada. Las próximas que toma el agente investigador:

- ❓ **P24** En el 2-símplice con pérdidas cuadráticas: ¿cuándo existen funciones de pérdida locales compatibles con las restricciones?
- ❓ **P25** ¿Puede reconstruirse una función de pérdida global a partir de pérdidas locales compatibles?
- ❓ **P26** Recíproco de T4: ¿bajo qué hipótesis de compatibilidad y reconstrucción los equilibrios locales provienen de un equilibrio global?
- ❓ **P27** A partir de puntos fijos locales compatibles (T7), ¿existe un estado global? ¿Con qué límite o hipótesis de ensamblaje?
- ❓ **P2** ¿La traducción de learners a coalgebras preserva composición, productos o estructura monoidal?

<!-- hoja-de-ruta:fin -->

</details>

## Uso

Instalar [elan](https://lean-lang.org/install/) y, en la carpeta del proyecto:

```
lake exe cache get
lake build
```

La versión de Lean está en `lean-toolchain` (`v4.29.0-rc6`) y la de Mathlib en
`lake-manifest.json` (commit `cd20542ace92`).
