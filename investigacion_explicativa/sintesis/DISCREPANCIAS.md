# Discrepancias — Fase V

Desacuerdos científicos que **permanecen abiertos** al cierre de `prog-01` (sin resolverse por consenso ni por votación). Se registra explícitamente la genealogía de familias (`PROVENIENCIA.md`, `L5-C01`): una coincidencia entre autores de la misma familia (por ejemplo, L1 y L3 en GPT, o L2 y L4 en Claude) cuenta como **una sola línea de evidencia**, no como dos confirmaciones independientes.

## Discrepancia 1. Utilidad explicativa del lenguaje categórico y de GAIA frente al deflacionismo explicativo

- **Posiciones:**
  - *A favor de conservar una capa categórica:* L1 en su función organizadora (`L1-C01`, `L1-R15`–`R17`) y el marco bibliográfico `Fong19`/`Cruttwell22`/`Spivak22` sostienen que las categorías y bicategorías de aprendices (`Para`, `Learn`, coálgebras) sistematizan composiciones, interfaces y qué estructura olvida cada abstracción.
  - *Deflacionismo explicativo:* L2 (`L2-C51`, `L2-C55`–`C56`, `L2-C80`–`C81`, `L2-R15`–`R16`) y L4 (`L4-C11`, `L4-C66`) —una sola línea de la familia Claude— junto con la propia autocrítica de L1 (`L1-R07`, `L1-R16`, línea convergente de la familia GPT) y la evaluación de L3 (`L3-R05`) y L5 (`L5-C10`, `L5-C17`, familia Gemini) sostienen que la teoría de categorías estricta de `Gaia24`/`AGI26` no produjo ningún teorema explicativo nuevo sobre aprendizaje automático.
- **Argumentos:**
  - En los ocho informes, ningún resultado con contenido predictivo o explicativo sobre aprendizaje requirió un teorema no trivial de teoría de categorías: `L1-P1` se redujo a combinatoria de semigrupos y 0-autómatas finitos (`L1-R16`, `L1-R18`), en `L1-P2` la obstrucción vive en el conjunto de clases de homotopía $[S^3, Y]$ de los espacios de salida (`L2-R15`), y `L2-P3` (`L2-C50`–`C53`) demostró que los funtores estrictos hacia $(\mathbb{R}_{>0}, \times)$ pierden cancelaciones esenciales entre capas.
  - Los defensores de la capa categórica replican que las categorías superiores o los certificados *laxos* (2-celdas no invertibles, `L2-C56`, `L2-R24`) no han sido agotados y que la estructura puede ser útil como inventario de olvidos (`L1-R15`–`R16`).
- **Qué la zanjaría:** Exhibir al menos un resultado matemático no trivial que dependa esencialmente de una estructura categórica laxa u homotópica (no reducible a un teorema analítico/geométrico ya formulable sobre la aplicación de realización $\Phi : \Theta \to \mathcal{F}$) y que produzca una predicción o caracterización contrastable de nivel E3–E4 sobre un fenómeno de aprendizaje.

## Discrepancia 2. Relevancia para el aprendizaje automático de las obstrucciones topológicas calibradas frente a la visibilidad muestral y la rigidez ReLU

- **Posiciones:**
  - *Valor estructural de las obstrucciones:* L1 (`L1-C17`–`C20`, `L1-C27`, `L1-C29`, `L1-R02`, `L1-R24`) y L2 (`L2-R14`, `L2-R25`) destacan que las cotas de grado, el borde de Hopf ($\pi_3(S^2)$) y la rigidez arquitectónica ReLU (`L1-C27`) son resultados exactos e independientes del optimizador.
  - *Escepticismo sobre su relevancia empírica y muestral:* L3 (`L3-R06`, `L3-R12`, `L3-R15`, misma familia GPT que L1, respaldado en un experimento reproducible) y L5 (`L5-C10`, `L5-C14`, `L5-C17`, `F4-L5.md` E11–E12) subrayan la brecha entre la obstrucción teórica de borde certificado y lo observable con muestras moderadas en tareas reales.
- **Argumentos:**
  - A favor: `L1-C17`–`C19`, `L1-R02` (certificado puntual $(1 - L^2\varepsilon^2)^2$ bajo $\eta + (L+1)\delta < 1$ y $L\varepsilon < 1$) y `L2-R14` (con $\operatorname{Lip}(\eta) = 2$, régimen no vacío $L \ge 2$ para `(b)` y `(a),(c)` topológicos, `L5-C08`) prueban que la topología obstruye la extensión Lipschitz de baja energía; y por separado (`F4-L5.md` E12), `L1-C27` demuestra rigidez exacta para redes ReLU de una capa oculta ($d = 2$ mapas afines) con borde identidad exacto mediante cancelación de saltos del jacobiano.
  - En contra: `L3-R12` muestra que para el **realizador radial específico** $h_L(z) = \operatorname{proj}_{\overline{B}}(Lz)$ a $L = 4$, el evento umbral $\ge 9/16$ tiene radio $1/(2L)$ y sólo se detecta en $6.075\%$ de lotes aleatorios de 256 puntos (frente a $\approx 100\%$ en la identidad $h(z) = z$, también admisible para $L = 4$, `F4-L5.md` E11). Esto impide **garantizar** la detección por muestreo moderado sobre toda la clase $L$-Lipschitz, y además el aprendizaje automático práctico rara vez prescribe condiciones de borde topológico exacto.
- **Qué la zanjaría:** Identificar un problema real de aprendizaje de representaciones (por ejemplo, autoencoders sobre variedades no contráctiles en la línea de `Batson21` / `L1-C16`) en el que un observable computable desde datos finitos de entrenamiento varíe de manera medible según la clase de obstrucción homotópica del mapa (`L2-R25`).

## Discrepancia 3. Enfoque local de corchetes continuos, enfoque global de Codazzi y ruptura en dinámica discreta

- **Posiciones:**
  - *Enfoque local continuo (involutividad y expansión de Lyapunov):* L1 (`L1-P3`, `L1-R10`, `L1-R25`), L2 (`L2-P5`, `L2-R04`, `L2-R23`) y L5 (`L5-C04`) priorizan la caracterización exacta por corchetes proyectados $DG(x_0) P [V_k, V_j](x_0) = \Pi_{\mathrm{obl}} DG(x_0)[V_k, V_j](x_0)$, válida para todo $(D, d, n)$ y todo Gram $K_0 \succ 0$.
  - *Enfoque global continuo (Codazzi y descenso espejo aproximado):* L4 (`L4-P2`, `L4-C27`, `L4-C35`) y L3 (`L3-R11`) priorizan cotas globales válidas a desplazamientos finitos $|w_\infty - \tilde{w}| \le 2\Lambda b\ell$ mediante un potencial aproximante de Bregman.
  - *Primacía de la dinámica discreta a paso finito:* L3 (`L3-P3`, `L3-R15`, `L3-R17`–`R18`) y L5 (`L5-C07`, `L5-C17`, `F4-L5.md` E6) advierten que el paso finito $h > 0$ introduce un mecanismo distinto que rompe la invariancia continua incluso en dimensión uno conmutativa.
- **Argumentos:**
  - En tiempo continuo ($h \to 0^+$), los dos primeros enfoques son complementarios con dominios distintos (`L3-R07`, `L3-R15`, `L5-C18`): el local no exige $D = d$ ni conocer $\ell$ a priori pero sólo vale cerca de $H(x_0)$; el global controla desplazamientos finitos pero exige difeomorfismo $D = d$, pequeñez $C_d(D + D^2)\delta \le (2\Lambda)^{-1}$ y longitud finita $\ell < \infty$ cuando $\delta > 0$ (`L5-C08`, `F4-L5.md` P3). Además, ambos pueden predecir desplazamientos entre dos interpolantes sin decidir por sí solos cuál generaliza mejor (`L3-R15`).
  - La ruptura verdaderamente abierta es discreta: `L5-C07` (M3) prueba que variar el paso efectivo $\alpha = hc \in (0, 2)$ ya destruye la invariancia continua en $n = 1$ conmutativo, pero **no** demuestra todavía el contraste normalizado entre pesos relativos ($\max_i c_i = 1$, $n \ge 2$, `L3-R17`), quedando abierto cuánto de la geometría continua sobrevive con pasos prácticos.
- **Qué la zanjaría:** Resolver el Problema 1 (`L3-R17` en $n \ge 2$ con Gram general $K_0 \succ 0$) y ejecutar experimentos controlados de GD/SGD en redes de 2–3 capas que separen la variación del paso efectivo global de la reponderación relativa normalizada a paso fijo (`L5-C20`, Línea A).

## Discrepancia 4. Alcance explicativo de la geometría singular (RLCT) frente a la brecha hacia SGD real

- **Posiciones:**
  - *Potencial explicativo central del RLCT:* L4 (`L4-P1`, `L4-C07`–`C08`, `L4-C23`–`C24`, `L4-C76`) destaca que el RLCT es el único invariante de complejidad efectiva genuinamente invariante por difeomorfismos locales y con teoría asintótica rigurosa en modelos singulares (`Watanabe09`, `Lau23`).
  - *Escepticismo sobre su transferencia a SGD y al régimen $d \gg n$:* L4 mismo registra la brecha en `L4-C25` y `L4-C28`, y L5 (`L5-C09`, `L5-C13`, `L5-C14`, `L5-C17`) junto con `F4-L5.md` (E13, E14, P2) y `F4-L5-r1.md` (E14) rebajan su nivel actual a **E3 en Bayes asintótico y E1 (puente pendiente) en SGD real**, acotando además el alcance bibliográfico de `L4-P1` (`Bushnaq24` para la cota superior de Teo. 1.3; `parcial` para el enunciado global exacto de `L4-C76`).
- **Argumentos:**
  - A favor: evita la falta de invariancia por reparametrización de la agudeza clásica (`L4-C02`, `L4-C23`) y explica el error bayesiano $\lambda/n + o(1/n)$ en el régimen clásico $n \to \infty$ con arquitectura fija.
  - En contra: la Conjetura 1.B (`L4-C25`) sigue en M1; el ruido de SGD es dependiente del estado, anisotrópico y degenerado en los mínimos interpolantes; la teoría es asintótica en $n$ con $d$ fijo (no cubre $d \gg n$, `L4-C28`); y `L4-C15` mantiene en M2 el Teorema 1.3 y el Corolario 1.6.
- **Qué la zanjaría:** Demostrar o refutar la Conjetura 1.B (`L4-C25`) y contrastar cuantitativamente, en arquitecturas no lineales con $\lambda(h, h^*)$ conocido (Pregunta 1.A), si el error de generalización de SGD real sigue al exponente bayesiano $\lambda$ o a un exponente dinámico distinto $\lambda'(\Sigma)$.

## Discrepancia 5. Utilidad de la agudeza de fibra `s(f)` a parametrización fija frente a reparametrizaciones generales y selección dinámica

- **Posiciones:**
  - *Utilidad acotada para estabilidad lineal:* L4 (`L4-P3`, `L4-C40`–`C42`, `L4-C68`–`C70`) defiende que el ínfimo de agudeza sobre la fibra $s(f)$ es invariante por las simetrías de la arquitectura y acota necesariamente las funciones linealmente estables para GD/SGD ($s(f) \le 2/\eta$).
  - *Crítica sobre invariancia, existencia del ínfimo y poder selectivo:* L2 (`L2-C13`, `L2-R12`, `L2-R21`), L4 mismo en `L4-C44`, L5 (`L5-C13`, `L5-C14`, `L5-C17`) y `F4-L5.md` (E9) señalan que `s(f)` no resuelve la objeción general de reparametrización y no explica qué solución selecciona la dinámica.
- **Argumentos:**
  - A favor: `L4-C40` (M3) sí es invariante al elegir otro representante o simetría a **parametrización fija** (respondiendo a los reescalamientos $\alpha$-scale de Dinh §4) y proporciona un filtro necesario de estabilidad lineal (`L4-C41`–`C42`).
  - En contra: `L2-R21` (M3) refuta la invariancia bajo reparametrizaciones arbitrarias (para $L = (\theta - c)^2/2$, la fibra singleton tiene agudeza $1$, pero bajo $\theta = 2\vartheta$ la misma función pasa a agudeza $4$, sin responder a Dinh §5); el ínfimo de fibra puede no alcanzarse y depende de la clausura del conjunto de realizaciones; `L4-C44` (M3) refuta que el algoritmo minimice $L$ sobre la región estable; y la suficiencia `L4-C43` sigue abierta en M1.
- **Qué la zanjaría:** Resolver la Conjetura 3.B (`L4-C43`) y definir un objeto funcional (medida invariante o flujo efectivo de la Pregunta 3.A) que prediga no sólo la cota necesaria $s(f) \le 2/\eta$, sino qué interpolante dentro de la región estable selecciona GD/SGD.

## Discrepancia 6. Criterio estratégico del programa: teoremas exactos en modelos cerrados frente a diagnósticos para redes profundas reales

- **Posiciones:**
  - *Énfasis en resultados exactos, obstrucciones limpias y formalización:* L1 (`L1-R24`) y L3 (`L3-C03`, `L3-R15`) —misma familia GPT— privilegian modelos completamente cerrados donde el observable, la intervención y la cota exacta se prueban sin huecos (M3), aun a costa de distancia respecto de redes profundas reales (E1 hacia ML).
  - *Énfasis en fenómenos centrales del aprendizaje profundo:* L2 (`L2-C01`–`C02`, `L2-C27`–`C28`) y L4 (`L4-C01`, `L4-C10`) —misma familia Claude— privilegian sondas y marcos orientados a aprendizaje de rasgos, leyes de escala, borde de estabilidad y conectividad de modos, aceptando etapas conjeturales M1–M2 mientras se busca cruzar hacia E3–E4.
- **Argumentos:**
  - No existe contradicción lógica entre ambas prioridades, sino una asignación de recursos entre dos objetivos legítimos que L5 (`L5-C15`, `L5-C17`, `L5-C19`, `L5-C20`) mantiene separados: **matemática pura formalizable** (Línea C) frente a **explicación contrastable de fenómenos de aprendizaje** (Líneas A y B, y a largo plazo Línea D).
  - La genealogía muestra que esta tensión coincide con la división entre familias (GPT en L1/L3 vs. Claude en L2/L4), por lo que ninguna de las dos prioridades debe imponerse automáticamente por mayoría.
- **Qué la zanjaría:** Decisión explícita de las personas del proyecto (Leo y la directora) sobre el reparto de esfuerzo entre las Líneas A/B (avance hacia E4), Línea C (núcleo M3 formalizable y problemas puros acotados) y Línea D (frontera de largo plazo), detallada en `PROGRAMA_INVESTIGACION.md` y `RESUMEN_EJECUTIVO.md`.

---

### Nota de trazabilidad sobre discrepancias ya zanjadas (no abiertas)

Las siguientes disputas de Fases II–IV **sí quedaron zanjadas** por demostración, contraejemplo o regla de auditoría y no se conservan como discrepancias abiertas:
1. *Conmutatividad vs. involutividad (`L2-C44`/`C45` vs. `L1-R08`–`R10`, `L2-R08`, `L3-R08`/`R10`, `L4-R08`–`R09`, `L5-C04`):* zanjada en convergencia bifamiliar (GPT y Claude) y cerrada por `L5-C04` (Gemini).
2. *Estatuto de `L4-C35` (`F3-L4` M1 vs. `L3-R11` M3):* zanjada a favor de M3 tras verificación línea a línea en `L5-C08`.
3. *Escalas explicativas locales de Fase II (`L2-C01`, `L4-C01`) vs. escala común E0–E4 de `PROTOCOLO_FASES_III_V.md`:* unificada bajo la escala del acuerdo (`L2-R01`, `L5-C14`, `L5-C16`, `F4-L5.md` P2).
4. *Pendientes E2 y E14 entre `L5_referee/DICTAMEN.md` y `verificacion/F4-L5-r1.md`:* en virtud del cierre de Fase IV, **prevalece `F4-L5-r1.md`** (que mantiene `Veredicto: observaciones`): en E2 se excluye la igualdad general con $S/2$ por sola finitud o compacidad, y en E14 se registra `antecedentes_verificados = parcial` para el enunciado global exacto de `L4-C76` conservando M3 para su prueba delimitada.
