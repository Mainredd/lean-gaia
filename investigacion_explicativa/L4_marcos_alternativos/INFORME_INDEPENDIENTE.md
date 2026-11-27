# L4 — Informe independiente (Fase II)

- Rol: L4 — Marcos matemáticos alternativos
- Agente / modelo / esfuerzo: Claude Code / Claude Opus 5.5 (`claude-opus-5-5`) / high
- Commit base: `43d89e211bf16d66c8bcf62c95a628a05dbea226`
- Registro: claims en `CLAIMS.toml` (L4-C01, …), referencias en `REFERENCIAS.toml` (vista: `FUENTES.md`), avance en `CHECKPOINT.toml`.

Convenciones. Las etiquetas siguen `../PROTOCOLO.md`: cada afirmación sustantiva
lleva `[ETIQUETA · L4-Cnn]`. Las citas van por clave de `REFERENCIAS.toml`
entre corchetes, p. ej. `[watanabe2012wbic]`. «Verificada» quiere decir que se
leyó el PDF de arXiv o el archivo de `fuentes/` y se anotó la ubicación. Ninguna
afirmación de originalidad se apoya en no haber encontrado antecedentes. Este
informe no contiene cálculos numéricos: todo lo que se afirma como resultado
propio se demuestra a mano en el texto.

## Resumen

<!-- Se completa en B5. -->

## Mapa del terreno

### M0. Qué se toma por «explicación» en este informe

La pregunta de partida 1 (modelización frente a explicación) admite muchas
respuestas filosóficas. Para que la evaluación de las propuestas sea comparable
fijo un criterio operativo, que es una decisión de trabajo y no un resultado.

[HIPÓTESIS-DE-TRABAJO · L4-C01] Un marco matemático *explica* un fenómeno de
aprendizaje cuando provee (E1) un invariante $I$ definido a partir de la
arquitectura/parametrización, el algoritmo y la distribución de datos; (E2) un
teorema que liga $I$ con un observable (error de generalización, convergencia,
solución elegida, tiempo); (E3) una predicción contrafáctica: si se cambia $I$ de
tal modo, el observable cambia de tal otro; y (E4) invariancia de $I$ frente a
cambios de descripción que no cambian el observable (por ejemplo, una
reparametrización que no cambia la función implementada ni la dinámica en el
espacio de funciones). Un marco que sólo reescribe el sistema en otro lenguaje,
sin (E2) y (E3), es una modelización.

El requisito (E4) no es decorativo. Dinh, Pascanu, Bengio y Bengio muestran que
para redes ReLU de una capa oculta la transformación $T_\alpha:(\theta_1,\theta_2)\mapsto(\alpha\theta_1,\alpha^{-1}\theta_2)$
no cambia la función y vuelve arbitrariamente grande la norma espectral del
hessiano en un mínimo [ESTABLECIDO · L4-C02] [dinh2017sharp]. Por lo tanto la
«agudeza» medida por el hessiano no satisface (E4) y no puede ser, sin más, el
invariante de una explicación de la generalización. Este hecho reaparece en P1 y
P3.

### M1. Fenómenos que piden explicación

Se listan sólo fenómenos con un enunciado matemático preciso en la literatura
leída; la lista no es exhaustiva.

- **F1. Generalización con sobreparametrización e interpolación (doble descenso).**
  La curva de riesgo en función de la capacidad tiene un pico en el umbral de
  interpolación y vuelve a bajar después [belkin2018reconciling]. En el modelo
  lineal isótropo con estimador de mínima norma, con $p/n\to\gamma$, el riesgo
  límite es $\sigma^2\gamma/(1-\gamma)$ para $\gamma<1$ y
  $r^2(1-1/\gamma)+\sigma^2/(\gamma-1)$ para $\gamma>1$
  [ESTABLECIDO · L4-C03] [hastie2019surprises]. El pico es aquí una
  consecuencia de la ley de Marchenko–Pastur cerca de su borde duro: es una
  explicación completa en el sentido de M0, pero sólo para modelos lineales en
  los parámetros.
- **F2. Sesgo implícito de la optimización.** Entre los infinitos interpoladores,
  el algoritmo elige uno determinado. Para la parametrización
  $\beta=u_+^{2}-u_-^{2}$ el flujo de gradiente desde escala $\alpha$ converge al
  minimizador de una «hiperentropía» $Q_\alpha$ sujeto a $X\beta=y$, que
  interpola entre la norma $\ell_2$ ($\alpha\to\infty$) y la $\ell_1$
  ($\alpha\to 0$) [ESTABLECIDO · L4-C04] [woodworth2020kernel].
- **F3. Éxito de la optimización no convexa.** En el límite de campo medio de
  redes de dos capas, el flujo de gradiente es un flujo de Wasserstein y, bajo
  homogeneidad y una condición de soporte en la inicialización, si converge lo
  hace a un minimizador global [ESTABLECIDO · L4-C05] [chizat2018global].
- **F4. Conectividad del paisaje.** Mínimos obtenidos por separado se conectan
  empíricamente por caminos de pérdida baja (curvas polinomiales, caminos
  elásticos) [garipov2018loss] [draxler2018essentially]. Para redes lineales cuyas
  capas ocultas son más anchas que $\min(n_1,n_K)$, todos los conjuntos de
  subnivel del riesgo cuadrático son conexos [ESTABLECIDO · L4-C12]
  [freeman2016topology]. Entezari et al. conjeturan, con apoyo empírico y un
  resultado para una capa oculta ancha en la inicialización, que módulo
  permutaciones de neuronas no hay barrera en la interpolación lineal entre
  soluciones de SGD [ESTABLECIDO · L4-C13] [entezari2021role] (lo establecido es
  que la conjetura fue formulada y apoyada así; la conjetura sigue abierta).
- **F5. Efecto del paso de aprendizaje.** El descenso por gradiente con paso
  $\eta$ suele operar en el «borde de estabilidad»: la agudeza sube hasta
  $\approx 2/\eta$ y se queda ahí [ESTABLECIDO · L4-C06] [cohen2021gradient].
  Hay un mecanismo propuesto de autoestabilización [damian2022selfstabilization]
  y, en la factorización escalar $\min\frac12(\mu-xy^\top)^2$, el descenso con
  paso $h$ grande (hasta $h\le\min\{4/(\|x_0\|^2+\|y_0\|^2+4\mu),\,1/(3\mu)\}$,
  para casi toda inicialización) converge a un mínimo global con
  $\|x\|^2+\|y\|^2\le 2/h$ [ESTABLECIDO · L4-C14] [wang2021large].
- **F6. Complejidad bayesiana de modelos singulares.** En modelos donde la
  información de Fisher degenera, la energía libre bayesiana es
  $F_n=nL_n(w_0)+\lambda\log n-(m-1)\log\log n+O_p(1)$, con $\lambda$ el umbral
  log-canónico real (RLCT) y $m$ su multiplicidad [ESTABLECIDO · L4-C07]
  [watanabe2012wbic], y el error de generalización bayesiano esperado es
  $\lambda/n+o(1/n)$ [ESTABLECIDO · L4-C08] [watanabe2010asymptotic].

### M2. Marcos considerados y decisión

| Marco | Estructuras | Fenómeno que toca | Decisión |
|---|---|---|---|
| Geometría algebraica real (teoría singular del aprendizaje) | ceros de la divergencia $K$, resolución de singularidades, función zeta $\int K^z\varphi$ | F6, F1 en versión bayesiana | **P1** |
| Geometría riemanniana/hessiana de la parametrización | métrica empujada $\partial G\,\partial G^\top$, potenciales de Legendre, divergencias de Bregman | F2 | **P2** |
| Sistemas dinámicos discretos | estabilidad lineal de puntos fijos de $\theta\mapsto\theta-\eta\nabla L$ | F5, F2 | **P3** |
| Topología (Morse, componentes conexas, cocientes por grupos) | conjuntos de subnivel, acción del grupo de simetrías de la parametrización | F4 | **P4** |
| Transporte óptimo / campo medio | flujos de Wasserstein en $\mathcal P(\Theta)$, convexidad en la estructura lineal | F3 | **P5** |
| Matrices aleatorias | ley de Marchenko–Pastur, resolventes | F1 | mapa (C03); no hay propuesta nueva propia |
| Teoría de la información | información mutua $I(S;W)$ | F1 | mapa; ver C09 |
| Geometría tropical | polinomios tropicales, regiones lineales | expresividad | abandonado (ver «Abandonado y negativo») |
| Dualidad convexa finita | programas cónicos equivalentes a redes ReLU de dos capas | F3 | absorbido en P5 |

Sobre teoría de la información: si la pérdida es $\sigma$-subgaussiana, el
error de generalización esperado está acotado por $\sqrt{2\sigma^2 I(S;W)/n}$
[ESTABLECIDO · L4-C09] [xu2017information]. Es un invariante (E1) con su
teorema (E2), pero la cota no distingue arquitecturas a menos que se calcule
$I(S;W)$ para cada algoritmo, y ese cálculo es el problema entero; no se
desarrolla acá.

### M3. Hilo común: la aplicación de realización

Las cinco propuestas resultaron ser estudios de un mismo objeto desde cinco
ángulos, y conviene decirlo de entrada. Sea $\Theta$ el espacio de parámetros,
$\mathcal F$ un espacio de funciones y $R:\Theta\to\mathcal F$ la *aplicación de
realización* (el parámetro $\theta$ va a la función que la red implementa).

[HIPÓTESIS-DE-TRABAJO · L4-C10] Una parte importante de lo que se sabe explicar
del aprendizaje profundo es geometría de $R$: sus fibras y el grupo de simetrías
que las recorre (P4), sus puntos singulares, donde $dR$ pierde rango (P1), la
métrica que induce en la imagen al empujar el flujo de gradiente (P2) y el
hessiano normal a las fibras, que gobierna la estabilidad del descenso discreto
(P3); el campo medio (P5) es la elección de un $\Theta$ en el que $R$ se vuelve
lineal. Cada propuesta estudia un invariante de $R$ y pregunta qué teorema lo
liga a un observable.

[INTUICIÓN · L4-C11] Las construcciones categóricas usuales para aprendices
(la categoría `Learn` y la construcción `Para` de Fong–Spivak–Tuyéras
[fong2017backprop], y la organización simplicial de módulos de GAIA, con
conjuntos simpliciales, llenado de cuernos, coálgebras y extensiones de Kan
[mahadevan2024gaia]) tratan el espacio de parámetros como un objeto y la
actualización como un morfismo, y en esa abstracción se olvidan justamente la
métrica, el rango de $dR$ y las singularidades de las fibras. No afirmo que una
categoría enriquecida no pueda registrar esa información; afirmo que en los
marcos leídos no está, y que es la que usan los resultados explicativos de este
informe. Es una respuesta parcial a la pregunta de partida 6.

### M4. Fuentes

Las fuentes primarias usadas están en `FUENTES.md`. Se leyeron los PDF de arXiv
de todas las referencias marcadas como verificadas; las que no se pudieron leer
completas (libros, artículos de revista sin versión abierta) van como
pendientes y en ningún caso sostienen solas un resultado de este informe.

## Propuestas

<!-- B2–B3. -->

## Evaluación de las propuestas

<!-- B4. -->

## Abandonado y negativo

<!-- B4. -->
