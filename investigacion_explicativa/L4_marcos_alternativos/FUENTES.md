# L4 — Fuentes

Vista legible de `REFERENCIAS.toml` (se regenera desde ese archivo). «Verificada» = se leyó la fuente primaria (PDF de arXiv o archivo de `fuentes/`) y se indica dónde.

## Verificadas

| Clave | Referencia (autores, título, año) | Ubicación (sección, teorema, página) | Identificador (arXiv, DOI o archivo) |
|---|---|---|---|
| `dinh2017sharp` | Dinh et al., *Sharp Minima Can Generalize For Deep Nets*, 2017 | §4: Definición 5 (transformación α-scale) y Teorema 4 (norma espectral del hessiano arbitrariamente grande) | arXiv:1703.04933 |
| `belkin2018reconciling` | Belkin et al., *Reconciling modern machine learning practice and the bias-variance trade-off*, 2018 | Resumen y Figura 1(b) (curva de doble descenso) | arXiv:1812.11118 |
| `hastie2019surprises` | Hastie et al., *Surprises in High-Dimensional Ridgeless Least Squares Interpolation*, 2019 | Teorema 1 y ecuación (8) (riesgo límite del estimador de mínima norma, caso isótropo) | arXiv:1903.08560 |
| `woodworth2020kernel` | Woodworth et al., *Kernel and Rich Regimes in Overparametrized Models*, 2020 | Teorema 1 (w0 = 1, minimizador de Q_α) y Teorema 2 (límite ℓ1 cuando α → 0) | arXiv:2002.09277 |
| `chizat2018global` | Chizat, Bach, *On the Global Convergence of Gradient Descent for Over-parameterized Models using Optimal Transport*, 2018 | Teorema 3.3 (convergencia global bajo las Hipótesis 3.2 y separación del soporte inicial) | arXiv:1805.09545 |
| `garipov2018loss` | Garipov et al., *Loss Surfaces, Mode Connectivity, and Fast Ensembling of DNNs*, 2018 | Resumen y Figura 1 (caminos poligonales y de Bézier de pérdida baja) | arXiv:1802.10026 |
| `draxler2018essentially` | Draxler et al., *Essentially No Barriers in Neural Network Energy Landscape*, 2018 | Resumen y §2 (caminos por Automated Nudged Elastic Band) | arXiv:1803.00885 |
| `freeman2016topology` | Freeman, Bruna, *Topology and Geometry of Half-Rectified Network Optimization*, 2016 | Proposición 2.2 (redes lineales: subniveles conexos si n_j > min(n_1, n_K)); Teorema 2.4 (caso ReLU) | arXiv:1611.01540 |
| `entezari2021role` | Entezari et al., *The Role of Permutation Invariance in Linear Mode Connectivity of Neural Networks*, 2021 | §1 (contribuciones) y §3 (conjetura principal y resultado teórico para una capa oculta ancha) | arXiv:2110.06296 |
| `cohen2021gradient` | Cohen et al., *Gradient Descent on Neural Networks Typically Occurs at the Edge of Stability*, 2021 | §1 y Figura 1 (afilamiento progresivo y agudeza que se estaciona en 2/η) | arXiv:2103.00065 |
| `damian2022selfstabilization` | Damian, Nichani, Lee, *Self-Stabilization: The Implicit Bias of Gradient Descent at the Edge of Stability*, 2022 | Resumen y Teorema 1 (dinámica predicha cerca del borde de estabilidad) | arXiv:2209.15594 |
| `wang2021large` | Wang et al., *Large Learning Rate Tames Homogeneity: Convergence and Balancing Effect*, 2021 | §3, problema (3); Teorema 3.1 (convergencia) y Teorema 3.2 (equilibrio: ‖x‖²+‖y‖² ≤ 2/h) | arXiv:2110.03677 |
| `watanabe2012wbic` | Watanabe, *A Widely Applicable Bayesian Information Criterion*, 2012 | Definición del RLCT y su multiplicidad, ecs. (18)–(19); Teorema 2 (desarrollo de la energía libre) | arXiv:1208.6338 |
| `watanabe2010asymptotic` | Watanabe, *Asymptotic Equivalence of Bayes Cross Validation and Widely Applicable Information Criterion in Singular Learning Theory*, 2010 | Definición de la función zeta y del RLCT, ecs. (89)–(91); ec. (99) (E[B_g] = λ/n + o(1/n) con β = 1); §7 (invariancia birracional) | arXiv:1004.2316 |
| `xu2017information` | Xu, Raginsky, *Information-theoretic analysis of generalization capability of learning algorithms*, 2017 | Teorema 1 (cota por información mutua, pérdida σ-subgaussiana) | arXiv:1705.07809 |
| `fong2017backprop` | Fong, Spivak, Tuyéras, *Backprop as Functor: A compositional perspective on supervised learning*, 2017 | Definición III.1 (categoría Para) y Teorema III.2 (funtor L_{ε,e}: Para → Learn) | arXiv:1711.10455 |
| `mahadevan2024gaia` | Mahadevan, *GAIA: Categorical Foundations of Generative AI*, 2024 | Resumen, p. 1 (organización simplicial de módulos, llenado de cuernos, coálgebras, extensiones de Kan) | arXiv:2402.18732; `fuentes/Mahadevan 2024 - GAIA (arXiv 2402.18732v1).pdf` |
| `lau2023local` | Lau et al., *The Local Learning Coefficient: A Singularity-Aware Complexity Measure*, 2023 | Definición 1 (LLC); Apéndice A (λ = inf de los RLCT locales sobre W0); Apéndice C (invariancia por difeomorfismo local); Apéndice I, Teorema 1 (fórmula de Aoyagi para redes lineales profundas) y Figura I.1 | arXiv:2308.12108 |
| `li2022implicit` | Li et al., *Implicit Bias of Gradient Descent on Reparametrized Models: On Equivalence to Mirror Descent*, 2022 | Definición 4.1 (parametrización conmutante); Teorema 3.9 (sesgo implícito del flujo espejo); Teorema 4.9 (conmutante ⇒ flujo espejo); Teorema 4.10, Conjetura 4.11, Corolarios 4.12 (UUᵀ) y 4.13; §4.1 (caso cuadrático) | arXiv:2207.04036 |
| `gunasekar2018characterizing` | Gunasekar et al., *Characterizing Implicit Bias in Terms of Optimization Geometry*, 2018 | Teorema 1 (el límite del descenso espejo que interpola minimiza D_ψ(w, w(0))) | arXiv:1802.08246 |
| `amid2020reparameterizing` | Amid, Warmuth, *Reparameterizing Mirror Descent as Gradient Descent*, 2020 | §3, Teorema 2 (condición H_F⁻¹ = J_q H_G⁻¹ J_qᵀ) y Ejemplos 2–5 (EGU como GD con q(u) = u²/4) | arXiv:2002.10487 |
| `du2018algorithmic` | Du, Hu, Lee, *Algorithmic Regularization in Learning Deep Homogeneous Models: Layers are Automatically Balanced*, 2018 | Teorema 2.1 (conservación de ‖W^(h)[i,:]‖² − ‖W^(h+1)[:,i]‖² bajo flujo de gradiente) y Teorema 2.2 (caso lineal) | arXiv:1806.00900 |
| `nacson2023implicit` | Nacson et al., *The Implicit Bias of Minima Stability in Multivariate Shallow ReLU Networks*, 2023 | §2: Definición 1 y Lema 1 (condición necesaria λ_max ≤ 2/η para GD y SGD); §3: Definición 3 (solución estable) y Teorema 1 (cota ‖f‖_{R,g} ≤ 1/η − 1/2); Teorema 3 (condición suficiente) | arXiv:2306.17499 |
| `mulayoff2020unique` | Mulayoff, Michaeli, *Unique Properties of Flat Minima in Deep Networks*, 2020 | Teorema 1 (agudeza de los mínimos más planos de redes lineales profundas, ec. (17)) y discusión sobre el paso máximo | arXiv:2002.04710 |
| `venturi2018spurious` | Venturi, Bandeira, Bruna, *Spurious Valleys in Two-layer Neural Network Optimization Landscapes*, 2018 | §3.1.1, Teorema 11 (redes lineales de cualquier profundidad y ancho: sin valles espurios) | arXiv:1802.06384 |
| `nguyen2019connected` | Nguyen, *On Connected Sublevel Sets in Deep Learning*, 2019 | Hipótesis 2.1; Teorema 3.2 (rango(X) = N, anchos n_1 > … > n_L: subniveles conexos); Teorema 4.2 (capa ancha n_k ≥ N: sin valles locales malos) | arXiv:1901.07417 |
| `simsek2021geometry` | Şimşek et al., *Geometry of the Loss Landscape in Overparameterized Neural Networks: Symmetries and Invariances*, 2021 | Resumen; §3, Teorema 3.1 (estructura de la variedad de expansión); §4, Corolario 4.1 (con ancho m > r*, la variedad de expansión de mínimos globales es conexa) | arXiv:2105.12221 |
| `mei2018mean` | Mei, Montanari, Nguyen, *A Mean Field View of the Landscape of Two-Layers Neural Networks*, 2018 | Teorema 3 (SGD con N neuronas aproxima la dinámica distribucional (7)); Teoremas 5–6 | arXiv:1804.06561 |
| `nguyen2020rigorous` | Nguyen, Pham, *A Rigorous Framework for the Mean Field Limit of Multilayer Neural Networks*, 2020 | §1, Teorema 2 (dos capas, soporte completo: convergencia global, enunciado informal) y discusión de la no linealidad del límite multicapa | arXiv:2001.11443 |
| `pilanci2020neural` | Pilanci, Ergen, *Neural Networks are Convex Regularizers: Exact Polynomial-time Convex Optimization Formulations for Two-layer Networks*, 2020 | Teorema 1 (el programa convexo (8) y el problema no convexo (2) con m ≥ m* tienen el mismo valor óptimo) | arXiv:2002.10553 |
| `zhang2018tropical` | Zhang, Naitzat, Lim, *Tropical Geometry of Deep Neural Networks*, 2018 | §5, Teorema 5.2 (caracterización tropical: las redes son mapas racionales tropicales) y Teorema 5.4 | arXiv:1805.07091 |

## Pendientes de verificación

| Clave | Referencia (autores, título, año) | Qué falta verificar | Identificador (arXiv, DOI o archivo) |
|---|---|---|---|
| `aoyagi2024consideration` | Aoyagi, *Consideration on the learning efficiency of multiple-layered neural networks with linear units*, 2024 | No se leyó la fuente: la fórmula se toma de su reproducción en lau2023local, Apéndice I; falta cotejar enunciado e hipótesis en el artículo | DOI 10.1016/j.neunet.2024.106132 |
| `aoyagi2005stochastic` | Aoyagi, Watanabe, *Stochastic complexities of reduced rank regression in Bayesian estimation*, 2005 | No se leyó la fuente (sin versión abierta); falta localizar el teorema principal sobre el RLCT de la regresión de rango reducido | DOI 10.1016/j.neunet.2005.03.014 |
| `watanabe2009algebraic` | Watanabe, *Algebraic Geometry and Statistical Learning Theory*, 2009 | Libro no leído; falta cotejar el caso «mínimamente singular» (Proposición 1.5) y los teoremas 2.4, 6.5, 6.6 y 7.1 citados en otras fuentes | DOI 10.1017/CBO9780511800474 |
| `shima2007geometry` | Shima, *The Geometry of Hessian Structures*, 2007 | Libro no leído; falta localizar la caracterización de métricas hessianas por la simetría de ∂g (condición de Codazzi) | DOI 10.1142/6241 |
| `villani2009optimal` | Villani, *Optimal Transport*, 2009 | Subtítulo: «Old and New» (Crossref registra sólo el título). Libro no leído para este informe; falta localizar el teorema de que W_p metriza la convergencia débil más la de p-momentos (cap. 6) y el resultado de convergencia casi segura de medidas empíricas | DOI 10.1007/978-3-540-71050-9 |
