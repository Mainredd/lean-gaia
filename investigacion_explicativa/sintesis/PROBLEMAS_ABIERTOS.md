# Problemas abiertos — Fase V

Inventario consolidado de problemas abiertos que permanecen sin resolución al cierre de `prog-01`, con trazabilidad a claims (`L1`–`L5`), filas de `MATRIZ_PROPUESTAS.csv`, dictamen (`L5_referee/DICTAMEN.md`) y auditorías (`verificacion/F3-consolidada.md`, `verificacion/F4-L5.md`, `verificacion/F4-L5-r1.md`). Las cuestiones ya resueltas o retiradas del alcance abierto se consignan al final para evitar reabrirlas por error.

## Problema 1. Separación entre paso efectivo y ponderación relativa normalizada en GD discreto ($n \ge 2$)

- **Origen:** `L3-R17`, `L3-R18`, `L5-C07`, `L5-C12`, `L5-C18`, `L5-C20`; `F4-L5.md` E6 y `F4-L5-r1.md` E6; filas `L3-P3` y `L5-C07`.
- **Madurez:** M1 (`L3-R17`, con argumento linealizado `L3-R18` en M2; distinto del resultado M3 de paso efectivo `L5-C07` en $n = 1$).
- **Enunciado:** Para una parametrización suave $G : U \to \mathbb{R}^d$ de clase $C^3$, $H = Z \circ G : U \to \mathbb{R}^n$ con $n \ge 2$ y $DH(x_0)$ de rango fila completo (Gram inicial $K_0 = I_n$ o general $K_0 \succ 0$), etiquetas $y = H(x_0) + \varepsilon \eta$ ($\|\eta\|_1 \le 1$), pesos positivos normalizados $0 < c_i \le 1$ con $\max_i c_i = 1$, y paso fijo $0 < h \le 2/\lambda_{\max}(K_0) - \sigma$ ($\sigma > 0$), determinar si existe un entorno de $\varepsilon = 0$ **uniforme en $(C, h)$** en el que las iteraciones de GD discreto $x_{k+1} = x_k + h\,DH(x_k)^\top C(y - H(x_k))$ convergen a interpolantes $B_{C,h}$ que satisfacen una expansión de orden $\varepsilon^2$ con resto $O_\sigma(|\varepsilon|^3)$ uniforme, y caracterizar cómo compiten el término simétrico inducido por el paso $h$ y el término antisimétrico de corchetes de Lie proyectados (distinguiéndolo del mero reescalamiento de paso efectivo $\alpha = hc$ demostrado en `L5-C07` para $n = 1$, donde $\max_i c_i = 1$ anula el contraste de `L3-R17`).
- **Por qué importa:** Es el puente directo entre la teoría geométrica continua del sesgo implícito (`L5-C04`, `L3-R11`) y el entrenamiento real a paso finito cerca del borde de estabilidad ($\alpha = 2$). En matemática pura plantea el control uniforme de variedades centrales discretas con múltiples escalas de contracción, incluidas trayectorias con residuos alternantes ($hc_i > 1$).
- **Qué lo destrabaría:** Una cota de variación total y de suma de incrementos cuadráticos en la recurrencia no lineal uniforme cuando algún $c_j \downarrow 0$ (estrategia de `L3-R18`), combinada con la extensión de la suma geométrica $A_{ij}(C, h)$ a Gram correlacionado $K_0 \succ 0$ y un experimento controlado en modelos no lineales $n \ge 2$ que varíe pesos normalizados a $h$ fijo por separado de variar $h$.

## Problema 2. Separación empírica NTK frente a aprendizaje de rasgos y cota de ancho finito para la sonda de ruido de etiquetas $R(t)$

- **Origen:** `L2-C31`, `L2-C33`, `L2-C37`, `L2-C38`, `L2-C72`, `L5-C06`, `L5-C14`, `L5-C18`, `L5-C20`; `F4-L5.md` E10 y `F4-L5-r1.md` E10; fila `L2-P1`.
- **Madurez:** M1–M2 (`L2-C37` M1, `L2-C38` M2; la caracterización de afinidad en etiquetas `L5-C06` ya es M3).
- **Enunciado:** (i) Probar rigurosamente en redes de ancho finito $m$ (bajo parametrización NTK y pérdida cuadrática con optimizador y parada $T$ fijados) que la no afinidad $N(R)$ de la curva de riesgo frente a ruido gaussiano en las etiquetas tiende a $0$ cuando $m \to \infty$ (uniformizando la aproximación red–linealización sobre etiquetas gaussianas no acotadas, `L2-C37`(a)/`L2-C38`); y (ii) establecer si, en redes de dos capas en régimen $\mu$P/campo medio sobre tareas de índice único ($k^* = 2, 3$), la sonda $N(R)$ distingue de manera robusta el aprendizaje de rasgos frente a reglas no afines sobre rasgos fijos (`L2-C33`), optimizadores no lineales (`L2-C72`) y una única función objetivo $f^*$.
- **Por qué importa:** Es el candidato con ruta más corta hacia un contraste independiente E4 en su régimen declarado (`L5-C20`, Línea B). La auditoría `F4-L5.md` (E10) mostró que `L5-C06` caracteriza afinidad en etiquetas cuantificando sobre una clase rica de verdades $\mathcal{T}$, pero por sí sola no prueba la separación empírica NTK/rasgos.
- **Qué lo destrabaría:** (a) Para el teorema en NTK, un evento de alta probabilidad en las colas gaussianas de las etiquetas acoplado a la cota $O(m^{-1/2})$ de linealización; (b) para el contraste empírico, ejecutar el protocolo de `L2-C37` con múltiples verdades y controles negativos (rasgos fijos con umbralización/regularización no lineal y SignGD) bajo pérdida cuadrática y parada fija.

## Problema 3. Medida global de no-integrabilidad y sesgo implícito para submersiones sobreparametrizadas ($D > d$)

- **Origen:** `L4-R13`, `L4-C35`, `L3-R11`, `L5-C04`, `L5-C14`, `L5-C16`, `L5-C20`; `F4-L5.md` E3 y P3; filas `L4-R13` y `L4-P2`.
- **Madurez:** M1 (la identidad local $\Pi_{\mathrm{obl}} DG = DG P$ y la expansión de orden $\varepsilon^2$ ya son M3 en `L5-C04`; el caso cuadrado $D = d$ ya es M3 en `L3-R11`/`L4-C35`).
- **Enunciado:** Para una parametrización sobreparametrizada $G : U \subset \mathbb{R}^D \to \mathbb{R}^d$ ($D > d$) donde $\ker DG(x)$ es no trivial y la métrica empujada $P(x) = DG(x) DG(x)^\top$ puede degenerar o variar a lo largo de las fibras $G^{-1}(w)$, construir un invariante global (análogo al tensor de Codazzi $T$ en `L4-C35`/`L3-R11`) que controle a desplazamientos finitos la distancia entre el límite del flujo gradiente en parámetros y una proyección de Bregman en el espacio de predicciones, incorporando el papel de $\ker DG$ (que en `F3-consolidada.md` L2-P1 y `F4-L5.md` E3 absorbe o difiere a orden $\varepsilon^4$ la sensibilidad transversal).
- **Por qué importa:** Las redes neuronales reales operan en régimen sobreparametrizado ($D \gg d$), donde tanto la condición de inmersión de `L5-C04` (recíproca) como la hipótesis cuadrada $D = d$ de `L4-P2` dejan de aplicarse.
- **Qué lo destrabaría:** Geometría de submersiones riemannianas con métricas horizontales dependientes de la fibra y control de derivadas de orden superior en la dirección de $\ker DG$.

## Problema 4. Cierre del Lema 1.1, cálculo de RLCT en redes no lineales y puente dinámico hacia SGD (`L4-P1`)

- **Origen:** `L4-C15`, `L4-C17`, `L4-C20`, `L4-C21`, `L4-C25`, `L4-C26`, `L4-C28`, `L4-R01`, `L5-C09`, `L5-C13`, `L5-C14`, `L5-C20`; `F2-L4-cierre.md`, `F4-L5.md` E13–E14, `F4-L5-r1.md` E13–E14; filas `L4-P1-cota` y `L4-P1-nucleo`.
- **Madurez:** M2 en el hueco técnico del Lema 1.1 (`L4-C15`, que arrastra a `C17`, `C20`, `C21`) y en la condición (4) de Watanabe pendiente en `L4-C26` (dependiente de `C19`, `C76`, `C08`); M1 en Pregunta 1.A y Conjetura 1.B (`L4-C25`).
- **Enunciado:** Reúne tres problemas de distinta dificultad:
  1. *(Técnico, M2)* Completar la mitad de divergencia del Lema 1.1 (`L4-C15`) justificando que el cubo de la carta de resolución de singularidades que realiza el mínimo $\lambda$ interseca $g^{-1}(W)$ con medida no nula y verificar la condición (4) de Watanabe en `L4-C26`; y cotejar `Watanabe09` para fijar el estatus bibliográfico exacto de `L4-C76` (hoy `parcial` según `F4-L5-r1.md` E14).
  2. *(Pregunta 1.A, M1)* Para $f_w(x) = \sum_{i=1}^h a_i \tanh(b_i x)$ con ruido gaussiano, $x \sim \mathcal{N}(0, 1)$ y verdad realizable con $h^* < h$ neuronas, calcular explícitamente el RLCT $\lambda(h, h^*)$ y su multiplicidad $m(h, h^*)$.
  3. *(Conjetura 1.B, `L4-C25`, M1)* Para la difusión reflejada de SGD $d\theta_t = -\nabla L(\theta_t)\,dt + \sqrt{2\eta}\,\Sigma(\theta_t)^{1/2}\,dB_t$ con $\Sigma \succeq \sigma_0 I$ y medida estacionaria única $\mu_\eta$, determinar si $\lambda'(\Sigma) = \lim_{t\downarrow 0}\lim_{\eta\downarrow 0}\frac{\log \mu_\eta(\{L < t\eta\})}{\log t}$ coincide con el RLCT cuando $\Sigma = I$ y difiere de él cuando $\Sigma = \sigma_0^2 I + \nabla^2 L$ cerca de un conjunto óptimo singular $W_0$.
- **Por qué importa:** La parte (1) permite evaluar si las piezas propias de `L4-P1` (ejemplos de agudeza, lemas de integrabilidad y corolario bayesiano, más allá de la cota superior publicada por `Bushnaq24`) alcanzan M3. Las partes (2) y (3) deciden si la teoría de aprendizaje singular pasa de E3 en Bayes asintótico a una explicación dinámica de SGD real (hoy E1).
- **Qué lo destrabaría:** Para (1), un argumento estándar de geometría semianalítica sobre el soporte de la carta mínima más lectura directa de `Watanabe09`; para (2), resolución vía poliedros de Newton; para (3), análisis asintótico de ecuaciones de Fokker–Planck con difusión anisotrópica cerca de variedades singulares.

## Problema 5. Orden de crecimiento extremal finito $M(k)$ para la sincronización de dos aprendices compuestos

- **Origen:** `L1-C08`, `L1-C12`, `L1-C14`, `L1-C28`, `L1-R18`, `L5-C09`, `L5-C10`, `L5-C14`, `L5-C20`; `F4-L5.md` E8 y `F4-L5-r1.md` E8; fila `L1-P1`.
- **Madurez:** M1 (las cotas superior triangular e inferior cuadrática de `L1-R18` son M3).
- **Enunciado:** Determinar el orden exacto de crecimiento asintótico de $M(k)$, definido como la máxima longitud mínima de palabra sincronizante hacia el mayor conjunto invariante correcto sobre todos los pares admisibles de dos aprendices binarios finitos de $k$ estados cada uno, sobre el alfabeto fijo de $4$ letras y con las transiciones restringidas impuestas por la composición en `Learn` (`L1-C08`).
- **Por qué importa:** Es un problema limpio de combinatoria de 0-autómatas sincronizantes sobre alfabeto fijo y producto estructurado. Como precisó `F4-L5.md` E8 (con `Ananichev17` pp. 2–3, ref. 12), la cota superior genérica $n(n-1)/2$ de `Rystsov97` rige para 0-autómatas arbitrarios de alfabeto no restringido y **no** zanja el orden extremal en esta clase factorizada de 4 letras (por lo que no corresponde descartarlo por redundancia). Su interés es de matemática pura (E1 en ML).
- **Qué lo destrabaría:** Construir una familia explícita de pares de aprendices binarios de $k$ estados cuya longitud mínima alcance $\Theta(k^4)$ (frente a la cota inferior cuadrática actual de `L1-R18` con un solo factor activo), o demostrar una cota superior subcuártica explotando la estructura de producto de `L1-C08`, además de verificar directamente la prueba de `Rystsov97`.

## Problema 6. Conectividad lineal de modos desde escala chica y barrera positiva en ancho $m = r + 1$ (`L4-P4`)

- **Origen:** `L4-C53`, `L4-C54`, `L4-C55`, `L4-C71`, `L5-C09`, `L5-C13`, `L5-C14`, `L5-C20`; `F4-L5.md` E7 y `F4-L5-r1.md` E7; fila `L4-P4`.
- **Madurez:** M1 (`L4-C48`–`C50`, `C52`, `C54`–`C55` en el modelo lineal/gaussiano de dos capas son M3).
- **Enunciado:** (i) Para redes de dos capas $f(x) = \sum_{i=1}^m a_i \sigma(w_i \cdot x)$ con $\sigma$ analítica no polinomial y verdad realizable de ancho mínimo $r < m$, determinar si la barrera lineal mínima módulo permutaciones entre los **límites del flujo** ($t \to \infty$) desde dos inicializaciones independientes de escala chica tiende a $0$ en probabilidad cuando $m \to \infty$ (con $r$ fijo) y es **estrictamente positiva con probabilidad positiva** en ancho $m = r + 1$ (aunque la fibra ya sea conexa topológicamente, `L4-C53`); y (ii) *(Pregunta 4.B)* identificar qué invariante de $(\Theta, R, \Gamma_R)$ predice el ancho umbral a partir del cual el cociente de subnivel $S_t / \Gamma_R$ es conexo para todo $t$.
- **Por qué importa:** Como precisó `F4-L5.md` E7, el antecedente de transporte óptimo `Ferbach24` (Teos. 3.1 y 5.2, Lema 5.1, Hip. 7) cubre SGD a tiempo común fijo $T$ con paso pequeño en dos capas anchas y activaciones en inicialización gaussiana, pero **no deduce ninguno de los dos extremos de `L4-C53`** (límites $t \to \infty$ desde escala chica ni positividad de la barrera en $m = r + 1$). Responderlo separaría de forma rigurosa conectividad topológica de conectividad lineal.
- **Qué lo destrabaría:** Caracterización rigurosa de la alineación temprana y del límite $t \to \infty$ del flujo gradiente desde inicialización de escala chica (hoy hipótesis sin fuente `L4-C71`), más una estimación inferior explícita de la barrera sobre las $r + 1$ neuronas.

## Problema 7. Aproximación óptima con borde identidad exacto para redes ReLU de profundidad fija $d \ge 3$ mapas afines (`L1-P2`)

- **Origen:** `L1-C19`, `L1-C21`, `L1-C27`, `L1-C29`, `L1-R19`, `L5-C14`, `L5-C21`; `F4-L5.md` E12 y `F4-L5-r1.md` E12; fila `L1-P2-relu`.
- **Madurez:** M1 (`L1-C27` para $d = 2$ mapas afines y `L1-C29` para cotas/factibilidad con anchura $\ge 8$ en $d \ge 3$ son M3).
- **Enunciado:** Bajo la convención de L1 ($d$ mapas afines, es decir $d - 1$ capas ocultas ReLU), fijados $L \ge 1$ y profundidad $d \ge 3$, determinar si el riesgo medio uniforme ínfimo de las redes ReLU $L$-Lipschitz que coinciden exactamente con la identidad en $S^3$ converge al óptimo topológico–analítico $1/(6L^4)$ de `L1-C19` cuando la anchura tiende a infinito.
- **Por qué importa:** Separa la rigidez arquitectónica exacta de una capa oculta (`L1-C27`, donde la única red admisible es la identidad en toda la bola $D^4$, con riesgo $1/6$ independientemente de $L$) de la aproximación cuantitativa de extensiones óptimas radiales en profundidad mayor. Interés principalmente matemático (teoría de aproximación ReLU con restricciones de frontera).
- **Qué lo destrabaría:** Construcciones explícitas de redes ReLU de dos capas ocultas ($d = 3$) que aproximen la proyección radial $\operatorname{proj}_{\overline{B}}(Lz)$ manteniendo igualdad exacta en $S^3$ y norma Lipschitz $\le L$ (o bien una nueva obstrucción de hiperplanos para $d = 3$).

## Problema 8. Clasificación de parametrizaciones polinomiales homogéneas conmutantes de grado $\ge 3$ (`L4-P2` / Pregunta 2.B)

- **Origen:** `L4-C67`, `L4-R03`, `L5-C14`, `L5-C20`; fila `L4-P2`.
- **Madurez:** M1 (el caso cuadrático homogéneo está cerrado en M3 por `L4-C67`).
- **Enunciado:** ¿Es cierto que, en grado homogéneo $p \ge 3$ con $d \ge 2$ salidas, toda parametrización polinomial homogénea conmutante $G : \mathbb{R}^d \to \mathbb{R}^d$ es, salvo un cambio lineal ortogonal de coordenadas, una red diagonal (o existen familias no diagonales cuyas componentes tienen gradientes conmutantes)?
- **Por qué importa:** Determina si la equivalencia exacta al descenso espejo (`Li22`, `L4-C27`) es exclusiva de arquitecturas esencialmente diagonales o abarca familias polinomiales más ricas. Es un problema de álgebra lineal de tensores y geometría hessiana bien acotado y con alta viabilidad técnica en matemática pura.
- **Qué lo destrabaría:** Clasificación algebraica de sistemas de tensores simétricos de orden $p \ge 3$ cuyas derivadas satisfacen la ecuación de conmutación del corchete homogéneo (`L4-R03`).

## Problema 9. Leyes de escala con aprendizaje de rasgos y acoplamiento frecuencia–dificultad (`L2-P4`)

- **Origen:** `L2-C61`, `L2-C62`, `L2-C63`, `L2-C64`, `L2-C65`, `L2-C70`, `L5-C11`, `L5-C14`, `L5-C20`; fila `L2-P4`.
- **Madurez:** M1–M2 (`L2-C63`, `C70` en M1; `L2-C64`, `C65` en M2; sólo `L2-C61` en el modelo espectral elemental es M3).
- **Enunciado:** Extender el modelo de cuantos más allá de umbrales uniformes o independientes (`L2-C61`) para demostrar: (i) el exponente efectivo $\alpha/(\alpha + 1 + \gamma)$ cuando la complejidad de salto («leap») crece logarítmicamente con el rango del cuanto ($\ell_k = 2\lceil \gamma \log_d k \rceil$, `L2-C65`) en un límite conjunto $(d, D)$; y (ii) cómo cambia el exponente de datos cuando existen dependencias en escalera entre cuantos (`L2-C70`), superando las cotas meramente espectrales/lineales (`Bordelon20`).
- **Por qué importa:** Ataca una pregunta central de la teoría moderna del aprendizaje profundo (qué fija empíricamente el exponente de escala en presencia de aprendizaje de rasgos), aunque hoy es de alto riesgo teórico y se ubica en la Línea D de largo alcance.
- **Qué lo destrabaría:** Demostrar la necesidad muestral de `L2-C62` (Conjetura 1 de Abbe et al. para SGD en línea) o probar umbrales acoplados en un modelo resoluble multi-tarea de paridades dispersas.

## Problema 10. Regímenes abiertos en modelos lineales exactos: velocidad intermedia (`L3-C19`) y exceso aditivo voraz bajo coherencia (`L3-C12`)

- **Origen:** `L3-C07`, `L3-C12`, `L3-C17`, `L3-C19`, `L3-R02`, `L3-R16`, `L5-C12`, `L5-C14`; filas `L3-P1` y `L3-P2`.
- **Madurez:** M1 (los núcleos principales de `L3-P1` y `L3-P2` son M3).
- **Enunciado:** (i) En el modelo lineal precondicionado de `L3-P1`, con al menos dos tasas espectrales interiores activas y velocidad máxima $0 < L < L_*$, caracterizar la máxima predicción alcanzable en el régimen intermedio estricto (`L3-C19`); y (ii) en el diseño secuencial de rango uno de `L3-P2`, determinar el supremo del **exceso aditivo** del algoritmo voraz de un paso sobre el diseño óptimo de $k$ consultas para un presupuesto $k$ y una cota de coherencia mutua $\mu$ fijos (`L3-C12`).
- **Por qué importa:** Ambos cierran las piezas pendientes de los dos modelos exactos de L3 en teoría de operadores y recuperación óptima en espacios de Hilbert (interés principalmente matemático puro; E1 hacia ML profundo por ausencia de ruido y no linealidad).
- **Qué lo destrabaría:** Para `L3-C19`, control óptimo en dimensión finita con restricción puntual de velocidad (principio del máximo de Pontryagin); para `L3-C12`, reducción a matrices de Gram extremales con coherencia $\mu$ acotada y cotejo con `Davis–Kahan–Weinberger (1982)` en `L3-P1`.

## Problema 11. Objeto funcional del borde de estabilidad, suficiencia en GD (`L4-P3`) y medidas cuantitativas de laxitud composicional (`L2-P3`, `L4-C64`)

- **Origen:** `L4-C43`, `L4-C44`, `L4-C64`, `L4-C65`, `L2-C53`, `L2-C57`, `L2-C58`, `L2-R21`, `L2-R24`, `L5-C13`, `L5-C17`, `L5-C18`; `F4-L5.md` E9 y P5; filas `L4-P3`, `L2-P3`, `L4-P1-nucleo`.
- **Madurez:** M0–M1 (`L4-C43`, `L2-C57` en M1; `L2-C58`, Pregunta 3.A y defecto de composición en M0).
- **Enunciado:** (i) *(Pregunta 3.A y `L4-C43`)* Dado que `L4-C44` refuta que GD en el borde de estabilidad minimice la pérdida sobre la región linealmente estable y `L2-R21` acota `L4-C40` a parametrización fija, determinar qué objeto en el espacio de funciones describe el régimen de borde de estabilidad y si existe una constante universal $c \in (0, 1]$ tal que $\|f\|_{\mathcal{R},g} \le c(1/\eta - 1/2)$ con $\eta < 2$ baste para estabilidad lineal en GD de redes ReLU de dos capas (`L4-C43`); y (ii) *(Laxitud composicional, V4 P5)* formalizar una clase admisible de certificados laxos con decoraciones de baja dimensión (`L2-C58`) y precisar cómo componen verdades y priors para decidir si existe alguna desigualdad general de subaditividad del RLCT más allá del ejemplo escalar `L4-C64` (que sólo refuta la aditividad universal, sin probar subaditividad ni medir la distancia a la igualdad en redes eficaces).
- **Por qué importa:** Define qué sustituye tanto a la noción ingenua de «mínimo plano invariante» como a los certificados estrictamente composicionales refutados en el programa.
- **Qué lo destrabaría:** Para `L4-C43`, construir o acotar explícitamente los términos dependientes de los datos del Teorema 3 de Nacson et al.; para la laxitud composicional, definir cuantitativamente la cancelación de signos en capas entrenadas (`L2-C57`) y analizar el RLCT de composiciones con priors de producto estructurado.

## Problema 12. Sensibilidad a la ponderación en regímenes de norma divergente (`L2-P5.C` / `L2-C46`)

- **Origen:** `L2-C46`, `L2-R11`, `L5-C03`, `L5-C11`, `L5-C16`, `L5-C21`; `F3-consolidada.md` L2-P3/P4 y `F4-L5.md` P4; fila `L2-P5`.
- **Madurez:** M0–M1.
- **Enunciado:** Reformular la sensibilidad a la ponderación de muestras $S(x_0, y)$ cuando los parámetros divergen a infinito al tender la pérdida a cero —como ocurre en completamiento de matrices profundas bajo las hipótesis del Teorema 1 y Corolario 1 de `RazinCohen20` (incluido el signo del determinante inicial) o en clasificación lineal separable con pérdida exponencial (`Xu21`, Prop. 1, donde converge únicamente la dirección normalizada)— mediante observables sobre direcciones normalizadas, trayectorias a tiempo finito o factores con interpolante finito.
- **Por qué importa:** Sin esta reformulación, el criterio $S$ de `L2-P5` no es aplicable a los ejemplos paradigmáticos de sesgo implícito no normativo ni a clasificación con pérdida exponencial/logística.
- **Qué lo destrabaría:** Definir una métrica de sensibilidad sobre la esfera de direcciones normalizadas o a tiempo de parada $T(\varepsilon)$ acoplado al nivel de pérdida, y comprobar si la no involutividad gobierna allí el desacuerdo entre pesos.

---

### Cuestiones cerradas o retiradas de la lista de problemas abiertos (trazabilidad)

| Cuestión anterior | Estado al cierre de Fase IV | Respaldo |
|---|---|---|
| Recíproca local de involutividad con Gram correlacionado (`L1-P3` / `L1-R25`) | **Cerrada (M3)** en un abierto $U$ sobre todas las inicializaciones con $n$ pesos separadores e inmersión | `L5-C04`; `F4-L5.md` E3 y `F4-L5-r1.md` E3 |
| Desviación cuantitativa del descenso espejo por tensor de Codazzi (`L4-C35`, Conjetura 2.A) | **Cerrada (M3)** por doble integración radial con pequeñez $b \le (2\Lambda)^{-1}$ y $\ell < \infty$ cuando $\delta > 0$ | `L3-R11`, `L5-C08`; `F4-L5.md` P3 |
| Cuestión EDP local integrada en dimensión $n = 2$ de `L2-C36` (Conjetura P1.A) | **Retirada (refutada en todo $n \ge 2$)** por testigo escalar en $n \ge 3$ y modos angulares $h_1 = \cos(2\theta), h_2 = \sin(2\theta)$ en disco de $\mathbb{R}^2$ fuera del origen | `L5-C05`; `F4-L5.md` E4 y `F4-L5-r1.md` E4. *(El problema escalar distinto de una sola función $h$ en un dominio acotado de $\mathbb{R}^2$ con $\Delta^2 h = 0$ y $\Delta^2(h^2) = 0$ no pertenece a `L2-C36`.)* |
| Recíproca estadística global de `L2-C35` (`L2-C36`, parte estadística) | **Cerrada (M3)** para todo $n \ge 1$ sin hipótesis armónica/cuadrática ni conexión de $U$ | `L5-C06`; `F4-L5.md` P3 |
