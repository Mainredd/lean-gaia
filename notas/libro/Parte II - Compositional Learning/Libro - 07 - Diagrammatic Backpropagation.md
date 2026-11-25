---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Diagrammatic Backpropagation"
parte: "II — Compositional Learning"
paginas: "69–77"
estado: "extracción asistida; sin revisión del tesista"
---

# Diagrammatic Backpropagation

> Fuente: Mahadevan, *Categories for AGI*, pp. 69–77. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Diagrammatic Backpropagation (DB) incorpora a una pérdida ordinaria residuos de ecuaciones entre caminos declarados.
El método usa un diagrama finito para indexar restricciones y diferenciación automática ordinaria para optimizar la pérdida resultante.
Presenta cinco algoritmos y separa la compatibilidad observada de las propiedades universales y del *horn filling* literal.

## Estructura

- Presentación e *Introduction* (p. 69).
- *Minimizing Diagrammatic Curvature Energy* (pp. 69–75): algoritmo 1 (p. 70), Fig. 12 (p. 71), algoritmos 2 y 3 (pp. 72–73), algoritmo 4 (pp. 73–74), algoritmo 5 (pp. 74–75).
- *Summary* y *Suggested Reading* (p. 75). La p. 76 está en blanco; la p. 77 es la portada de la Parte III.

## Definiciones

**(sin número, p. 69) — Diagrammatic Backpropagation y diagrammatic curvature energy.** A la pérdida de tarea $L(f_\theta(x),y)$ se agregan penalidades que comparan realizaciones aprendidas de caminos que deben coincidir. La suma de las penalidades elegidas se denomina *diagrammatic curvature energy*. Por ejemplo, para $A\xrightarrow f B\xrightarrow g C$ y $A\xrightarrow h C$ se penaliza el desacuerdo $h$ frente a $g\circ f$. El método presupone que se suministran objetos, morfismos y ecuaciones entre caminos (pp. 69–70).

**(sin número, pp. 69–70) — Nerve.** La construcción $N(\mathcal C)$ envía una categoría $\mathcal C$ a un *simplicial set*: objetos en grado $0$, flechas en grado $1$, y cadenas composables con sus compuestas en grados superiores. DB usa un diagrama o esqueleto simplicial finito como índice de restricciones.

## Construcciones y ejemplos clave

- **Triangles (p. 70).** Mapas lineales $f:A\to B$, $g:B\to C$, $h:A\to C$, con ecuación declarada $h=g\circ f$. Se agrega a la pérdida la discrepancia cuadrática en los estados de prueba.
- **Algoritmo 1 — Simplicial Message Passing in DB (p. 70).** Entrada $\mathcal D=(V,E)$, $x_i^{(0)}\in\mathbb R^d$, $M_{ij}\in\mathbb R^{d\times d}$, identificadores $r_{ij}$, rasgos residuales $\rho_{ij}$ y $T$ pasos. En $t=0,\ldots,T-1$, para cada arista entrante $(i\leftarrow j)$ se calcula $z\leftarrow M_{ij}x_j^{(t)}$, luego $z\leftarrow z/(\|z\|_2+\varepsilon)$ y $u\leftarrow\phi(z,r_{ij},\rho_{ij})$; el ejemplo de $\phi$ es $\tanh(W_e[z;\rho]+b_e)+\operatorname{Emb}(r)$. Se acumula $u$ en $m_i$, se divide por $\max(1,|\{j:(i\leftarrow j)\in E\}|)$ y se aplica $x_i^{(t+1)}\leftarrow\operatorname{GRUCell}(x_i^{(t)},m_i)$. Salida: $x_i^{(T)}$.
- **Fig. 12 (p. 71).** (a) Triángulo de *Triangles* y cuadrado $U\xrightarrow a V\xrightarrow b W$ frente a $U\xrightarrow c X\xrightarrow d W$. (b) Mensajes entrantes $j,k\to i$ agregados para el update recurrente. (c) $r_\triangle=h(x_A)-(g\circ f)(x_A)$ y $E_\triangle=\|r_\triangle\|^2$; se compara sobre la sonda $x_A$. (d) Las salidas de ambos caminos del cuadrado se dibujan separadas, con margen rotulado $\|(b\circ a)-(d\circ c)\|\ge m$. (e) Estado de comparación $L$ con $\pi_A:L\to A$, $\pi_B:L\to B$, $\pi_C:L\to C$; las flechas punteadas del triángulo son $A\to B$, $A\to C$, $B\to C$. La figura distingue compatibilidad de factorización universal.
- **Algoritmo 2 — Learned Compositional Energy (p. 72).** Para $\operatorname{ET}_\theta=\text{edge\_transform}_\theta$, acumula $\|z_h-z_{gf}\|_2^2$ sobre triángulos de $\mathcal T$, donde
  $$z_h=\operatorname{ET}_\theta(M_h,r_h,x_A),\qquad z_{gf}=\operatorname{ET}_\theta(M_g,r_g,\operatorname{ET}_\theta(M_f,r_f,x_A)).$$
  En los cuadrados de $\mathcal S$ acumula $\|z_{ba}-z_{dc}\|_2^2$, con
  $$z_{ba}=\operatorname{ET}_\theta(M_b,r_b,\operatorname{ET}_\theta(M_a,r_a,x_U)),\qquad z_{dc}=\operatorname{ET}_\theta(M_d,r_d,\operatorname{ET}_\theta(M_c,r_c,x_U)).$$
  Retorna $E_\theta(\mathcal D)=E_\triangle+E_\square$.
- **Algoritmo 3 — Raw Energy Vector (pp. 72–73).** Sin parámetros de *message passing*, $E_\triangle^{\mathrm{raw}}$ acumula $\|M_hx_A-(M_gM_f)x_A\|_2^2$ y $E_\square^{\mathrm{raw}}$ acumula $\|M_bM_a-M_dM_c\|_F^2$. Retorna los dos acumulados divididos por $\max(1,|\mathcal T|)$ y $\max(1,|\mathcal S|)$, respectivamente.
- **Algoritmo 4 — DB Training Loop (pp. 73–74).** En cada minibatch calcula ambas energías y clasifica con $\hat y=\operatorname{Head}_\psi(E^{\mathrm{raw}})$, un MLP sobre el vector crudo. A $\operatorname{CE}(\hat y,y)$ suma $\lambda_gE_\theta$ para $y=1$, o $\lambda_{\mathrm{contr}}\max(0,m-E_\theta)^2$ para negativos; $\lambda_g=\lambda_{\mathrm{geom}}\min(1,t/T_w)$. Actualiza $\theta,\psi$ con AdamW, *gradient clipping* y normalización de *edge transforms*.
- **Algoritmo 5 — Constraint Extraction from Diagram (pp. 74–75).** Recorre grafos con morfismos tipados, extrae $(f,g,h,A)$ cuando el camino largo comparte extremos con el atajo, y $(a,b,c,d,U)$ para pares de rutas de longitud dos con extremos comunes. Devuelve $(\mathcal T,\mathcal S)$, con regla de anclaje. Un compilador debe proveer las ecuaciones válidas, no solo los patrones.

## Afirmaciones programáticas y evidencia empírica

El *horn filling* y las construcciones universales son interpretaciones de diseño que necesitan testigos adicionales si se afirman literalmente (p. 69). El capítulo da el protocolo de *Triangles* pero no reporta métricas; remite a evaluaciones posteriores de Geometric Transformer sobre benchmarks composicionales específicos (pp. 69, 75).

## Cautelas del propio autor

- Los residuos no son un invariante general de curvatura. $E_\theta(\mathcal D)=0$ solo anula los residuos evaluados; no implica igualdad global sin sondas separadoras ni una propiedad universal sin existencia y unicidad de factorizaciones (pp. 69–72, 75).
- El margen contrastivo evita que los negativos declarados se confundan con los positivos; no realiza un colímite. La normalización no prueba estabilidad del sistema recurrente (pp. 70–71, 73).
- Si las etiquetas se obtienen corrompiendo los mismos residuos usados por el *raw-energy head*, este puede resolver el benchmark sin *message passing*. Debe reportarse como baseline o ablación, no como evidencia a favor del componente aprendido (p. 72).
- Detectar caminos paralelos no establece que deban ser iguales. Los experimentos anunciados no muestran una explicación general de los fallos de razonamiento de los LLM ni una superioridad general en modelado de lenguaje (pp. 69, 74–75).

## Referencias a trabajos previos

May (1992), pp. 69, 75; Fong, Spivak y Tuyéras (2019), p. 75, como punto de partida para la backpropagation funtorial revisada en [Libro - 06 - Categorical Deep Learning](Libro%20-%2006%20-%20Categorical%20Deep%20Learning.md); Hajij et al. (2025), p. 75. Mahadevan (2024a), *GAIA: Categorical Foundations of Generative AI*, pp. 69, 75; Mahadevan (2026f), *Learning in Infinitesimal Non-Compositional Sketches* (LINCS), p. 75: diagnóstico y reparación infinitesimal en lugar de error escalarizado.

## Observaciones de extracción

- El algoritmo 3 mide triángulos sobre $x_A$ pero cuadrados sobre matrices completas, no sobre $x_U$, a diferencia del algoritmo 2 (pp. 72–73). La Fig. 12(d) rotula un margen para la diferencia de caminos mientras dibuja salidas evaluadas; el algoritmo 4 usa el umbral sobre la energía aprendida $E_\theta$ (pp. 71, 74).
- La Fig. 12(b) abrevia la normalización con $1/|E_i|$; el algoritmo 1 explicita el máximo con $1$ (pp. 70–71).
