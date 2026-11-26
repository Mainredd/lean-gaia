# lean-gaia

Formalización en Lean 4 de resultados vinculados a *GAIA* (Mahadevan 2024), al
libro *Categories for AGI* (Mahadevan 2026) y al Transformer, trabajando con
agentes. Las reglas, para personas y agentes, están en [AGENTS.md](AGENTS.md).

Ciclo: se aprueba un enunciado → un agente escribe la prueba → se integra sola
si compila sin trampas. Diseño en
[`docs/superpowers/specs/`](docs/superpowers/specs/2026-11-25-ciclo-automatico-design.md).

## Qué hay en el repositorio

| Carpeta | Contenido |
|---|---|
| `LeanGaia/Enunciados/` | Definiciones y enunciados, cada uno una `Prop` con su fuente |
| `LeanGaia/Pruebas/` | Las pruebas |
| [`fuentes/`](fuentes/README.md) | El paper, el libro, el reporte de trabajo y la bibliografía consultada |
| [`notas/libro/`](notas/README.md) | Una nota por capítulo del libro (extracción asistida, sin revisar) |
| [`notas/consultas/`](notas/README.md) | Libro frente a paper; auditoría de `catagi` y de Mathlib |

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

<!-- hoja-de-ruta:inicio (generado por scripts/hoja_de_ruta.py; no editar a mano) -->

## Hoja de ruta

Los objetivos T1–T10 son los del informe «GAIA: estado del arte, problemas abiertos y programa de formalización» (`fuentes/`), agrupados por su orden de prioridades (§10). Los A1–A5 son propuestas de este repositorio a partir del libro. El estado se calcula solo a partir del código Lean; los datos están en [`hoja-de-ruta.toml`](hoja-de-ruta.toml).

**Progreso: 2 de 15 objetivos probados** `███░░░░░░░░░░░░░░░░░`

✅ Probado · 📝 Enunciado aprobado, falta la prueba · 💬 Enunciado en discusión · ⬜ Pendiente

```mermaid
flowchart LR
  subgraph E1["1. Auditoría bibliográfica y de Lean ✅"]
    E1x["GAIA 2024, libro 2026, Mathlib y catagi. Hecha: ver notas/consultas/."]
  end
  subgraph E2["2. Definiciones y compatibilidad"]
    T1["T1 · Categoría de sistemas dinámicos"]:::discusion
    T2["T2 · Compatibilidad simplicial–coalgebraica"]:::discusion
  end
  subgraph E3["3. Modelo concreto de aprendizaje"]
    T3["T3 · Compatibilidad de iteraciones"]:::probado
    T4["T4 · Preservación de puntos fijos"]:::probado
    T6["T6 · Actualizaciones cuadráticas"]:::discusion
  end
  subgraph E4["4. Existencia, convergencia y estabilidad"]
    T5["T5 · Dinámicas sobre límites"]:::discusion
    T7["T7 · Convergencia compatible"]:::discusion
    T8["T8 · Estabilidad ante incompatibilidad aproximada"]:::discusion
  end
  subgraph E5["5. Obstrucciones y homotopía"]
    T9["T9 · Obstrucciones al levantamiento"]:::discusion
    T10["T10 · Invariancia homotópica"]:::discusion
  end
  subgraph E6["6. Aplicación a Transformers"]
    A1["A1 · Softmax y permutaciones"]:::discusion
    A2["A2 · Autoatención equivariante"]:::discusion
    A3["A3 · Bloque equivariante"]:::discusion
    A4["A4 · C_T es una categoría"]:::discusion
    A5["A5 · Learn y retropropagación"]:::discusion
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
  classDef probado fill:#1a7f37,stroke:#1a7f37,color:#ffffff
  classDef aprobado fill:#0969da,stroke:#0969da,color:#ffffff
  classDef discusion fill:#bf8700,stroke:#bf8700,color:#ffffff
  classDef pendiente fill:#f6f8fa,stroke:#8c959f,color:#24292f
  click T1 "https://github.com/Mainredd/lean-gaia/issues/13"
  click T2 "https://github.com/Mainredd/lean-gaia/issues/18"
  click T6 "https://github.com/Mainredd/lean-gaia/issues/14"
  click T5 "https://github.com/Mainredd/lean-gaia/issues/17"
  click T7 "https://github.com/Mainredd/lean-gaia/issues/15"
  click T8 "https://github.com/Mainredd/lean-gaia/issues/16"
  click T9 "https://github.com/Mainredd/lean-gaia/issues/23"
  click T10 "https://github.com/Mainredd/lean-gaia/issues/25"
  click A1 "https://github.com/Mainredd/lean-gaia/issues/19"
  click A2 "https://github.com/Mainredd/lean-gaia/issues/20"
  click A3 "https://github.com/Mainredd/lean-gaia/issues/21"
  click A4 "https://github.com/Mainredd/lean-gaia/issues/24"
  click A5 "https://github.com/Mainredd/lean-gaia/issues/22"
```

### 1. Auditoría bibliográfica y de Lean ✅

GAIA 2024, libro 2026, Mathlib y catagi. Hecha: ver notas/consultas/.

### 2. Definiciones y compatibilidad — 0/2 `░░░░░░░░░░`

Objetos simpliciales coalgebraicos y correspondencia con transformaciones naturales.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| 💬 | **T1** Categoría de sistemas dinámicos | Dado un endofuntor $F : \mathcal C \to \mathcal C$, las coálgebras de $F$ con los morfismos compatibles con la dinámica forman una categoría (identidades y composición). | Ya está: `CategoryTheory.Endofunctor.Coalgebra`. | [#13](https://github.com/Mainredd/lean-gaia/issues/13) | — |
| 💬 | **T2** Compatibilidad simplicial–coalgebraica | Los objetos simpliciales en $\mathrm{Coalg}(F)$ corresponden a objetos simpliciales $S$ de $\mathcal C$ con una transformación natural $c : S \Rightarrow F \circ S$; la naturalidad respecto de caras y degeneraciones equivale a la compatibilidad con todos los morfismos de $\Delta$. | `SimplicialObject` existe; la correspondencia no. | [#18](https://github.com/Mainredd/lean-gaia/issues/18) | — |

### 3. Modelo concreto de aprendizaje — 2/3 `███████░░░`

2-símplice de sistemas dinámicos con pérdidas cuadráticas.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| ✅ | **T3** Compatibilidad de iteraciones | Si $r\,T_X = T_Y\,r$, entonces $r\,T_X^n = T_Y^n\,r$ para todo $n \in \mathbb N$. | Ya está: `Function.Semiconj.iterate_right`. | — | `Control.SemiconjIterado` |
| ✅ | **T4** Preservación de puntos fijos | Si $r\,T_X = T_Y\,r$ y $T_X(x) = x$, entonces $T_Y(r(x)) = r(x)$. | Ya está: `Function.IsFixedPt.map`. | — | `Control.SemiconjPuntoFijo` |
| 💬 | **T6** Actualizaciones cuadráticas | Con $L_\sigma(p) = \tfrac12 p^\top Q_\sigma p - b_\sigma^\top p$ y $T_\sigma(p) = (I - \eta_\sigma Q_\sigma)p + \eta_\sigma b_\sigma$: $r\,T_\sigma = T_\tau\,r$ si y sólo si $\eta_\sigma\, r\, Q_\sigma = \eta_\tau\, Q_\tau\, r$ y $\eta_\sigma\, r\, b_\sigma = \eta_\tau\, b_\tau$. | Sin relevar. | [#14](https://github.com/Mainredd/lean-gaia/issues/14) | — |

### 4. Existencia, convergencia y estabilidad — 0/3 `░░░░░░░░░░`

Límites, puntos fijos y compatibilidad aproximada.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| 💬 | **T5** Dinámicas sobre límites | Sea $D : J \to \mathrm{Coalg}(F)$. Si el diagrama subyacente tiene límite en $\mathcal C$ y $F$ lo preserva, el límite admite una estructura de coálgebra compatible con las proyecciones. | No está (hay límites para coálgebras de comónadas, otro objeto). | [#17](https://github.com/Mainredd/lean-gaia/issues/17) | — |
| 💬 | **T7** Convergencia compatible | Si cada $P_\sigma$ es métrico completo no vacío, cada $T_\sigma$ es una contracción y $r_{\sigma,\tau} T_\sigma = T_\tau r_{\sigma,\tau}$, los puntos fijos de Banach cumplen $r_{\sigma,\tau}(p^*_\sigma) = p^*_\tau$. | Casi: `ContractingWith.fixedPoint`, `fixedPoint_unique`. | [#15](https://github.com/Mainredd/lean-gaia/issues/15) | — |
| 💬 | **T8** Estabilidad ante incompatibilidad aproximada | Si $d_Y(r T_X x, T_Y r x) \le \varepsilon$ y $T_Y$ es contracción de constante $q<1$, entonces $d_Y(r T_X^n x, T_Y^n r x) \le \varepsilon\,\frac{1-q^n}{1-q}$; con puntos fijos, $d_Y(r(x^*), y^*) \le \frac{\varepsilon}{1-q}$. | Cercano: `ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`. | [#16](https://github.com/Mainredd/lean-gaia/issues/16) | — |

### 5. Obstrucciones y homotopía — 0/2 `░░░░░░░░░░`

Qué restricciones introduce la estructura superior.

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| 💬 | **T9** Obstrucciones al levantamiento | Contraejemplo explícito: un problema de levantamiento con solución en la categoría subyacente pero sin solución en la categoría de coálgebras. | Sin relevar. | [#23](https://github.com/Mainredd/lean-gaia/issues/23) | — |
| 💬 | **T10** Invariancia homotópica | Definir una equivalencia entre arquitecturas coalgebraicas simpliciales y estudiar qué propiedades dinámicas son invariantes. El informe lo deja para una segunda etapa: faltan decisiones matemáticas. | Sin relevar. | [#25](https://github.com/Mainredd/lean-gaia/issues/25) | — |

### 6. Aplicación a Transformers — 0/5 `░░░░░░░░░░`

Atención y arquitecturas concretas. Objetivos propuestos en este repositorio a partir del libro (no figuran en el informe).

| | Objetivo | Enunciado | Mathlib | Issue | Lean |
|---|---|---|---|---|---|
| 💬 | **A1** Softmax y permutaciones | $\mathrm{softmax}(P A P^\top) = P\,\mathrm{softmax}(A)\,P^\top$ (softmax por filas, $P$ de permutación). | No hay softmax. | [#19](https://github.com/Mainredd/lean-gaia/issues/19) | — |
| 💬 | **A2** Autoatención equivariante | $\mathrm{Att}(P X) = P\,\mathrm{Att}(X)$. | No hay atención. | [#20](https://github.com/Mainredd/lean-gaia/issues/20) | — |
| 💬 | **A3** Bloque equivariante | El bloque Transformer sin codificación posicional es equivariante por permutaciones. | — | [#21](https://github.com/Mainredd/lean-gaia/issues/21) | — |
| 💬 | **A4** $\mathcal C_T$ es una categoría | $\mathcal C_T$ (libro, Def. 27) es una categoría y los bloques son morfismos. | — | [#24](https://github.com/Mainredd/lean-gaia/issues/24) | — |
| 💬 | **A5** Learn y retropropagación | `Learn` con su relación de equivalencia completa y el funtor de retropropagación de Fong–Spivak–Tuyéras, con derivadas. | No hay `Learn` ni `Para`. | [#22](https://github.com/Mainredd/lean-gaia/issues/22) | — |

<!-- hoja-de-ruta:fin -->

## Uso

Instalar [elan](https://lean-lang.org/install/) y, en la carpeta del proyecto:

```
lake exe cache get
lake build
```

La versión de Lean está en `lean-toolchain` (`v4.29.0-rc6`) y la de Mathlib en
`lake-manifest.json` (commit `cd20542ace92`).
