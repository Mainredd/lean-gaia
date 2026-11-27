# Programa de investigación propuesto — Fase V

Hoja de ruta para los ciclos posteriores a `prog-01`, construida a partir de `MATRIZ_PROPUESTAS.csv`, el dictamen independiente (`L5_referee/DICTAMEN.md`, `L5-C20`, `L5-C21`) y el cierre de Fase IV (`verificacion/F4-L5.md` y `verificacion/F4-L5-r1.md`, que prevalece sobre E2 y E14 manteniendo `Veredicto: observaciones`).

**Criterio de priorización:** las líneas se ordenan por **poder explicativo y consecuencias contrastables** en la escala común E0–E4 (`PROTOCOLO_FASES_III_V.md`) y se separan explícitamente de la agenda de **matemática pura y formalización** (escala M0–M3). GAIA (`Gaia24`, `AGI26`) y la teoría de categorías fueron evaluadas en igualdad de condiciones (`L1-P1`, `L1-P2`, `L2-P3`, `L4-C11`, `L4-C66`, `L5-C17`): al no haber producido teoremas explicativos nuevos sobre aprendizaje profundo, el programa prioriza libremente marcos alternativos (dinámica discreta y geometría diferencial de parametrizaciones, análisis armónico/sondas estadísticas, geometría singular y recuperación óptima), conservando abiertas sólo aquellas piezas con problemas matemáticos bien delimitados o hipótesis contrastables.

## Líneas propuestas

### Línea A · Dinámica discreta del sesgo implícito: separación entre paso efectivo, ponderación relativa normalizada y borde de estabilidad *(Prioridad 1 — explicación dinámica)*

- **Filas y claims de apoyo:** `L3-P3`, `L5-C07`, `L1-P3`, `L2-P5`, `L4-R13`, `L4-P2` (`L3-R17`, `L3-R18`, `L5-C04`, `L5-C07`, `L5-C18`, `L5-C20`; `F4-L5.md` E3, E5, E6; `F4-L5-r1.md` E6).
- **Justificación por poder explicativo y contraste:** Toda la teoría continua de involutividad y Codazzi (`L5-C04`, `L3-R11`) presupone $h \to 0^+$. `L5-C07` (M3) demostró que, ya en un modelo conmutativo $n = 1$, el paso efectivo $\alpha = hc \in (0, 2)$ rompe la invariancia continua, anula el sesgo en $\alpha = 1$ (cero del multiplicador lineal $1 - \alpha$) y se acerca al borde de estabilidad en $\alpha = 2$. Sin embargo, `L5-C07` no prueba el contraste normalizado entre pesos relativos ($\max_i c_i = 1$ al mismo paso $h$, $n \ge 2$) de `L3-R17` (`F4-L5.md` E6). Separar teórica y experimentalmente ambos mecanismos ataca directamente cómo interactúan paso finito, curvatura y ponderación de muestras en entrenamiento real.
- **Objetivos concretos:**
  1. Demostrar o refutar `L3-R17` en $n \ge 2$ (control no lineal uniforme de la serie $A_{ij}(C, h)$ de `L3-R18`, extendida a Gram correlacionado $K_0 \succ 0$ con la identidad $\Pi_{\mathrm{obl}} DG = DG P$ de `L5-C04`).
  2. Separar la contribución simétrica del paso $h$ frente a la contribución antisimétrica de los corchetes proyectados en $n \ge 2$ y estudiar la pérdida de uniformidad cerca de $\alpha = 2$ (conexión con `L4-P3`).
  3. Contrastar ambas intervenciones de manera separada en modelos no lineales controlados y redes de 2–3 capas con GD y SGD de lote grande.
- **Hito de falsación:** Medir a paso $h$ fijo con pesos normalizados ($\max_i c_i = 1$, $n \ge 2$) si la diferencia entre interpolantes reponderados coincide en signo con $A_{ij}(C, h) - A_{ij}(I, h)$ independientemente de variar el paso efectivo global $h$.
- **Riesgo:** Medio (el paso a SGD con ruido de minilote requerirá análisis estocástico adicional).

### Línea B · Diagnóstico empírico–teórico de afinidad en etiquetas y separación NTK/rasgos mediante la sonda $R(t)$ *(Prioridad 1 — ruta más corta hacia E4)*

- **Filas y claims de apoyo:** `L2-P1` (`L2-C30`–`C38`, `L2-C72`–`C73`, `L5-C05`, `L5-C06`, `L5-C18`, `L5-C20`; `F4-L5.md` E4, E10, P2, P3; `F4-L5-r1.md` E4, E10).
- **Justificación por poder explicativo y contraste:** Es la propuesta más próxima a un contraste independiente E4 en su régimen declarado (`PROTOCOLO_FASES_III_V.md`, `F4-L5.md` P2). El teorema global `L5-C06` (M3) cierra la caracterización de la **afinidad en etiquetas** en todo $n \ge 1$, y `L2-C31` (M3) da una consecuencia discriminante falsable para núcleo tangente constante bajo pérdida cuadrática, optimizador linealizado y tiempo de parada $T$ fijados (además de la predicción de pendiente sin etiquetas `L2-C30`/`L2-C38`). Como acotó `F4-L5.md` E10, la **separación empírica NTK frente a aprendizaje de rasgos** sigue pendiente y requiere controles explícitos frente a reglas no lineales sobre rasgos fijos (`L2-C33`) y optimizadores no lineales (`L2-C72`).
- **Objetivos concretos:**
  1. Ejecutar el experimento discriminante de `L2-C37` (redes de dos capas en NTK frente a $\mu$P sobre tareas de índice único $k^* = 2, 3$ con pérdida cuadrática, optimizador y parada fijados), incorporando múltiples verdades y controles negativos (rasgos fijos con umbralización y SignGD).
  2. Cerrar teóricamente `L2-C37`(a)/`L2-C38`: uniformizar la aproximación red–linealización a ancho finito $m$ frente a etiquetas gaussianas no acotadas.
  3. Investigar extensiones a clasificación (volteo de etiquetas `L2-C73`, entropía cruzada) y pasos discretos.
- **Hito de falsación:** Si una red en $\mu$P que aprende rasgos exhibe $N(R)$ indistinguible del ruido de Monte Carlo, o si el protocolo no separa aprendizaje de rasgos de no linealidades sobre rasgos fijos, la sonda pierde poder discriminante en ese régimen.
- **Riesgo:** Bajo–medio.

### Línea C · Núcleo matemático puro, formalización selectiva en Lean y problemas puros acotados *(Prioridad 2 — valor formal y matemático independiente)*

- **Filas y claims de apoyo:** `L5-C07`, `L3-P1`, `L3-P2`, `L4-P2`, `L4-P1-nucleo`, `L1-P3`, `L2-P5`, `L4-R13`, `L2-P1`, `L1-P2-top`, `L1-P2-relu`; además problemas abiertos M1 de `L4-P2` (Pregunta 2.B), `L4-R13` (global), `L1-P1` (`L1-C14`), `L4-P4` (`L4-C53`) y `L1-P2-relu` (`L1-C21`).
- **Justificación:** Separa rigurosamente el valor matemático puro de la explicación empírica del aprendizaje (`L5-C19`). Ofrece resultados autocontenidos de madurez M3 listos para formalización (si las personas lo deciden) y problemas puros bien acotados con viabilidad razonable.
- **Objetivos concretos:**
  1. Formalizar (bajo decisión humana) los bloques M3 seleccionados de la tabla de candidatos de abajo, documentando y, cuando convenga, cerrando los cotejos bibliográficos hoy marcados `parcial` (en particular `Watanabe09` para `L4-C76`, `Davis–Kahan–Weinberger 1982` para `L3-P1`, `ShamirYomdin88` para `L5-C04`, y literatura de biarmónicas para `L5-C06`).
  2. Atacar los problemas puros acotados de mejor relación valor/esfuerzo: Pregunta 2.B (`L4-P2`, parametrizaciones homogéneas conmutantes de grado $\ge 3$) y medida global de no-integrabilidad para $D > d$ (`L4-R13`); y, si el equipo decide priorizar matemática combinatoria o topológica abierta, el orden extremal finito `L1-C14` (4 letras, 2 aprendices compuestos), la profundidad fija ReLU `L1-C21` ($d \ge 3$ mapas afines) y la Conjetura 4.A `L4-C53` (límites del flujo desde escala chica y barrera en $m = r + 1$).
  3. **Retirada explícita:** no incluir la cuestión EDP local integrada bidimensional de `L2-C36` como problema abierto (ya decidida por el contraejemplo angular de `L5-C05` y `F4-L5.md` E4; el problema escalar distinto de una sola función $h$ en un dominio acotado de $\mathbb{R}^2$ queda separado de `L2-C36`).
- **Riesgo:** Bajo para formalización M3; medio–alto para problemas puros abiertos.

### Línea D · Frontera explicativa de largo alcance: puente RLCT–SGD y leyes de escala con rasgos *(Prioridad 3 — exploratoria de largo plazo)*

- **Filas y claims de apoyo:** `L4-P1-cota` (`L4-C15`, `C17`, `C20`, `C25`, `C26`), `L2-P4` (`L2-C63`–`C65`, `C70`), `L4-P3` (`L4-C43`).
- **Justificación:** Concentra preguntas de máximo interés teórico para el aprendizaje profundo (si el RLCT gobierna la medida estacionaria de SGD anisotrópico, `L4-C25`; cómo se acoplan frecuencia y dificultad de rasgos en leyes de escala, `L2-C64`–`C65`), pero hoy están en M1–M2 y compiten en frentes con literatura densa (`Bushnaq24`, `Lau23`, `Bordelon20`, Abbe et al. 2023).
- **Objetivos concretos:** (i) Cerrar primero el hueco técnico de divergencia del Lema 1.1 (`L4-C15`) si se desea promover las piezas propias de `L4-P1` más allá de `Bushnaq24`; (ii) ensayar numéricamente la Conjetura 1.B (`L4-C25`) y el acoplamiento `L2-C65` antes de invertir en pruebas generales.
- **Riesgo:** Alto. Recomendable sólo tras consolidar avances en A, B o C.

## Dependencias

```text
[Núcleo continuo M3: L5-C04 + L3-R11 + L2-R02..R08 (L2-R05 acotado por F4-L5-r1 E2) + L2-R22]
   ├──> Línea A: Problema 1 (L3-R17 en n>=2 con K_0>0)  <── [L5-C07: paso efectivo M3 en n=1]
   │       └──> Experimento discriminante paso vs. pesos normalizados en redes 2-3 capas (hacia E4)
   │       └──> Vínculo con borde de estabilidad (L4-P3 / Pregunta 3.A / L4-C43)
   ├──> Línea C (abierta): Problema 3 (submersiones globales D>d, L4-R13) y Problema 8 (grado >=3, Preg. 2.B)
   └──> Problema 12 (reformulación de L2-P5.C para norma divergente en RazinCohen20 / Xu21)

[Núcleo sonda M3: L2-C30..C35, C72..C73 + L5-C06]
   ├──> Línea B (empírica): Experimento NTK vs. muP con controles L2-C33 y L2-C72 (L2-C37, hacia E4)
   └──> Línea B (teórica): Cota de ancho finito sobre etiquetas gaussianas no acotadas (L2-C37a / L2-C38)

[Núcleo RLCT M3: L4-C18, C19, C74, C76]
   ├──> Cotejo de Watanabe09 para fijar antecedente de L4-C76 (hoy parcial por V4-r1 E14)
   ├──> Condición (4) de Watanabe pendiente ──> Promoción M3 de L4-C26 (dependiente de C19/C76/C08)
   └──> Cierre de Lema 1.1 (L4-C15) ──> Promoción M3 de L4-C17, C20 (agudeza), C21 ──> Línea D (Preg. 1.A, L4-C25)

[Núcleo topología / ReLU M3: L1-P2-top (e1) y L1-P2-relu (e2)]
   └──> Problema 7 (L1-C21: profundidad fija d>=3 mapas afines) y contraste de visibilidad (D2 / L2-R25)

[Núcleo 2 capas OT M3: L4-C48..C50, C52, C54..C55] ──> Problema 6 (L4-C53: flujo desde escala chica y barrera en m=r+1)
[Núcleo 0-autómatas M3: L1-R18]     ──> Problema 5 (L1-C14: orden extremal finito M(k), 4 letras)
```

## Candidatos a formalización (decisión humana)

**Regla estricta:** todo candidato recomendado para eventual formalización en Lean tiene **madurez M3** con demostración autocontenida sin huecos bajo hipótesis expresas, conciliado con `MATRIZ_PROPUESTAS.csv`, `L5-C21` y las resoluciones vinculantes de `F4-L5-r1.md` (E2 y E14) y las precisiones de `F4-L5.md` (P1–P5). **La decisión de formalizar corresponde exclusivamente a las personas (Leo y la directora)**; ningún agente inicia formalizaciones sin aprobación humana.

Las **siete familias** `(a)`–`(g)` recomendadas por `L5-C21` se presentan en **ocho entradas** de tabla al desdoblar `(e)` en `(e1)` topológico y `(e2)` arquitectónico ReLU, con su grado de cotejo bibliográfico explicitado (`sí` / `parcial`), distinguiendo el núcleo recomendado por `L5-C21` de los ejemplos o testigos M3 auxiliares señalados por la síntesis, y ordenadas por costo estimado de infraestructura en Lean (de menor a mayor):

| Bloque | Fila(s) de matriz (todas M3) | Claims M3 recomendados por `L5-C21` (y piezas M3 auxiliares) | Enunciado delimitado e hipótesis expresas obligatorias | Antecedentes (`sí` / `parcial`) | Costo Lean |
|---|---|---|---|---|---|
| **(d)** | `L5-C07` | `L5-C07` | Modelo conmutativo $n = 1$: extremo continuo exacto **corregido** $\sqrt{(1+\sqrt{1+4\varepsilon^2})/2}-1$ (independiente de $c$) frente a GD discreto $x_{2,\infty}(\alpha,\varepsilon)=\frac{1-\alpha}{2-\alpha}\varepsilon^2+O_\alpha(|\varepsilon|^3)$ para **paso efectivo** $\alpha=hc\in(0,2)$ fijo (cero lineal en $\alpha=1$, borde en $\alpha=2$, sin uniformidad en $2$). *Separado del contraste normalizado `L3-R17` (V4 E5–E6).* | `parcial` (`sí` en redes diagonales/lineales Even 2023, Zhai 2023; `parcial` en expansión discreta no lineal suave) | Bajo |
| **(f)** | `L3-P1`, `L3-P2` | `L3-C04`–`C07`, `C17`, `R02`, `R09`; `L3-C08`–`C11`, `C18`, `C20`, `R01`, `R03` | Completación espectral por Schur con unicidad bajo $T>0$ y $Dy\neq 0$ (`L3-R02`), invarianza del límite bajo reponderación con métrica constante (`L3-R09`); minimax condicional en Hilbert, `DasKempe11` con matriz de **correlación** estandarizada, **invertibilidad de las submatrices utilizadas** y orden exacto $2k\le n$ (`L3-R01`), y $1-R^2$ con diseño previo vacío y $R=\|q\|=1$ (`L3-R03`). | `parcial` (`sí` en núcleo `L3-P2`: Foucart–Liao, `DasKempe11`, Herzet; `parcial` en `L3-P1`: cotejo completo de Davis–Kahan–Weinberger 1982 y curvas de velocidad acotada) | Bajo |
| **(b)** | `L4-P2` | Recomendados por `L5-C21`: `L3-R11`, `L5-C08` *(cierran en M3 `L4-C35`, registrada M1 en F2)*, `L4-C27`, `C33`, `C67`. *(Ejemplos M3 adicionales de L4 señalados por la síntesis: `L4-C34`, `C36`.)* | Equivalencia conmutante–Codazzi–espejo en $D=d$ (`L4-C27`), caracterización cuadrática homogénea (`L4-C67`), y cota cuantitativa por doble integración radial `L3-R11`/`L4-C35` bajo condición de pequeñez $C_d(D+D^2)\delta\le (2\Lambda)^{-1}$ y **longitud finita $\ell<\infty$ cuando $\delta>0$** (`L5-C08`, V4 P3). | `parcial` (`sí` en Codazzi exacto/grado 2: `Shima07`, `Gunasekar21`, `Li22`, Suzuki 2026, Costabel–McIntosh 2008; `parcial` en cota cuantitativa `L3-R11`/`L4-C35`) | Medio |
| **(g)** | `L4-P1-nucleo` | Recomendados por `L5-C21`: `L4-C74`, `L4-C76`. *(Ejemplos M3 adicionales de L4 señalados por la síntesis: `L4-C18`, `C19`.)* | Refutación de borde por disco tangente $\lambda=3/4$ (`L4-C74`) y prueba global delimitada de `L4-C76` ($W$ compacto semianalítico, realización como submersión en cada cero sobre una subvariedad lisa de **dimensión local de imagen** $d_F>0$ —también en el borde—, algún cero interior con prior positivo, polo simple en $-d_F/2$ con multiplicidad $1$, sin usar Lemas 1.1–1.2; L4 Prop. 1.5). **Tratamiento obligatorio `F4-L5-r1.md` E14:** `L4-C76` conserva M3 pero registra antecedentes **`parcial`** para su enunciado global exacto, sin afirmar precedencia ni novedad cerrada. | **`parcial`** (`Watanabe09` pasaje pendiente; `Lau23` §§3.1, A–B no coteja la combinación exacta borde+interior+polo simple de `L4-C76`; `parcial` también para `L4-C74`) | Medio |
| **(a)** | `L1-P3`, `L2-P5`, `L4-R13` | Recomendados por `L5-C21`: `L5-C04`, `L1-R10`, `L1-R26` *(`L5-C04` cierra en M3 `L1-R25`, registrada M1 en F3)*, `L2-R02`–`R08` *(`L2-R05` acotado por `F4-L5-r1.md` E2)*, `L2-R22`, `L3-R10`. *(Testigos/refutaciones M3 auxiliares de apoyo, no recomendaciones individuales separadas: `L1-R08`–`R09`, `L1-R11`, `L3-R08`, `L4-R08`–`R09`.)* | Teorema L5.1 (`L5-C04`): $\Pi_{\mathrm{obl}} DG = DG P$, expansión de Lyapunov para todo $K_0 \succ 0$, caracterización puntual del coeficiente cuadrático ante $n$ pesos separadores $\mathcal{C}_0$, y equivalencia con involutividad en un abierto $U$ cuantificada sobre **todas** las inicializaciones $x_0\in U$ bajo inmersión para la recíproca (*separada de `L2-P5.A` refutada*, V4 E3). **Tratamiento obligatorio `F4-L5-r1.md` E2:** en `L2-R05` conservar la desigualdad de semidiámetro $\sup_{c\in\mathcal{C}}\|B(c)-b\|\ge S/2$ y la existencia de un peso maximizador bajo finitud de $\mathcal{C}$ o compacidad de $B(\mathcal{C})$, **excluyendo** que finitud o compacidad garanticen igualdad general con $S/2$; conservar con sus hipótesis la igualdad minimax $S/2$ para dos extremos (alcanzada por el punto medio) y la tasa bilateral $\Theta(\ell^2)$ en `L2-R04` con $ab\neq 0$ y razones distintas. En `L2-R22`, exigir **factibilidad del objetivo dado $y\in\operatorname{im}Z$** (garantizada para todo $y$ si $Z$ tiene rango fila completo) y convexidad estricta de $\psi$ certificada en un convexo acotado $\mathcal{K}$ que contenga inicialización y minimizador admisibles (V4 P3). | `parcial` (`sí` en pasajes leídos de Frobenius/espejo: `RM93`, `Li22` pp. 10–11 con pérdidas dependientes del tiempo; `parcial` por `ShamirYomdin88` con texto completo pendiente, $n$ pesos autónomos y fórmula de Lyapunov `L5-C04`) | Medio |
| **(c)** | `L2-P1` | `L2-C30`–`C35`, `C72`–`C73`, `L5-C05`, `L5-C06` | Sonda $R(t) = B + tV$ (`L2-C30`–`C32`), límites (`L2-C33`, `C34`, `C72`–`C73`), refutación de versión EDP local integrada en todo $n\ge 2$ (`L5-C05`, V4 E4), y recíproca estadística global en todo $n\ge 1$ (`L5-C06`) con objetivos medibles en $\mathcal{L}^2(P)$ con valores asignados en el conjunto $P$-nulo $X$ (V4 P3). | `parcial` (`sí` en suavizadores/SURE; `parcial` en sonda $N(R)$ y rigidez biarmónica global `L5-C06`) | Medio–alto |
| **(e2)** | `L1-P2-relu` | `L1-C27`, `L1-C29` | *Bloque arquitectónico ReLU M3 separado de `(e1)` (V4 E12):* rigidez exacta de una capa oculta ($d = 2$ mapas afines, `L1-C27`) con borde identidad exacto mediante cancelación de saltos del jacobiano por hiperplano; cotas y factibilidad en anchura $\ge 8$ para $d \ge 3$ mapas afines (`L1-C29`). | `parcial` (borde identidad exacto con norma Lipschitz conjunta) | Medio |
| **(e1)** | `L1-P2-top` | `L1-C17`–`C19`, `L1-R02`, `L1-R05`, `L2-R14`, `L5-C08` | *Bloque topológico M3 separado de `(e2)` (V4 E12):* coste minimax por grado (`L1-C17`), 2-truncación de Postnikov (`L1-C18`), riesgo medio óptimo $1/(6L^4)$ en $L\ge 1$ (`L1-C19`, `L1-R05`), certificado puntual de malla $(1 - L^2\varepsilon^2)^2$ bajo $\eta + (L+1)\delta < 1$ y $L\varepsilon < 1$ (`L1-R02`, V4 E1), y borde de Hopf `L2-R14` con `(a),(c)` topológicos y `(b)` no vacío en $L \ge 2$ por $\operatorname{Lip}(\eta)=2$ (`L5-C08`, V4 P3). | `parcial` (`sí` en obstrucciones topológicas/Lipschitz generales: `Gromov78`, Batson 2021, `Anil19`; `parcial` en constante $1/(6L^4)$ radial) | Alto |

## Fuera del programa

Se distinguen tres categorías de exclusión o postergación, sin confundir la exclusión de la cola actual de formalización (`L5-C21` Cat. 2) con el abandono de investigación abierta (`L5-C20`), sin rebajar la madurez M3 de pruebas correctas y sin descartar problemas abiertos no cubiertos:

1. **Excluidos únicamente de la cola actual de formalización en Lean (M0–M2 o con huecos abiertos; permanecen activos en las Líneas de investigación A–D según `L5-C20`):**
   - `L4-P1-cota` (`L4-C15`, `C17`, `C20`, `C21`: M2 por la mitad de divergencia pendiente en Lema 1.1; `L4-C26`: M2 por la condición (4) de Watanabe pendiente; `L4-C25` y Pregunta 1.A en M1), `L2-P4` (`L2-C63`–`C65`, `C70`: M1–M2), `L3-P3` (`L3-R17`–`R18`: M1–M2), `L2-P1` Conjeturas P1.B/P1.C (`L2-C37`–`C38`: M1–M2), `L1-P1` orden extremal finito `L1-C14` (M1), `L1-P2-relu` profundidad fija $d \ge 3$ mapas afines `L1-C21` (M1), `L4-P2` Pregunta 2.B (M1), `L4-P3` Conjetura 3.B `L4-C43` (M1), `L4-P4` Conjetura 4.A `L4-C53` (M1), `L4-R13` versión global $D > d$ (M1), y `L2-P5.C` / `L2-C46` (M0–M1, mal planteada en `RazinCohen20`).
2. **Postergados por cobertura bibliográfica o baja prioridad estratégica (fuera de prioridad inmediata, conservando su madurez M3 intacta):**
   - `L4-P5` (exposición de `ChizatBach18`, Mei–Montanari–Nguyen y Pilanci–Ergen; `antecedentes_verificados = sí`).
   - Núcleo ya cubierto de `L1-P1` (celdas bicategóricas `L1-C26` cubiertas por `Spivak22`; cota superior genérica de 0-autómatas en `L1-R18` por `Rystsov97` vía `Ananichev17` e inferior en `Ananichev17`), **sin descartar `L1-C14` (abierto M1)** (`F4-L5.md` E8).
   - Núcleo de 2 capas lineales/gaussianas de `L4-P4` (`L4-C48`–`C50`, `C52`, `C54`–`C55`, M3) y mecanismo OT general cubierto en dos capas SGD tiempo fijo / MLPs en inicialización por `Ferbach24`, **sin descartar `L4-C53` (abierta M1)** (`F4-L5.md` E7).
   - La **cota superior** de `L4-P1` Teo. 1.3 en `Bushnaq24` (que cita la inferior como conocida), **sin descartar las piezas propias de L4** (`L4-C74`/`C76`, ejemplos de agudeza y corolario bayesiano) (`F4-L5.md` E13).
   - `L2-P3` (`L2-C54` respaldado por `Neyshabur15` Lema 3.1; `L2-C50`–`C53` conservan M3 con comparación parcial en `L2-C53`, pero quedan en baja prioridad de formalización por criterio estratégico) y `L4-P3` (`L4-C40` acotada por `L2-R21` a parametrización fija; `L4-C44` ya cumple su papel como resultado negativo).
3. **Fuera del programa de investigación activa (refutados o cerrados negativamente; sólo sus contraejemplos podrían formalizarse como guardas si las personas lo decidieran):**
   - `L2-C44`, `L2-C45`, `L2-P5.A` (`L2-R26` en su enunciado original), versión EDP local integrada de `L2-C36` para todo $n \ge 2$ (`L5-C05`, V4 E4), necesidad uniforme en `L1-R01` TOML, lectura de invariancia por reparametrización general de `L4-C40` (`L2-R21`), e igualdad general con $S/2$ por sola finitud/compacidad en `L2-R05` (`F4-L5-r1.md` E2).
   - Cualquier extensión del programa basada en teoría de categorías estricta de `Gaia24`/`AGI26` sin una propuesta concreta que supere E0–E1 con consecuencias contrastables (`D1`).
