# Auditoría bibliográfica independiente de GAIA

Fecha: 2026-11-26. Responde a la Fase 1 y §8 del informe interno
(*Reporte sobre GAIA (documento de trabajo).pdf*) y complementa
[`01-libro-y-paper.md`](01-libro-y-paper.md) y
[`02-auditoria-catagi-y-mathlib.md`](02-auditoria-catagi-y-mathlib.md).

**Alcance.** Contrasta las 8 líneas de investigación del informe (`L1–L8`) y la
etapa de Transformers (`E6`) contra la literatura matemática y de aprendizaje
automático **independiente de GAIA** (teoría de categorías aplicada, coálgebras,
homotopía categórica, haces celulares, sistemas dinámicos y aprendizaje
profundo geométrico). **Nota metodológica:** es un relevamiento bibliográfico
preliminar basado en búsquedas y referencias primarias, sin lectura completa ni
cotejo teorema a teorema de los PDFs externos.

---

## 1. Mapa resumen por línea del informe

| Línea / Objetivos | Preguntas | Estado en la literatura independiente | Balance para `lean-gaia` |
|---|---|---|---|
| **L1.** `Para`, `Learn` y coálgebras (`A5`, `T1`, `Q1.1–Q1.3`) | `P1–P5`, `P29` | **Resuelto y superado:** Rutten (2000), Fong–Johnson (2019), Spivak (2021, `Poly`), Cruttwell et al. (2021, 2-categorías). | El valor de `A5` y `P1` es la formalización en Lean 4 (incluyendo el contraejemplo al cociente por difeomorfismos), no novedad teórica. |
| **L2.** Simplicial y coalgebraico (`T2`, `Q6.1–Q6.3`) | `P6–P9` | **Estándar:** colímites de coálgebras (Rutten 2000, Teor. 4.5) y extensión de Kan izquierda sobre opfibraciones discretas (Mac Lane X.3). | Infraestructura categórica útil y limpia en Lean; `P8–P9` enlazan con haces celulares y difusión en haces. |
| **L3.** Horn filling y aprendizaje (`Q10.1–Q10.4`) | `P10–P12`, `P30` | **Sin teorema fuera de Mahadevan (2024).** El propio Mahadevan retiró la identificación backprop = horn filler en *Categories for AGI* (2026, pp. 87–89). | Pura analogía conceptual. `Q10.1–Q10.4` cierran el caso en `Learn` mostrando que el horn interno de dos capas se calcula por composición. En Q10.3 un aprendiz de retropropagación con dimensión de parámetros positiva obstruye el horn externo con $h=\mathrm{id}_A$. |
| **L4.** Levantamientos compatibles con coálgebras (`T9`, `Q13.1–Q13.3`) | `P13–P14` | **Teoría profunda existente:** Hess–Shipley (2014) y Garner–Kędziorek–Riehl (2020) para comónadas y WFS accesibles; para $F = \mathrm{id}_C$, $\mathrm{Coalg}(\mathrm{id}_C) \simeq \mathrm{Fun}(B\mathbb N, C)$ es teoría estándar de diagramas simpliciales. | Lo único acotado sin cobertura directa serían obstrucciones para endofuntores no comonádicos, pero sin puente probado con aprendizaje automático. |
| **L5.** Compatibilidad local y ensamblaje global (`T5`, `T8`, `Q15`, `Q16`) | `P15–P18` | **Estándar en haces celulares y sistemas contractivos:** Curry (2014), Hansen–Ghrist (2019, 2021), Hansen–Gebhart (2020), Bodnar et al. (2022), Girard–Pappas (2007). | Los haces celulares vectoriales dan un antecedente para las secciones globales. Q16.1–Q16.3 tratan diagramas, estados y funciones bajo sus propias hipótesis. T8 da una cota para dinámicas contractivas. |
| **L6.** Homotopía y equivalencia de modelos (`T10`) | `P19–P21` | `P19` es inmediata por contraejemplo (misma $I$ en un instante no implica misma trayectoria tras $U$). Para `P20–P21` (trayectoria como homotopía simplicial) no existe teoría independiente en ML. | `T10` depende de una definición que GAIA nunca dio; no hay literatura de ML que la respalde. |
| **L7.** Extensiones de Kan y generalización | `P22–P23` | **Clásico:** en espacios métricos de Lawvere (1973), las extensiones de Kan izquierda y derecha a lo largo de una inclusión isométrica son las **extensiones de McShane–Whitney** (Willerton, Perrone, Shiebler). | `P22` ya está resuelta clásicamente; `P23` reduce a regresión/interpolación Lipschitz. |
| **L8.** 2-símplice con pérdidas cuadráticas (`T3`, `T4`, `T6`, `T7`) | `P24–P28` | **Antecedente para restricciones lineales:** Hansen y Ghrist (2019), *Distributed Optimization with Sheaf Homological Constraints* (Allerton 2019). | P24–P28 quedan pendientes de cotejo específico de hipótesis y conclusiones. |
| **E6.** Transformers (`A1–A4`) | — | **Conocido:** equivarianza por permutaciones en Lee et al. (2019, *Set Transformer*); atención simplicial en Giusti et al. (2022, *Simplicial Attention Neural Networks*). | Aporte exclusivamente como formalización verificada en Lean 4 (ausente en Mathlib y `catagi`). |

---

## 2. Detalle por área y referencias exactas

### 2.1. `Para`, `Learn`, retropropagación y coálgebras (`P5`, `P29`, `L1`)

- **Fong, Spivak y Tuyéras (2019)**, *Backprop as Functor: A compositional perspective on supervised learning* (`arXiv:1711.10455`, LICS 2019), Teor. III.2: enuncia un funtor monoidal fuerte $L_{\varepsilon, e} : \mathbf{Para} \to \mathbf{Learn}$ para una tasa $\varepsilon$ y una función de error diferenciable cuya parcial en el primer argumento satisface que $y\mapsto\partial_1 e(x,y)$ es biyectiva para cada $x$. Las leyes de `A5` se verifican para isometrías afines. El contraejemplo por escala al cociente por biyecciones diferenciables está formalizado y probado en [`LeanGaia.ReglaDelta.ReparametrizacionPorEscalaFalla`](../../LeanGaia/Enunciados/Dynamics/ReglaDelta.lean).
- **Cruttwell, Gavranović, Ghani, Wilson y Zanasi (2021)**, *Categorical Foundations of Gradient-Based Learning* (`arXiv:2103.01931`, ESOP 2022): resuelve el problema pasando del cociente 1-categórico a la **2-categoría** $\mathbf{Para}(\mathbf{Lens}(\mathcal C))$ sobre una *Reverse Derivative Category* (RDC). Las reparametrizaciones son 2-celdas y los optimizadores (SGD, momentum, Adam) se separan de la diferenciación. **Responde `P5`:** las hipótesis modernas para retropropagación funtorial ya no viven en la versión 1-categórica de 2019 sino en RDC + lentes paramétricos 2-categóricos.
- **Fong y Johnson (2019)**, *Lenses and Learners* (`arXiv:1903.03671`): construye embebimientos monoidales simétricos fieles de lentes asimétricos en `Learn` y de `Learn` en lentes simétricos (`SLens`). Su equivalencia de aprendices está generada por suryecciones compatibles (Defs. 4.4–4.5). A5 y Q1.1 usan biyecciones compatibles.
- **Spivak (2021)**, *Learners' Languages* (`arXiv:2103.01189`): identifica $\mathbf{Learn} \cong \mathbf{Para}(\mathbf{SLens})$ y, vía el embebimiento de lentes simples en funtores polinomiales ($\mathbf{Poly}$, $A \mapsto A y^A$), representa cada aprendiz como una **coálgebra sobre un funtor polinomial** (máquina de Moore/Mealy generalizada). Junto con **Rutten (2000)** (*Universal Coalgebra*, TCS 249) y **David Jaz Myers** (*Categorical Systems Theory*, borrador), esto enmarca la comparación de `P29`. Para $A,B$ fijos, la Prop. 2.18 identifica las 2-celdas de Spivak con funciones de parámetros compatibles con implementación, actualización y solicitud. El endofuntor $F_{A,B}(X) = (A \to B) \times (A \times B \to X \times A)$ de `Q1.1–Q1.3` es un caso particular de coálgebra polinomial / máquina de Mealy generalizada.

### 2.2. Horns internos y externos como aprendizaje (`P12`, `L3`)

- No se encontró ningún teorema en la literatura independiente que relacione el relleno de horns internos ($\Lambda^n_k$, $0 < k < n$) con aprendizaje tradicional y el de horns externos ($k = 0, n$) con mecanismos más generales de aprendizaje.
- El propio **Mahadevan (2026)** (*Categories for AGI*, pp. 87–89) retira la identificación del paper de 2024: *"This analogy does not identify gradient descent with a horn filler, and universal approximation of functions does not establish a simplicial lifting property"*.
- En la descripción por representantes de `Q10.1–Q10.4`, el relleno de $\Lambda^2_1$ es la composición de aprendices. Para $\Lambda^2_0$, el horn con $h=\mathrm{id}_A$ pide una inversa a izquierda de $f$ y queda obstruido si $f$ es un aprendiz de retropropagación con dimensión de parámetros positiva. Así falla la propiedad de rellenar todos los horns con primera arista $f$. Otros sí tienen relleno, por ejemplo $h=f$. **Responde `P12`:** es una interpretación conceptual sin teorema detrás.

### 2.3. Levantamientos en categorías de coálgebras (`P14`, `L4`)

- **Hess y Shipley (2014)**, *The homotopy theory of coalgebras over a comonad* (Proc. London Math. Soc., `arXiv:1205.3979`): transferencia de estructuras de modelos a categorías de coálgebras de una comónada.
- **Hess, Kędziorek, Riehl y Shipley (2017)**, *A necessary and sufficient condition for induced model structures* (`arXiv:1509.08154`), y su corrección por **Garner, Kędziorek y Riehl (2020)**, *Lifting accessible model structures* (Journal of Topology, `arXiv:1802.09889`): condiciones necesarias y suficientes para levantar sistemas de factorización débil (WFS) y estructuras de modelos accesibles a lo largo de adjunciones en categorías localmente presentables.
- **Grandis y Tholen (2006)**, **Garner (2009)** y **Riehl (2011)** (*Algebraic Model Structures*): formulación algebraica de WFS (AWFS) mediante mónadas y comónadas en la categoría de flechas.
- **Observación estructural sobre `T9` y `Q13.1–Q13.3`:** para $F = \mathrm{id}_C$, la categoría $\mathrm{Coalg}(\mathrm{id}_C)$ es isomorfa a $\mathrm{Fun}(B\mathbb N, C)$ (objetos de $C$ con una acción del monoide $(\mathbb N, +)$). Los levantamientos en $\mathrm{Coalg}(\mathrm{id}_{\mathrm{SSet}})$ son por tanto levantamientos en diagramas simpliciales sobre $B\mathbb N$, donde las estructuras de modelos proyectiva e inyectiva y la adjunción olvido $\dashv$ coinducción (`Q13.3`) son clásicas (Bousfield–Kan, Hirschhorn, Lurie). **Responde `P14`.**

### 2.4. Haces celulares, estabilidad aproximada y el 2-símplice cuadrático (`P16–P18`, `P24–P28`, `L5`, `L8`)

- **Curry (2014)**, *Sheaves, Cosheaves and Applications* (`arXiv:1303.3255`), y **Hansen y Ghrist (2019)**, *Toward a Spectral Theory of Cellular Sheaves* (`arXiv:1808.01513`, J. Appl. Comput. Topol.): para un haz celular vectorial $D$ sobre un complejo celular regular, las secciones globales forman el espacio $H^0=\lim D$. Q16.1 estudia un límite categórico, Q16.2 identifica los estados globales de un triángulo con los puntos fijos de su automorfismo, y Q16.3 caracteriza la extensión de estados locales sobre un grafo simple conexo. La interpretación cohomológica requiere especificar un haz de espacios vectoriales.
- **Hansen y Ghrist (2019)**, *Distributed Optimization with Sheaf Homological Constraints* (57th Annual Allerton Conference, 2019), y **Hansen y Ghrist (2021)**, *Opinion Dynamics on Discourse Sheaves* (`arXiv:2005.12798`, SIAM J. Appl. Math.): resuelven la minimización distribuida de $\sum_v f_v(x_v)$ sujeta a restricciones de un haz celular mediante el Laplaciano del haz $L_{\mathcal F} = \delta^\top \delta$ y dinámicas primal-duales / difusión. El trabajo de Allerton estudia restricciones lineales en haces sobre grafos. La comparación con las actualizaciones cuadráticas por símplice del §6 requiere cotejar hipótesis, ecuaciones y conclusiones para cada una de P24–P28.
- **Hansen y Gebhart (2020)**, *Sheaf Neural Networks* (`arXiv:2012.06333`), y **Bodnar, Di Giovanni, Chamberlain, Liò y Bronstein (2022)**, *Neural Sheaf Diffusion* (NeurIPS 2022, `arXiv:2202.04579`): usan la energía de Dirichlet del haz $\mathcal E_{\mathcal F}(x) = x^\top L_{\mathcal F} x = \|\delta^0 x\|^2$ como regularización y difusión en redes neuronales (el objetivo de `P18`).
- **Girard y Pappas (2007)**, *Approximation metrics for discrete and continuous systems* (IEEE TAC): la cota geométrica $\varepsilon \frac{1 - q^n}{1 - q}$ y $\frac{\varepsilon}{1 - q}$ de `T8` es la estimación estándar de bisimulación aproximada / estabilidad incremental bajo dinámicas contractivas.

### 2.5. Extensiones de Kan métricas (`P22–P23`, `L7`)

- **Lawvere (1973)**, *Metric spaces, generalized logic, and closed categories*: los espacios métricos generalizados son categorías enriquecidas en $([0, \infty], \ge, +, 0)$, y los funtores enriquecidos son funciones 1-Lipschitz (no expansivas).
- En ese contexto, las extensiones de Kan izquierda y derecha a lo largo de una inclusión isométrica $A \hookrightarrow X$ son **exactamente las extensiones de McShane–Whitney** ($F_{\max}(x) = \inf_{a \in A}(f(a) + L\,d(x,a))$ y $F_{\min}(x) = \sup_{a \in A}(f(a) - L\,d(a,x))$), que preservan la constante de Lipschitz por construcción (ver también **Willerton 2013**, **Perrone**, **Shiebler**).

### 2.6. Transformers equivariantes y atención simplicial (`E6`)

- **Lee et al. (2019)**, *Set Transformer: A Framework for Attention-based Permutation-Invariant Neural Networks* (ICML 2019, `arXiv:1810.00825`): equivarianza por permutaciones de bloques de autoatención sin codificación posicional (`A1–A3`).
- **Giusti, Battiloro, Di Lorenzo, Sardellitti y Barbarossa (2022)**, *Simplicial Attention Neural Networks* (`arXiv:2203.07485`): atención de orden superior sobre complejos simpliciales respetando simetrías y vecindades superiores/inferiores.

### 2.7. Formalizaciones previas en Lean 4

- Fuera de Mathlib y `catagi` (auditados en [`02-auditoria-catagi-y-mathlib.md`](02-auditoria-catagi-y-mathlib.md)), existe **`sinhp/Poly`** para funtores polinomiales y LCCCs en Lean 4, pero **no** existen bibliotecas en Lean 4 que formalicen `Backprop as Functor` con derivadas reales (`A5`), bloques Transformer equivariantes (`A1–A4`) ni el puente simplicial–coalgebraico y de haces celulares sobre coálgebras (`T2`, `T5`, `T9`, `Q6`, `Q10`, `Q13`, `Q15`, `Q16`).

---

## 3. Avances recientes del autor (2025–2026) y de la literatura independiente

### 3.1. Hacia dónde se movió Sridhar Mahadevan (2025–2026)

- En *Categories for AGI* (2026, pp. 87–89; ver [`01-libro-y-paper.md`](01-libro-y-paper.md)), el propio autor retira la identificación «backprop = horn filler» y la reemplaza por **Diagrammatic Backpropagation** (una función de pérdida que penaliza residuos de conmutatividad entre caminos) y variantes heurísticas (*Geometric Transformer* / `GT-Lite`, *Kan Extension Transformer*, *TopoCoend*).
- Sus preprints de 2025–2026 desplazan el foco fuera del esquema de GAIA 2024 hacia **topos, causalidad y homotopía sobre categorías de Markov para LLMs**:
  - *Topos Causal Models* (`arXiv:2508.08295`, ago. 2025),
  - *A Rose by Any Other Name Would Smell as Sweet: Categorical Homotopy Theory for Large Language Models* (`arXiv:2508.10018`, ago. 2025),
  - *Large Causal Models from Large Language Models* / **DEMOCRITUS** (`arXiv:2512.07796`, dic. 2025),
  - *PROMETHEUS: Automating Deep Causal Research Integrating Text, Data and Models* (`arXiv:2605.12835`, may. 2026 — *Topos World Models* con mapas de restricción, *gluing diagnostics* y haces categóricos).

### 3.2. Avances independientes por otro lado

- **Gavranović, Lessard, Dudzik, von Glehn, Araújo y Veličković (ICML 2024)**, *Position: Categorical Deep Learning is an Algebraic Theory of All Architectures* (`arXiv:2402.15332`): continuando Cruttwell et al. (2021), formula las arquitecturas de aprendizaje profundo mediante la **2-categoría** $\mathbf{Para}(\mathcal C)$ y **mónadas** (con álgebras y coálgebras laxas), capturando equivarianza, *weight tying* y redes recurrentes sin los problemas del cociente 1-categórico.
- **Haces celulares y difusión en haces** (Hansen & Ghrist 2019, 2021; Hansen & Gebhart 2020; Bodnar et al. 2022): reemplazan la conmutatividad estricta por energía de Dirichlet del haz $\|\delta^0 x\|^2$ y restricciones aprendidas.

---

## 4. Balance y conclusiones

1. **Sobre la pregunta central del informe** (*«qué nuevos resultados sobre el aprendizaje permite demostrar la formulación de GAIA»*): la evidencia bibliográfica y formal apunta a que **el marco de GAIA (2024) no produce teoremas nuevos de aprendizaje automático**. Cuando sus afirmaciones se vuelven rigurosas, o bien coinciden con resultados ya establecidos en literatura independiente (haces celulares, coálgebras polinomiales, lentes paramétricos 2-categóricos, extensiones de McShane–Whitney, bisimulación aproximada), o bien requieren hipótesis adicionales. El contraejemplo de escala delimita el cociente de A5, T9 exhibe un levantamiento subyacente incompatible y Q10.3 identifica la obstrucción del horn con la identidad.
2. **Valor real de lo ya formalizado en `lean-gaia`:** el repositorio constituye una **auditoría formal verificada en Lean 4** (sin `sorry` ni axiomas extra) de GAIA y de *Backprop as Functor*, con piezas ausentes en Mathlib y en `catagi`. Ese resultado ya está esencialmente completo con `T1–T9`, `A1–A5` y `P1, P6, P10, P13, P15, P16`.
3. **Si se busca investigación matemática original con conexión real a ML**, conviene salir del marco de GAIA y partir directamente de la literatura activa:
   - **Haces celulares + dinámica / optimización** (Hansen–Ghrist 2019/2021, Bodnar et al. 2022): por ejemplo, haces no lineales, restricciones variables/aprendidas durante el entrenamiento o cotas cuantitativas de incompatibilidad aproximada en dimensión $\ge 2$.
   - **Aprendizaje categórico 2-categórico** (Cruttwell et al. 2021, Spivak `Poly`): formalización y análisis de optimizadores y reparametrizaciones como 2-celdas.
