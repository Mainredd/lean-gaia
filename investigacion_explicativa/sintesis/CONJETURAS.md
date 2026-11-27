# Conjeturas — Fase V

Catálogo de conjeturas vivas al cierre de `prog-01`, separadas de los teoremas ya cerrados (`L5-C04`, `L5-C06`, `L3-R11`/`L4-C35`, `L2-R04`) y de las conjeturas ya refutadas (`L2-C44`, `L2-C45`, `L2-P5.A`/`L2-R26`, versión EDP local integrada de `L2-C36`, consignadas en `RESULTADOS_NEGATIVOS.md`). Cada entrada consigna su madurez M0–M2, evidencia trazable por familia de origen y criterio explícito de refutación.

## Conjetura 1. Expansión discreta uniforme del contraste normalizado entre pesos en GD ($n \ge 2$)

- **Origen:** `L3-R17`, `L3-R18`, `L5-C07`, `L5-C12`, `L5-C20`; `F4-L5.md` E6 y `F4-L5-r1.md` E6; fila `L3-P3`.
- **Madurez:** M1 (`L3-R17`; el cálculo linealizado `L3-R18` es M2).
- **Enunciado:** Sea $G : U \to \mathbb{R}^d$ de clase $C^3$, $H = Z \circ G : U \to \mathbb{R}^n$ con $n \ge 2$ y $J = DH(x_0)$ de filas ortonormales ($JJ^\top = I_n$), $y = H(x_0) + \varepsilon\eta$ con $\|\eta\|_1 \le 1$, $0 < c_i \le 1$ con $\max_i c_i = 1$, y paso $0 < h \le 2 - \sigma$ ($\sigma \in (0, 1)$ fijo). Para las iteraciones de lote completo $x_{k+1} = x_k + h\,DH(x_k)^\top C(y - H(x_k))$, existe un entorno de $\varepsilon = 0$ uniforme en $(C, h)$ donde los límites interpolantes $B_{C,h}$ y $B_{I,h}$ existen y satisfacen
  $$B_{C,h} - B_{I,h} = \varepsilon^2 DG(x_0) P \sum_{i,j=1}^n \eta_i \eta_j \big[A_{ij}(C, h) - A_{ij}(I, h)\big] DV_j(x_0) v_i + O_\sigma(|\varepsilon|^3), \qquad A_{ij}(C, h) = 1 - \frac{c_j}{c_i + c_j - h c_i c_j},$$
  con constante del resto independiente de $h$, $c_i$ y $\eta$ (y extensión análoga a Gram correlacionado $K_0 \succ 0$ en Línea A).
- **Evidencia a favor:** Suma geométrica exacta de la recurrencia linealizada (`L3-R18`, M2); límite continuo $h \downarrow 0$ concordante con `L1-R10`, `L3-R10` y `L5-C04` (M3); el coeficiente de paso efectivo $\frac{1-\alpha}{2-\alpha}$ en el caso $n = 1$ de `L5-C07` (M3, línea independiente de familia Gemini) reproduce la forma diagonal $A_{11} = 1 - \frac{1}{2-\alpha}$.
- **Evidencia en contra:** En `L5-C07` el resto depende del paso efectivo $\alpha = hc$ y no es uniforme al acercarse al borde de estabilidad $\alpha \to 2$; además, cuando $hc_i > 1$ los residuos oscilan en signo y cuando algún $c_j \downarrow 0$ la contracción en esa coordenada se vuelve arbitrariamente lenta, poniendo a prueba la uniformidad en $(C, h)$. En $n = 1$, la normalización $\max_i c_i = 1$ hace idénticamente nulo el contraste (`F4-L5.md` E6).
- **Qué la refutaría:** Un mapa $C^3$ con $JJ^\top = I_n$ ($n \ge 2$) en el que, para algún $h \in (0, 2 - \sigma)$ y pesos normalizados $C$, o bien el coeficiente cuadrático de $B_{C,h} - B_{I,h}$ difiera de la fórmula con $A_{ij}(C, h)$, o bien el radio de convergencia/constante del resto cúbico se degrade al hacer $c_j \downarrow 0$ con $\sigma > 0$ fijo.

## Conjetura 2. Separación de regímenes NTK frente a campo medio/$\mu$P mediante la no afinidad $N(R)$ (Conjetura P1.B)

- **Origen:** `L2-C31`, `L2-C33`, `L2-C37`, `L2-C38`, `L2-C72`, `L5-C06`, `L5-C14`, `L5-C18`, `L5-C20`; `F4-L5.md` E10 y `F4-L5-r1.md` E10; fila `L2-P1`.
- **Madurez:** M1 (`L2-C37`; predicción de pendiente `L2-C38` en M2).
- **Enunciado:** Para redes de dos capas entrenadas con pérdida cuadrática, optimizador GD/flujo gradiente y tiempo de parada $T$ fijados sobre ruido gaussiano aditivo en etiquetas: (a) en parametrización NTK, la no afinidad $N(R)$ de la curva de respuesta al ruido tiende a $0$ cuando el ancho $m \to \infty$ (y la pendiente converge a $V$ calculado sin etiquetas con el núcleo tangente empírico, `L2-C38`); (b) en parametrización de campo medio/$\mu$P cerca del umbral muestral de tareas de índice único con exponente de información $k^* \ge 2$, $N(R)$ permanece acotada inferiormente por una constante positiva al crecer $m$.
- **Evidencia a favor:** En el régimen lineal exacto / núcleo tangente constante con pérdida cuadrática, optimizador y parada fijados, $N(R) \equiv 0$ (`L2-C30`, `L2-C31`, M3), y la recíproca global `L5-C06` (M3) demuestra que afinidad sobre una clase rica de objetivos obliga a que el predictor sea afín en etiquetas para $P$-casi todo $x$. La aproximación NTK a ancho finito (`L2-C14`) da control $O(m^{-1/2})$ a etiquetas acotadas.
- **Evidencia en contra:** Como señaló `F4-L5.md` E10, `L5-C06` cuantifica sobre una clase rica de verdades $\mathcal{T}$ y caracteriza afinidad en etiquetas, no directamente aprendizaje de rasgos: reglas no afines sobre rasgos fijos (umbralización `L2-C33`) producen $N(R) > 0$, optimizadores no lineales como SignGD (`L2-C72`, 1 paso y objetivo cero) dan $R(t)$ constante pese a no ser afines, y evaluar una única función objetivo $f^*$ no ensaya el cuantificador universal de `L5-C06`. Además, las etiquetas gaussianas tienen norma no acotada, dificultando el paso uniforme en `L2-C37`(a).
- **Qué la refutaría:** (a) Exhibir un escenario NTK donde el error de linealización en las colas gaussianas impida $N(R) \to 0$ cuando $m \to \infty$; o (b) observar empíricamente que redes en $\mu$P que aprenden genuinamente rasgos sobre índice único ($k^* = 2, 3$) presentan $N(R) \approx 0$ indistinguible del ruido de Monte Carlo, o indistinguible de modelos no lineales de rasgo fijo.

## Conjetura 3. Exponente efectivo de la difusión de SGD frente al RLCT bayesiano (Conjetura 1.B)

- **Origen:** `L4-C07`, `L4-C08`, `L4-C25`, `L4-C28`, `L5-C13`, `L5-C14`, `L5-C17`, `L5-C20`; `F4-L5.md` P2; fila `L4-P1-cota`.
- **Madurez:** M1 (`L4-C25`).
- **Enunciado:** Sea $W \subset \mathbb{R}^d$ una bola cerrada, $L \ge 0$ analítica en un entorno de $W$, no idénticamente nula, con $W_0 = \{L = 0\} \neq \varnothing$ en el interior de $W$, y $\Sigma : W \to \mathbb{R}^{d \times d}$ suave, simétrica, con $\Sigma \succeq \sigma_0 I$ ($\sigma_0 > 0$). Para la difusión reflejada $d\theta_t = -\nabla L(\theta_t)\,dt + \sqrt{2\eta}\,\Sigma(\theta_t)^{1/2}\,dB_t$ con medida estacionaria única $\mu_\eta$, defínase $\lambda'(\Sigma) := \lim_{t \downarrow 0}\lim_{\eta \downarrow 0} \frac{\log \mu_\eta(\{L < t\eta\})}{\log t}$. Se conjetura que (i) $\lambda'(I) = \lambda$ (el RLCT de $L$), y (ii) existe algún $L$ con $W_0$ singular tal que $\lambda'(\sigma_0^2 I + \nabla^2 L) \neq \lambda$.
- **Evidencia a favor:** Cuando $\Sigma = I$, la medida estacionaria es la distribución de Gibbs $\propto e^{-L/\eta}$ en $W$, cuyo volumen de subniveles pequeños está gobernado por el polo principal de la función zeta de Watanabe (`L4-C16`, `L4-C22`). Para ruido anisotrópico dependiente del estado (como el ruido de minilote de SGD), la medida estacionaria deja de ser Gibbs y pondera direcciones degeneradas y no degeneradas de forma desigual.
- **Evidencia en contra:** No existe todavía ningún cálculo explícito de $\lambda'(\Sigma)$ para una difusión anisotrópica en un mínimo singular; además, la aproximación de difusión con $\Sigma \succeq \sigma_0 I$ excluye el ruido degenerado real de SGD en interpolación exacta ($L = 0 \implies \Sigma_{\mathrm{SGD}} = 0$).
- **Qué la refutaría:** Demostrar que la parte (i) falla por el orden de los límites $(\eta \downarrow 0, t \downarrow 0)$, o probar que toda difusión suave con $\Sigma \succeq \sigma_0 I$ (en particular $\Sigma = \sigma_0^2 I + \nabla^2 L$) conserva el mismo exponente principal $\lambda'(\Sigma) = \lambda$ que el RLCT bayesiano.

## Conjetura 4. Conectividad lineal de modos desde escala chica y barrera positiva en ancho $m = r + 1$ (Conjetura 4.A)

- **Origen:** `L4-C47`, `L4-C52`, `L4-C53`, `L4-C54`, `L4-C55`, `L4-C71`, `L5-C09`, `L5-C13`, `L5-C14`, `L5-C20`; `F4-L5.md` E7 y `F4-L5-r1.md` E7; fila `L4-P4`.
- **Madurez:** M1 (`L4-C53`).
- **Enunciado:** Para redes de dos capas $f(x) = \sum_{i=1}^m a_i \sigma(w_i \cdot x)$ con $\sigma$ analítica no polinomial y función objetivo realizable de ancho mínimo $r < m$, la barrera lineal mínima módulo permutaciones entre los **límites del flujo gradiente** ($t \to \infty$) desde dos inicializaciones independientes de escala chica: (i) tiende a $0$ en probabilidad cuando $m \to \infty$ con $r$ fijo; y (ii) es estrictamente positiva con probabilidad positiva cuando $m = r + 1$, pese a que la fibra óptima ya sea topológicamente conexa.
- **Evidencia a favor:** En el modelo lineal/gaussiano de dos capas $\langle a, b \rangle x$, `L4-C54` y `L4-C55` (M3) prueban la convergencia casi segura de la barrera a $0$ módulo permutaciones con signo cuando $h \to \infty$ (frente a $c^2/4$ sin permutaciones). En el régimen de tiempo fijo $T$ y paso pequeño con SGD, `Ferbach24` (Teos. 3.1 y 5.2) establece el mecanismo de transporte óptimo en redes anchas. Para $m = r + 1$, `L4-C47` (Şimşek et al.) da conectividad topológica por caminos no lineales.
- **Evidencia en contra:** `Ferbach24` no cubre límites $t \to \infty$ desde escala chica ni la barrera en $m = r + 1$ (`F4-L5.md` E7). El comportamiento de alineación temprana invocado (`L4-C71`) permanece en M0 sin demostración ni fuente primaria leída en el programa.
- **Qué la refutaría:** Probar que en $m = r + 1$ toda pareja de límites del flujo desde escala chica queda en un mismo sector convexo módulo permutaciones (barrera $0$ c.s.), o exhibir una activación analítica no polinomial donde los límites del flujo desde escala chica mantengan barrera positiva acotada inferiormente al crecer $m \to \infty$.

## Conjetura 5. Colapso de escalado y acoplamiento frecuencia–dificultad en paridades dispersas (Conjeturas P4.A y P4.B)

- **Origen:** `L2-C60`, `L2-C61`, `L2-C62`, `L2-C63`, `L2-C64`, `L2-C65`, `L2-C70`, `L5-C11`, `L5-C14`, `L5-C20`; fila `L2-P4`.
- **Madurez:** M2 (`L2-C64`, `L2-C65`, condicionales a la hipótesis de trabajo `L2-C63` de madurez M1).
- **Enunciado:** Bajo la Hipótesis P4.H (`L2-C63`, umbrales muestrales $\tau_k(d) \asymp d^{\max(\ell_k/2, 1)}$ salvo factores $(\log d)^q$ e independencia entre cuantos en *multitask sparse parity* multiépoca):
  - *P4.A (`L2-C64`):* con paridades de tamaño uniforme $\ell$, la ley de escala conserva exponente $\alpha/(\alpha + 1)$ a $d$ fijo y colapsa contra $D / d^{\max(\ell/2, 1)}$ salvo el factor $C(\log d)^{q\alpha/(\alpha+1)}$.
  - *P4.B (`L2-C65`):* si $\ell_k = 2\lceil \gamma \log_d k \rceil$ (truncado a $\ell_k \le d$), en la ventana de datos $D$ donde $K_+ \ge 1$ y $2K_- \le k_{\max}(d)$, el exponente efectivo de datos vale $\alpha/(\alpha + 1 + \gamma)$, midiendo directamente el acoplamiento frecuencia–dificultad.
- **Evidencia a favor:** `L2-C61` (M3) prueba exactamente las fórmulas de desplazamiento de exponente bajo umbrales deterministas $\tau_k \propto k^\beta$; `L2-C62` (Abbe et al.) respalda el escalado por complejidad de salto («leap») en datos gaussianos para el Algoritmo 1.
- **Evidencia en contra:** La hipótesis `L2-C63` (M1) asume independencia entre cuantos y cotas bilaterales aún no probadas para SGD multiépoca; además `L2-C70` (M1) muestra que cualquier estructura en escalera entre cuantos rompe la independencia y invalida la aplicación directa de `L2-C61`, y el límite conjunto en $(d, D)$ sigue pendiente.
- **Qué la refutaría:** Un experimento o demostración en *multitask sparse parity* donde la interacción entre cuantos aprendidos reduzca los umbrales subsiguientes (efecto escalera) y desplace el exponente medido fuera de $\alpha/(\alpha + 1 + \gamma)$, o donde la cota inferior muestral multiépoca sea estrictamente menor que $d^{\max(\ell_k/2, 1)}$.

## Conjetura 6. Suficiencia de la norma de estabilidad para GD en redes ReLU de dos capas (Conjetura 3.B)

- **Origen:** `L4-C37`, `L4-C38`, `L4-C43`, `L4-C68`, `L5-C13`, `L5-C14`; `F2-L4-cierre.md` E4; fila `L4-P3`.
- **Madurez:** M1 (`L4-C43`).
- **Enunciado:** Para redes ReLU de una capa oculta e interpoladores de $n$ puntos cuyos nudos no coinciden con los datos de entrenamiento, existe una constante universal $c \in (0, 1]$ (independiente de $n$) tal que, para todo paso $0 < \eta < 2$, todo interpolador con $\|f\|_{\mathcal{R}, g} \le c(\frac{1}{\eta} - \frac{1}{2})$ admite un representante linealmente estable para GD con paso $\eta$ ($\lambda_{\max}(\nabla^2 L(\theta^*)) \le 2/\eta$, `L4-C68`), prescindiendo de los términos adicionales dependientes de los datos del Teorema 3 de Nacson et al. (`L4-C38`).
- **Evidencia a favor:** El Teorema 1 de Nacson et al. (`L4-C38`) establece $\|f\|_{\mathcal{R},g} \le \frac{1}{\eta} - \frac{1}{2}$ como condición necesaria para SGD (y la versión $\eta < 2$ con término $-1/2$ incorpora la corrección de `F2-L4-cierre.md` E4 que evitó el contraejemplo trivial $f \equiv 0$ en $\eta = 3$).
- **Evidencia en contra:** Los términos dependientes de los datos en el Teorema 3 de Nacson et al. no han sido controlados uniformemente en $n$; además, `L4-C44` (M3) muestra que la estabilidad lineal no determina por sí sola la convergencia ni la selección de mínimos.
- **Qué la refutaría:** Una familia de conjuntos de $n$ datos y pasos $\eta \in (0, 2)$ con interpoladores $f_n$ sin nudos en los datos tales que $\|f_n\|_{\mathcal{R}, g} / (\frac{1}{\eta} - \frac{1}{2}) \to 0$ pero cuya agudeza de fibra satisfaga $s(f_n) > 2/\eta$.

## Conjetura 7. Refinamiento local del apartamiento al descenso espejo para datos fijos (`L2-R23`)

- **Origen:** `L2-R23`, `L3-R11`, `L4-C35`, `L5-C04`, `L5-C08`; filas `L4-P2` y `L2-P5`.
- **Madurez:** M1 (`L2-R23`).
- **Enunciado:** Para una parametrización suave cuadrada ($D = d$) y un diseño de datos fijo $Z$, la medida pertinente del apartamiento del límite del flujo gradiente respecto de un selector variacional sobre la fibra $\{Zw = Y\}$ no es el tensor de Codazzi completo $T$ (que controla todas las pérdidas simultáneamente, `L3-R11`/`L4-C35`), sino la parte transversal de los corchetes de los campos de datos $P[V_i, V_j]$, produciendo un apartamiento de orden $O(\ell^2)$ cuando la longitud de trayectoria $\ell$ es pequeña.
- **Evidencia a favor:** En régimen local de etiquetas pequeñas ($\varepsilon \to 0$, donde $\ell = O(|\varepsilon|)$), `L1-R10`, `L3-R10` y `L5-C04` (M3) muestran exactamente que la sensibilidad entre pesos es $O(\varepsilon^2) = O(\ell^2)$ y depende únicamente de $DG(x_0) P[V_k, V_j](x_0)$; asimismo `L2-R22` (M3 bajo factibilidad $y \in \operatorname{im} Z$) exhibe una parametrización con Codazzi no nulo que sí es proyección de Bregman para datos fijos en $\operatorname{span}(e_1, e_2)$.
- **Evidencia en contra:** La conjetura pide una cota **global a datos fijos** frente a un potencial fijo (y no sólo el contraste entre dos pesos a $\varepsilon$ chico), lo cual choca con los órdenes superiores ($\varepsilon^4$ en `F4-L5.md` E3 cuando $\ker DG \neq \{0\}$) y exige elegir el potencial de referencia.
- **Qué la refutaría:** Una familia de modelos $D = d$ con diseño fijo $Z$ donde la norma de la parte transversal $P[V_i, V_j]$ sea $O(\delta)$ pero la distancia a toda proyección de Bregman sobre la fibra escale linealmente en $\delta\ell$ (y no en $\delta\ell^2$) a $\ell$ chico.

## Conjetura 8. Crecimiento con la profundidad de las razones de cancelación en redes ReLU entrenadas (Conjeturas P3.A y P3.B)

- **Origen:** `L2-C50`–`C53`, `L2-C57`, `L2-C58`, `L5-C14`, `L5-C21`; fila `L2-P3`.
- **Madurez:** M1 (`L2-C57`) / M0 (`L2-C58`, aún requiere formalizar la clase de reglas admisibles).
- **Enunciado:** (a) *P3.A (`L2-C57`):* en redes ReLU entrenadas con GD/SGD sobre tareas estándar, tanto la razón de cancelación de escala (eliminable por simetrías de interfaz) como la razón de cancelación residual por signos (no eliminable por simetrías de interfaz, `L2-C53`) crecen con la profundidad; (b) *P3.B (`L2-C58`, imprecisa):* toda regla composicional sólida con decoraciones por interfaz de dimensión $o(h)$ exhibe una razón de sobreestimación no acotada al crecer la profundidad.
- **Evidencia a favor:** En el peor caso construido en `L2-C50`–`C53` (M3), la sobreestimación de certificados por capas es exponencial en la profundidad y las cancelaciones de signo sobreviven al ínfimo sobre la órbita de reescalamiento.
- **Evidencia en contra:** No existe evidencia empírica registrada en el programa sobre cómo evolucionan las cancelaciones de signo durante el entrenamiento real con SGD, ni definición cerrada de «regla composicional admisible» para `L2-C58`.
- **Qué la refutaría:** Medir en redes ReLU profundas entrenadas que la razón de cancelación residual permanece acotada uniformemente con la profundidad (para `L2-C57`), o construir un certificado laxo con decoraciones $o(h)$ que acote estrechamente $\operatorname{Lip}(f_W)$ con razón acotada en profundidad (para `L2-C58`).

## Conjetura 9. Extremos abiertos en modelos lineales exactos: velocidad intermedia (`L3-C19`) y exceso aditivo voraz (`L3-C12`)

- **Origen:** `L3-C07`, `L3-C12`, `L3-C17`, `L3-C19`, `L3-R02`, `L5-C12`, `L5-C14`; filas `L3-P1` y `L3-P2`.
- **Madurez:** M1 (`L3-C19`, `L3-C12`).
- **Enunciado:** (i) En `L3-P1`, con al menos dos tasas espectrales interiores activas y velocidad máxima intermedia $0 < L < L_*$, existe una caracterización cerrada del supremo de la predicción compatible sobre trayectorias con velocidad acotada por $L$ (`L3-C19`); (ii) en `L3-P2`, existe una envolvente exacta del supremo del exceso aditivo de la regla secuencial de un paso sobre el óptimo de $k$ consultas en función de $(k, \mu)$ (`L3-C12`).
- **Evidencia a favor:** En los extremos $L = 0$ y $L \ge L_*$, `L3-C07` y `L3-C17`/`L3-R02` (M3) dan fórmulas cerradas exactas; en diccionarios ortonormales ($\mu = 0$), `L3-C20` (M3) da exceso cero, y para $n = 3, k = 2$, `L3-C11` (M3) exhibe un exceso positivo explícito.
- **Evidencia en contra:** No se ha demostrado ninguna fórmula cerrada ni conjetura paramétrica explícita en ninguno de los dos casos, y el cotejo con literatura de control óptimo y garantías voraces bajo coherencia (`Herzet 2012`, `Davis–Kahan–Weinberger 1982`) permanece parcial.
- **Qué la refutaría:** Mostrar que el supremo en `L3-C19` depende no trivialmente de toda la geometría del espectro más allá de un reducido conjunto de parámetros, o que en `L3-C12` el exceso aditivo alcanza su máximo trivial $1 - O(1/k)$ ya para coherencias $\mu$ pequeñas.

---

### Reconciliación con conjeturas de Fases II–III que dejaron de serlo

- **Promovidas a teoremas M3:** `L1-R25` / `L1-P3` (cerrada en un abierto $U$ con inmersión y pesos separadores por `L5-C04`), `L2-C43` (probada en `L2-R04`, `L1-R11`, `L4-R08`), `L2-P5.B` / `L2-R27` (cerrada en `L1-R10`, `L3-R10` y generalizada a $K_0 \succ 0$ en `L5-C04`), `L4-R13` en su parte local (cerrada por $\Pi_{\mathrm{obl}} DG = DG P$ en `L5-C04`), `L4-C35` / Conjetura 2.A (cerrada por `L3-R11` y confirmada en `L5-C08`), y la parte estadística global de `L2-C36` (cerrada para todo $n \ge 1$ por `L5-C06`).
- **Refutadas (ver `RESULTADOS_NEGATIVOS.md`):** `L2-C44`, `L2-C45`, `L2-P5.A` (`L2-R26` en su enunciado original), y la versión EDP local integrada de `L2-C36` para todo $n \ge 2$ (`L5-C05`, `F4-L5.md` E4).
- **Mal planteada en su instancia principal (ver `PROBLEMAS_ABIERTOS.md`, Problema 12):** `L2-P5.C` (`L2-C46`) aplicada a `RazinCohen20`, donde la norma diverge al infinito al tender la pérdida a cero (`F3-consolidada.md` L2-P3).
