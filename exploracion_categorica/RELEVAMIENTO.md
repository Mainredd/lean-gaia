# Relevamiento: teoría de categorías aplicada al aprendizaje automático (2019–2026)

## Conclusión

En lo que leí no encontré ningún resultado ni predicción sobre aprendizaje automático que *necesite* la estructura categórica. En cada caso, el teorema o el método se puede enunciar y probar sin categorías. **[intuición, apoyada en las 16 fichas]**

Eso no quiere decir que las categorías no sirvan. Hay que separar tres usos:

1. **Reformular y unificar.** Es la mayoría: retropropagación como funtor, lentes paramétricas, *Categorical Deep Learning*, equivariancia como naturalidad, la probabilidad sintética de Fritz, GAIA. Los teoremas son correctos y ordenan cosas conocidas, pero no predicen nada nuevo sobre redes entrenadas. **[intuición]**
2. **Heurística para descubrir métodos.** Varios métodos nuevos salieron de pensar en categorías: la derivada reversa para circuitos booleanos (F3), la simetrización estocástica (F6), los mensajes por tripletes (F10), la consistencia operádica (F14) y la atención esférica (F11). Los propios autores lo dicen, y en cada caso el método final se describe sin categorías. **[conocido: ver cada ficha]**
3. **Predicciones contrastables.** Son pocas. La más clara es la de *Neural Sheaf Diffusion* (F7): qué clases de haces pueden separar clases en el límite de la difusión. La predicción es de álgebra lineal (el núcleo del laplaciano del haz), y un trabajo de 2026 informa que en redes entrenadas no se observa. **[conocido: Bodnar et al. 2022, Props. 9–13; Hernández Caralt et al. 2026, §1 y Tabla 1]**

El ejemplo más limpio de una caracterización con contenido es anterior a 2019: Carlsson y Mémoli prueban que *single linkage* es el único método de clustering jerárquico que cumple ciertos axiomas, uno de los cuales es la funtorialidad (F9). En la versión de 2010 el teorema se enuncia sin lenguaje categórico. Lo que hace el trabajo es elegir la clase de morfismos, no la maquinaria. **[conocido: Carlsson–Mémoli 2010, Teo. 18; comprobado: C3]**

¿Se puede saber todavía? En parte. Las direcciones donde la estructura podría importar de verdad (2-celdas en `Para`, compatibilidad laxa, descenso en LLMs) no tienen aún resultados contrastables. Ver `DIRECCIONES.md`.

## Tabla resumen

| # | Propuesta | Qué afirma | Qué demuestra (lugar) | ¿Predice algo contrastable? | ¿Necesita categorías? | Estado |
|---|---|---|---|---|---|---|
| F1 | *Backprop as Functor* (Fong–Spivak–Tuyéras 2019) | La retropropagación es un funtor monoidal `Para → Learn` | Teo. III.2 | No | No: es la regla de la cadena | Base de F2; el cociente de `Para` tiene un error (C1) |
| F2 | Lentes paramétricas y categorías de derivada reversa (Cruttwell et al. 2021/2024) | Una semántica común para modelos, pérdidas y optimizadores | Prop. 2.7 (de Cockett et al. 2019) | No; implementación igual a Keras en MNIST (§5) | No | Activo (Gavranović, Wilson, Zanasi) |
| F3 | *Reverse Derivative Ascent* (Wilson–Zanasi 2021) | Aprender circuitos booleanos directamente | Prop. 21 (buena definición en circuitos seguros) | Sí, pero débil: Iris y MNIST 0/1 (Tabla 1) | La axiomática guía; el método no la necesita (C5) | Seguido por los mismos autores |
| F4 | *Categorical Deep Learning* (Gavranović et al. 2024) | Las mónadas en la 2-categoría `Para` son una teoría de todas las arquitecturas | Teo. G.10 (la atadura de pesos es un comonoide); Conj. G.12 | No; sin experimentos | Sólo como lenguaje | Muy citado; seguimiento teórico en 2026 |
| F5 | Categorías de Markov (Fritz 2020 y siguientes) | Probabilidad y estadística sintéticas, sin teoría de la medida | Fisher–Neyman 14.5, Basu 15.8, Bahadur 16.3; de Finetti (FGP 2021, Teo. 4.4) | No sobre aprendizaje automático | Sí para la generalidad; no para los casos clásicos | Muy activo (2025–2026) |
| F6 | Simetrización estocástica (Cornish 2024) | Simetrizar redes estocásticas a lo largo de un homomorfismo | Teo. 5.1 (biyección natural); Prop. 5.5 | Sí: mejora en ejemplos sintéticos (§7) | El método se describe sin categorías (C4) | Un autor; seguimiento no verificado |
| F7 | Haces celulares y *Neural Sheaf Diffusion* (Hansen–Ghrist 2019; Bodnar et al. 2022) | Los haces explican y corrigen el sobresuavizado y la heterofilia | Props. 8–13, Teos. 15–16 | Sí (separabilidad lineal); discutido en 2026 | No: álgebra lineal del laplaciano (C2) | Muy activo; crítica de 2026 |
| F8 | Equivariancia como naturalidad (de Haan et al. 2020; Maruyama 2025; Mašulović 2026) | La naturalidad generaliza la equivariancia | NGN Teo. 1; Maruyama Teo. 1 (aproximación universal) | NGN: benchmarks de grafos (Tabla 2) | NGN: la idea de naturalidad ayuda; las pruebas son de grupos | Activo |
| F9 | Clustering y manifold learning funtoriales (Carlsson–Mémoli 2010/2013; Shiebler 2021) | La funtorialidad caracteriza algoritmos | CM10 Teo. 18; CM13 Teo. 6.4; Shiebler Props. 8–9 | Caracterización (unicidad de *single linkage*) | La condición sí; el lenguaje no (C3) | Línea chica |
| F10 | GNN y programación dinámica (Dudzik–Veličković 2022) | Spans polinomiales alinean GNN y programación dinámica | Construcción; mejoras en CLRS (Tablas 1–2) | Sí: mensajes por tripletes, +4,4 % en tareas de aristas | No: los tripletes ya existían (Morris et al. 2019) | Adoptado por Ibarz et al. 2022 |
| F11 | Diagramas de cuerdas para arquitecturas y kernels (Khatri et al. 2024; Abbott et al. 2024–2025) | Los diagramas derivan variantes y algoritmos eficientes | Abbott 2025, Teo. 1 (normalización arbitraria ⇒ *streamable*) | Sí: kernel comparable a FlashAttention (A100) | La notación guía; el teorema es de asociatividad | Activo (Abbott, Zardini) |
| F12 | Ópticas, cibernética y aprendizaje por refuerzo (Capucci et al. 2021; Hedges–Rodríguez Sakamoto 2022) | La mejora de valor es composición de ópticas | Reformulación; ejemplos | No | No | Programa en curso |
| F13 | Categorías enriquecidas para el lenguaje (Bradley–Terilla–Vlassopoulos 2022) | La semántica surge de la sintaxis de un LLM por Yoneda | Teos. 1–6 (Yoneda enriquecido, (co)límites ponderados) | No; sin experimentos | Sí como marco; sin consecuencia medida | Línea de los autores |
| F14 | Consistencia operádica (Bottman–Liu–Richardson 2026) | Una señal sin etiquetas para fallas composicionales de LLMs | Empírico: r ∈ [0,86; 0,94] | Sí, y fuerte | No: es la brecha composicional de Press et al. (2023), por pregunta | Nuevo (2026) |
| F15 | GAIA (Mahadevan 2024) | Una arquitectura generativa más allá de la retropropagación, basada en conjuntos simpliciales | Sólo teoremas estándar (Lambek, Yoneda, nervio) | No; sin implementación | — | El autor la abandonó en la práctica |
| F16 | *Categories for AGI* (Mahadevan 2026) y preprints de 2025–2026 | Transformers geométricos y de Kan; topos causales | Teoremas estándar; experimentos chicos | Débil: GT-Lite 215,4 contra 232,7 de perplejidad (p. 90) | No mostrado | Producción alta de un solo autor |

---

## Fichas

Cada ficha tiene cinco campos: **qué afirma**, **qué demuestra**, **qué predice**, **si necesita las categorías** y **estado**.

### F1. *Backprop as Functor* (Fong, Spivak, Tuyéras; arXiv:1711.10455v3, 2019)

- **Qué afirma.** Que el descenso por gradiente y la retropropagación definen un funtor monoidal de funciones parametrizadas a «aprendices». El aporte clave es la función de pedido (*request*). **[conocido: abstract y §III]**
- **Qué demuestra.** Teo. III.2: fijado un paso ε y un error e con ∂e/∂x(x₀,−) invertible, hay un funtor fiel, inyectivo en objetos y fuertemente monoidal L_{ε,e} : Para → Learn. La prueba es un bosquejo que remite a la versión extendida: «the chain rule is functorial». Prop. V.1: los objetos de la imagen son bimonoides. **[conocido: §III, p. 6; §V]**
- **Qué predice.** Nada contrastable. Recupera el descenso por gradiente y la retropropagación usuales (Ej. III.4). **[conocido]**
- **¿Necesita categorías?** No. Es la regla de la cadena organizada como composición. **[intuición]** La hipótesis de invertibilidad de ∂e/∂x no tiene justificación en la práctica, según Cruttwell et al. (2021, §6). **[conocido]** Además, el cociente de `Para` por biyecciones diferenciables (Def. III.1) no es compatible con el paso de gradiente: con f(p) = 2p el paso no conmuta; con una isometría sí. **[comprobado: C1]** Así, el funtor no está bien definido sobre clases salvo que se restrinja a isometrías. Esto coincide con el hallazgo `A5` del repositorio.
- **Estado.** Superado por F2, que lo reconstruye sin esa hipótesis. **[conocido: Cruttwell et al. 2021, §6]**

### F2. Lentes paramétricas y categorías de derivada reversa (Cruttwell, Gavranović, Ghani, Wilson, Zanasi; arXiv:2103.01931, 2021; versión larga en *Logical Methods in Computer Science*, arXiv:2404.00408)

- **Qué afirma.** Que lentes, mapas parametrizados (`Para`) y categorías cartesianas de derivada reversa dan una semántica común para el aprendizaje por gradiente. Abarca ADAM, AdaGrad, Nesterov, MSE, entropía cruzada y circuitos booleanos. **[conocido: abstract]**
- **Qué demuestra.** El hecho central es la Prop. 2.7, tomada de Cockett et al. (2019, Prop. 31): toda CRDC tiene un funtor R : C → Lens(C), f ↦ (f, R[f]). Los optimizadores son reparametrizaciones (2-celdas de `Para`) y las pérdidas son lentes parametrizadas. **[conocido: §2 y §6 de arXiv:2103.01931]**
- **Qué predice.** Nada nuevo. La implementación en Python iguala a Keras en MNIST; la presentan como prueba de corrección, no de mejora. **[conocido: §5]**
- **¿Necesita categorías?** No para los resultados. Sí ordena el diseño de una biblioteca. **[intuición]**
- **Estado.** Línea activa: tesis de Gavranović (arXiv:2403.13001, 2024), LMCS 2024, y F4 como continuación. **[conocido]**

### F3. *Reverse Derivative Ascent* (Wilson, Zanasi; ACT 2020, EPTCS, arXiv:2101.10488)

- **Qué afirma.** Que un algoritmo análogo al gradiente, definido para cualquier categoría de derivada reversa, aprende los parámetros de circuitos booleanos sin pasar por redes reales. **[conocido: abstract]**
- **Qué demuestra.** Props. 7 y 9: isomorfismos entre circuitos y funciones booleanas o polinomiales. Prop. 21: la derivada reversa está bien definida sobre circuitos «seguros» módulo una relación. **[conocido: pp. 3–7]**
- **Qué predice.** Hay experimentos (Tabla 1): 98 % en Iris de 2 clases, 73,3 % en Iris de 3 clases, 99,2 % en MNIST sólo 0 contra 1. Los autores admiten que la comparación es débil («apples-to-oranges»). **[conocido: §4.2]**
- **¿Necesita categorías?** Para encontrar el método sirvió el marco. El método en sí es la derivada formal de polinomios sobre Z₂, que cumple la regla de la cadena sobre cualquier anillo conmutativo. La condición de seguridad tiene una razón concreta: x y x² son la misma función en Z₂, pero sus derivadas formales son 1 y 0. **[comprobado: C5]**
- **Estado.** Los mismos autores siguieron con circuitos polinomiales (incluido en la versión LMCS de F2). No encontré evaluaciones en benchmarks grandes. **[intuición: búsqueda no exhaustiva]**

### F4. *Categorical Deep Learning* (Gavranović, Lessard, Dudzik, von Glehn, Araújo, Veličković; ICML 2024, arXiv:2402.15332)

- **Qué afirma.** Es un artículo de posición. Las mónadas y sus álgebras en la 2-categoría `Para` serían una teoría única que une las restricciones (equivariancia, como en GDL) y las implementaciones (RNN, árboles, máquinas de Mealy). **[conocido: abstract, §1.1]**
- **Qué demuestra.** Lo nuevo es el Teo. G.10: las álgebras laxas de Para(T) inducen comonoides en el objeto de parámetros, que es la estructura formal de la atadura de pesos. El Cor. G.11 tiene la prueba «left to the reader». La Conj. G.12 (equivalencia entre álgebras laxas de endofuntor y de mónada libre) queda abierta. El resto son ejemplos: pliegues como homomorfismos de álgebras, Mealy como coálgebras. **[conocido: Apéndice G, pp. 24–25; §2]**
- **Qué predice.** Nada medido; no hay experimentos. La §4 enumera esperanzas: redes que sólo aprendan funciones bien tipadas, «verifiable AI». **[conocido: §4]**
- **¿Necesita categorías?** El Teo. G.10 es categórico, pero lo que explica (copiar y borrar pesos) ya se usa en la práctica. **[intuición]**
- **Estado.** 46 citas en Semantic Scholar al 2026-11-27. Entre las de 2026 hay trabajos teóricos: Mašulović (arXiv:2603.03227, coálgebras y aproximación universal), Shahverdi et al. (arXiv:2601.21645, equivariancia por capas) y Abbott–Zardini (arXiv:2604.07242). No encontré un seguimiento experimental de los autores. **[conocido: abstracts; no leí esos trabajos completos salvo la búsqueda en Shahverdi et al.]**

### F5. Probabilidad categórica: categorías de Markov (Fritz 2020, arXiv:1908.07021v8; Fritz–Gonda–Perrone 2021, arXiv:2105.02639; Fritz–Rischel 2020, arXiv:1912.02769)

- **Qué afirma.** Que hay axiomas algebraicos simples para «sistemas de núcleos de Markov». Con ellos se definen y prueban de forma abstracta resultados de probabilidad y estadística, evitando la teoría de la medida («machine code»). **[conocido: Fritz 2020, §1, pp. 2–3]**
- **Qué demuestra.** Versiones sintéticas del teorema de factorización de Fisher–Neyman (Teo. 14.5), de Basu (Teo. 15.8) y de Bahadur (Teo. 16.3), más las propiedades de semigrafoide de la independencia condicional. **[conocido: Fritz 2020]** De Finetti sintético (FGP 2021, Teo. 4.4). Leyes cero–uno de Kolmogorov y de Hewitt–Savage (Fritz–Rischel 2020). **[conocido]**
- **Relación con la teoría de la medida.** Los teoremas clásicos se recuperan al instanciar en `Stoch` o `BorelStoch`, pero la dificultad se traslada a probar que esas categorías cumplen los axiomas, como dice Fritz. **[conocido: p. 2]** Fritz también señala una ventaja: los resultados valen en otras categorías, como la de conjuntos y funciones multivaluadas. **[conocido]**
- **Qué predice sobre aprendizaje automático.** Nada directo. Es fundamento de la estadística. **[intuición]**
- **¿Necesita categorías?** Para la generalidad, sí, por definición. Para cada caso clásico, no. **[intuición]**
- **Estado.** Muy activo en 2025–2026: categorías de Markov parciales (Di Lavore, Román, Sobociński), categorías causales con productos de Kolmogorov (Moss–Staton, arXiv:2512.24417), *joinings* (Das–Suda, arXiv:2609.10912) y modelos estadísticos como transformaciones naturales (Vaccarino, arXiv:2609.22929). **[conocido: títulos y fechas en arXiv; no leídos]**

### F6. Simetrización estocástica en categorías de Markov (Cornish 2024, arXiv:2406.11814)

- **Qué afirma.** Que formular la simetrización en categorías de Markov da un procedimiento compositivo que convierte redes H-equivariantes en G-equivariantes, incluidas las estocásticas. Es el caso más claro de una aplicación de F5 al aprendizaje automático. **[conocido: abstract]**
- **Qué demuestra.** Teo. 5.1: dado un mapa de cosets q : G → G/H, hay una biyección natural C_H(R_φX, R_φY) ≅ C_G(G/H ⊗ X, Y). Prop. 5.5: el procedimiento es estable para toda γ. Recupera el promediado de Janossy (ec. 42), los *frames* y la canonicalización. **[conocido: §5, pp. 33–38]**
- **Qué predice.** Un método nuevo, la simetrización estocástica (Ej. 5.11, ec. 43), que no necesita promediar sobre Y. Usado como componente de Kim et al. (2023), mejora en «several synthetic numerical examples». **[conocido: §7]** El autor dice: «Anecdotally, the new methodology we propose was found directly as a result of this greater conceptual clarity». **[conocido: p. 7]**
- **¿Necesita categorías?** El método de la ec. (43) es una receta de muestreo: G ~ γ(·|x), Y ~ k(·|G⁻¹x), devolver G·Y. Su equivariancia se verifica con cuentas finitas, y falla si γ no es equivariante. **[comprobado: C4]** La categoría sirvió para encontrarlo, no para enunciarlo. **[intuición]**
- **Estado.** Un solo autor. No verifiqué adopción posterior. **[pendiente]**

### F7. Haces celulares y difusión en haces (Hansen–Ghrist 2019, arXiv:1808.01513; Hansen–Gebhart 2020, arXiv:2012.06333; Bodnar et al., NeurIPS 2022, arXiv:2202.04579)

- **Qué afirma.** Que un haz celular sobre el grafo (espacios por nodo y arista, mapas de restricción) explica por qué las GNN sobresuavizan en grafos heterofílicos, y que aprender el haz lo evita. **[conocido: Bodnar et al., §1 y §3]**
- **Qué demuestra.** Bodnar et al.:
  - Prop. 8: con haces simétricos de dimensión 1, hay separación bajo homofilia.
  - Prop. 9: en bipartitos con |A| = |B| no hay separación para ninguna condición inicial.
  - Prop. 10: con signos opuestos sí hay separación, lo que explica las aristas negativas.
  - Prop. 11: con d = 1 no se separan 3 o más clases.
  - Props. 12–13: diagonales con d ≥ C, y O(d) con C ≤ 2d para d ∈ {2, 4}.
  - Teos. 15–16: cotas de la energía de Dirichlet.

  **[conocido: §3–4]**
- **Qué predice.** Una jerarquía contrastable: qué familias de haces pueden separar clases en el límite de la difusión. Las Props. 9 y 10 se cumplen en K₂,₂: el núcleo del laplaciano simétrico es la recta de (1,1,1,1) y el del haz con signos es la recta de (−1,−1,1,1). **[comprobado: C2]**
- **Contraste empírico.** Hernández Caralt, González i Català, Liò y Bazaga (GRaM @ ICLR 2026, arXiv:2603.05395) fijan todos los mapas de restricción en la identidad (la «Identity Sheaf Network», equivalente a GIN) y obtienen rendimiento comparable en los cinco benchmarks de Bodnar et al. Además, con el cociente de Rayleigh, «the behavior predicted by the diffusion-based analysis of SNNs is not reflected empirically». **[conocido: abstract, §1, Tabla 1]** Trabajos generales sobre heterofilia (Platonov et al. 2023; Luan et al. 2024) cuestionan esos benchmarks. **[conocido: abstracts vía búsqueda; no leídos completos]**
- **¿Necesita categorías?** No. Un haz celular sobre un grafo es un dato de álgebra lineal, y las pruebas son sobre el núcleo de una matriz por bloques. La palabra «haz» trae intuiciones de la topología, como H⁰ o la holonomía, pero no la maquinaria. **[intuición; C2 lo ilustra]**
- **Estado.** Muy activo: haces de conexión (Barbero et al. 2022), bayesianos (2024), heterogéneos (2024), cooperativos (2025), gaussianos, de Clifford, pooling jerárquico y benchmarks inductivos (todos 2026). **[conocido: títulos en arXiv]** La crítica de 2026 es reciente y no verifiqué respuestas. **[pendiente]**

### F8. Equivariancia en lenguaje categórico (de Haan, Cohen, Welling, NeurIPS 2020, arXiv:2007.08349; Maruyama 2025, arXiv:2511.18417; Mašulović 2026, arXiv:2603.03227)

- **Qué afirma.** Que la condición correcta para una red sobre grafos es la naturalidad, no la equivariancia por permutaciones. Esto abre una clase más amplia de redes (NGN). Maruyama la extiende a categorías topológicas con medidas de Radon. **[conocido: abstracts]**
- **Qué demuestra.** NGN, Teo. 1: un núcleo local natural da una capa global natural. Sobre retículos regulares se recupera la G-CNN (Ap. F). **[conocido: §4]** Maruyama, Teo. 1: las CENN de profundidad finita son densas en las transformaciones equivariantes continuas, con corolarios para grupos, grupoides, posets, grafos y haces (Cors. 2–5). **[conocido: §3–5]**
- **Qué predice.** NGN: IcoMNIST 98,82 contra 96,17 de GCN, igual con simetrías aleatorias (Tabla 1), y puestos 1.º a 11.º en ocho benchmarks de grafos (Tabla 2). **[conocido: §7]** Maruyama: nada medido en ese trabajo; remite a experimentos propios en [29, 30], que no leí. **[pendiente]**
- **¿Necesita categorías?** NGN usa la naturalidad respecto de isomorfismos locales; es un grupoide, y la construcción es equivariancia por grupos de automorfismos locales. **[intuición]** El teorema de Maruyama generaliza los de aproximación universal equivariante conocidos para grupos. No revisé si agrega algo fuera de esos casos. **[pendiente]**
- **Estado.** Activo, sobre todo en lo teórico. Shahverdi et al. (2026) prueban que, bajo identificabilidad, la equivariancia de punta a punta implica una parametrización equivariante por capas. Usan un formalismo que conectan con F4 en una observación (Remark 3.3), pero la prueba es de grupos. **[conocido: abstract y búsqueda en el PDF; la prueba no la revisé]**

### F9. Clustering y manifold learning funtoriales (Carlsson–Mémoli, JMLR 2010 y FoCM 2013, arXiv:1011.5270; Shiebler, ACT 2021, arXiv:2011.07435)

Es anterior a 2019, pero la incluyo como el mejor ejemplo de caracterización.

- **Qué afirma.** Que pedir funtorialidad respecto de una clase de mapas entre espacios métricos caracteriza los algoritmos de clustering, y en el caso jerárquico esquiva el teorema de imposibilidad de Kleinberg. **[conocido: CM13, §1; Shiebler, §1]**
- **Qué demuestra.**
  - CM10, Teo. 18: *single linkage* es el único método jerárquico que cumple (I) normalización en dos puntos, (II) que una función que no expande distancias no expande la ultramétrica de salida y (III) una cota por separación. **[conocido: p. 1451]**
  - CM13, Teo. 6.4: en la categoría de todos los mapas no expansivos, el único funtor de clustering con un umbral es Vietoris–Rips. **[conocido]**
  - Shiebler: los algoritmos de manifold learning (MDS, IsoMap, UMAP) factorizan por funtores de clustering jerárquico. Prueba estabilidad por distancia de *interleaving* (Props. 8–9) y propone *Single Linkage Scaling*. **[conocido: §2–4]**
- **Qué predice.** Una caracterización por unicidad, con contenido real. En Shiebler, un experimento sintético de ADN donde *Single Linkage Scaling* supera a MDS (Tabla 1). **[conocido]** *Complete linkage* viola (II): encontré un ejemplo con un mapa no expansivo de 3 a 4 puntos donde la ultramétrica sube de 12 a 15. **[comprobado: C3]**
- **¿Necesita categorías?** La condición (II) es exactamente la funtorialidad, pero CM10 la enuncia y prueba sin lenguaje categórico. El contenido está en elegir los morfismos (no expansivos, inyectivos, isometrías). **[conocido: CM10, Teo. 18; intuición sobre el balance]**
- **Estado.** Línea chica. Shiebler coescribió un panorama (arXiv:2106.07032, 2021). No encontré seguimiento reciente. **[intuición]**

### F10. GNN como programadores dinámicos (Dudzik, Veličković; NeurIPS 2022, arXiv:2203.15544)

- **Qué afirma.** Que, con teoría de categorías y álgebra abstracta (spans polinomiales, transformadas integrales), hay una conexión precisa entre GNN y programación dinámica que va más allá de Bellman–Ford. **[conocido: abstract]**
- **Qué demuestra.** Una construcción que expresa GNN y programación dinámica como spans polinomiales. De ahí sale la necesidad de mensajes de forma V³ para tareas de aristas, como Floyd–Warshall. **[conocido: §7, diagramas 7–8]**
- **Qué predice.** Sí, y lo prueban: en CLRS, el procesador PGN con mensajes V³ mejora un 4,44 % ± 1,06 en tareas de aristas y un 1,01 % ± 0,11 en las demás (Tabla 2). **[conocido: §7]** Ibarz et al. (2022, arXiv:2209.11142) adoptan el «triplet reasoning» «as previously observed by Dudzik and Veličković». **[conocido: Ibarz et al., §3.2]**
- **¿Necesita categorías?** No. Los propios Ibarz et al. señalan que las representaciones por tripletes ya eran útiles en GNN (Morris et al. 2019, *k*-GNN). La idea de reducir sobre un nodo intermedio sale directamente de Floyd–Warshall. **[conocido: Ibarz et al., p. 6; intuición sobre el resto]**
- **Estado.** Seguido por Dudzik et al. 2023 (*cocycles*) y citado en F4, del que Dudzik es coautor. **[conocido: citas en F4; el de 2023 no lo leí]**

### F11. Diagramas de cuerdas para arquitecturas y kernels (Khatri, Laakkonen, Liu, Wang-Maścianica 2024, arXiv:2407.02423; Abbott–Zardini 2024, arXiv:2412.03317; Abbott et al. 2025, arXiv:2505.09326)

- **Qué afirma.** Que un formalismo diagramático categórico describe arquitecturas sin perder detalle, organiza una taxonomía de la atención (Khatri et al.) y deriva algoritmos conscientes de la memoria, como FlashAttention (Abbott). **[conocido: abstracts]**
- **Qué demuestra.** Abbott et al. 2025, Lema 1 y Teo. 1: las contracciones normalizadas son *streamable*, así que reemplazar el softmax por cualquier normalización conserva esa propiedad. **[conocido: §2, pp. 4–5]**
- **Qué predice.**
  - Abbott et al. 2025: el kernel «FlashSign» (normalización L2) iguala a FlashAttention en una A100 y da 3,6× sobre PyTorch. **[conocido: abstract]**
  - Khatri et al.: 14 variantes de atención recombinadas rinden todas parecido. La brecha entre ellas es menor que la variación por hiperparámetros, y no ven relación entre estructura y rendimiento. **[conocido: §5]** Es un resultado negativo útil.
- **¿Necesita categorías?** La propiedad *streamable* depende de la asociatividad de la reducción, la misma que usa el softmax en línea de FlashAttention. **[intuición]** No verifiqué si la atención con normalización L2 ya existía antes. **[pendiente]**
- **Estado.** Activo (Abbott y Zardini, 2024–2026, incluido arXiv:2604.07242). **[conocido]**

### F12. Ópticas, cibernética categórica y aprendizaje por refuerzo (Capucci, Gavranović, Hedges, Rischel 2021, arXiv:2105.06332; Hedges, Rodríguez Sakamoto 2022, arXiv:2206.04547)

- **Qué afirma.** Que aprendices, juegos abiertos y control comparten una estructura de ópticas parametrizadas («cibernética»), y que la mejora de valor de la programación dinámica es precomposición de ópticas. **[conocido: abstracts]**
- **Qué demuestra.** Capucci et al.: Para(−) es una mónada sobre actegorías (Prop. 5) y otras construcciones. Hedges–Rodríguez Sakamoto: la reformulación, con la convergencia tomada del teorema de contracción. **[conocido: §1–2 y la discusión final]**
- **Qué predice.** Nada; se ilustra con gridworld, péndulo invertido y ahorro. Los autores lo llaman «a first step». **[conocido: abstract]**
- **¿Necesita categorías?** No. **[intuición]**
- **Estado.** Programa en curso del grupo MSP de Strathclyde. **[conocido: afiliaciones en los PDF]**

### F13. Categoría enriquecida del lenguaje (Bradley, Terilla, Vlassopoulos; arXiv:2106.07890v2)

- **Qué afirma.** Que de las distribuciones de continuaciones de un LLM se obtiene una categoría enriquecida en [0, 1] (sintaxis). Sus copresheaves enriquecidos dan, por Yoneda, una categoría semántica donde viven la implicación y las operaciones lógicas. **[conocido: abstract]**
- **Qué demuestra.** Yoneda enriquecido (Teo. 1), (co)límites ponderados y productos en la categoría semántica (Teos. 3–6). Son hechos de categorías enriquecidas aplicados a este caso. **[conocido: §3–4]**
- **Qué predice.** Nada; no hay experimentos. **[conocido: búsqueda en el PDF]**
- **¿Necesita categorías?** Es el marco, pero no tiene una consecuencia medida. La categoría de caminos del libro de Mahadevan (Def. 28) es un espacio métrico de Lawvere de este tipo. **[conocido: nota del repo `01-libro-y-paper.md` §5, que no recoteje]**
- **Estado.** Línea de los autores; no revisé su seguimiento. **[pendiente]**

### F14. Consistencia operádica en LLMs (Bottman, Liu, Richardson 2026, arXiv:2606.13649)

- **Qué afirma.** Que la teoría de operads sugiere una señal sin etiquetas: la respuesta directa a una pregunta compuesta debe coincidir con la que se obtiene componiendo una descomposición declarada. El modelo es un álgebra sobre el operad de preguntas. **[conocido: abstract, §1]**
- **Qué demuestra.** Es empírico. En 12 LLMs (4B–671B) y cuatro conjuntos de QA multi-salto, la señal correlaciona con la exactitud entre modelos (r ∈ [0,86; 0,94]). La autoconsistencia con cadena de pensamiento baja a r ≈ 0,45 en MuSiQue y StrategyQA. **[conocido: abstract, contribución 2]**
- **Qué predice.** Sí: la exactitud de un modelo no visto, con un error medio de 3,0 pp. **[conocido]**
- **¿Necesita categorías?** No. Los propios autores dicen que es «the per-question analog of the population-level compositionality gap of Press et al. (2023)». Ellos sostienen que el operad «is what suggests» la idea. **[conocido: §1, p. 2]** Es un caso de heurística útil, no de necesidad. **[intuición]**
- **Estado.** Nuevo (junio de 2026), con un trabajo compañero sobre el marco general que no leí. **[pendiente]**

### F15. GAIA (Mahadevan 2024, arXiv:2402.18732v1; PDF en `../fuentes/`)

- **Qué afirma.** Una arquitectura generativa jerárquica «más allá de la retropropagación»: módulos organizados en un complejo simplicial, aprendizaje como extensión de *horns*, la retropropagación resolviendo los *horns* internos y un marco más elaborado para los externos. También extensiones de Kan para generalizar y el Yoneda métrico para representaciones. **[conocido: abstract y §8]**
- **Qué demuestra.** Los teoremas numerados (1–18) son resultados estándar citados: Lambek, el nervio pleno y fiel, Yoneda, Bonsangue et al. para espacios métricos, adjunciones, MacLane–Moerdijk y Avery. No hay un teorema propio sobre aprendizaje. **[conocido: búsqueda de «Theorem» en el texto; líneas listadas en FUENTES.md]**
- **Qué predice.** Nada; no hay implementación ni experimentos. **[conocido]**
- **¿Necesita categorías?** No aplica: no hay un resultado para evaluar. Lo que el repositorio formalizó muestra que las afirmaciones literales fallan. El *horn* externo Λ²₀ con la identidad no se llena con parámetros entrenables (`Q10.3`), y la compatibilidad por pares no da un estado global (`Q16.2`). **[conocido: README del repo, §1; no revisé las pruebas Lean, que quedan fuera de esta carpeta]**
- **Estado.** El propio autor retira «backprop = horn filler» en el libro de 2026: «This analogy does not identify gradient descent with a horn filler, and universal approximation of functions does not establish a simplicial lifting property». **[conocido: *Categories for AGI*, p. 88]** No hay v2 en arXiv. **[conocido: listado de arXiv]**

### F16. *Categories for AGI* (Mahadevan 2026, borrador del 27-08-2026; PDF en `../fuentes/`) y preprints de 2025–2026

- **Qué afirma.** Un programa de investigación categórico para la inteligencia artificial general. En la práctica son arquitecturas inspiradas: *Geometric Transformer* (GT, GT-Lite), *Kan Extension Transformer* (KET), TopoCoend, *Diagrammatic Backpropagation*, más modelos causales en topos. **[conocido: libro, pp. 88–90; abstracts]**
- **Qué demuestra.** Los teoremas con prueba completa son estándar o de causalidad y decisión, según la nota del repo, que coteja varios pasajes. **[conocido: `notas/consultas/01-libro-y-paper.md`; yo recotejé sólo pp. 88 y 90]** KET (arXiv:2605.27259) se cuida: la capa «is an actual enriched left Kan extension only when» se cumplen ciertas condiciones; si no, «Kan-style» es una interpretación. **[conocido: abstract]** *Categorical Belief Propagation* (ter Horst, Mahadevan, Zambrano, arXiv:2601.04456), Teo. 5.16: la inferencia exacta es descenso efectivo. Es el resultado clásico del árbol de uniones dicho como descenso. **[conocido: enunciado; intuición sobre la equivalencia]**
- **Qué predice.** Experimentos chicos (profundidad 2, ancho 256):
  - WikiText-103, régimen causal estricto: perplejidad de test 232,674 para el Transformer contra 215,384 para GT-Lite (libro, p. 90, Tabla 2). El propio autor pide parámetros igualados, varias semillas e intervalos de confianza. **[conocido]**
  - KET, régimen causal (Tabla 2): en PTB gana el Transformer (124,47 contra 133,37). En WT2 (156,42 contra 163,92) y WT103 (210,30 contra 232,52) gana KET-Quad. Las caídas grandes (por ejemplo, 51,89 en WT103) vienen de la autocondición, «not strict autoregressive language-model improvement». **[conocido: §4.2–4.4]**

  Un Transformer de 2 capas con perplejidad 232 en WT103 es una línea de base muy débil, así que una mejora de 10 % ahí dice poco. Agregar una convolución local a un Transformer es una idea conocida fuera de las categorías. **[intuición]**
- **¿Necesita categorías?** No se muestra. GT-Lite es «a local geometric convolutional block» agregado al Transformer (p. 90). **[conocido]**
- **Estado.** Un solo autor con producción muy alta: unos veinte preprints en arXiv entre 2025 y 2026 (topos causales, *j*-do-calculus, DEMOCRITUS, CSQL, ODYSSEY, PROMETHEUS, *Infinitesimal Causality* y otros). No encontré réplicas independientes. **[conocido: listado de arXiv por autor; intuición sobre las réplicas]**

---

## Estado para reanudar

**Hecho (2026-11-27).**
- 16 fichas con el mismo esquema y la tabla resumen.
- Seis cuentas propias en `comprobaciones/` (C1–C6), con su salida en `comprobaciones/salidas.txt`. Se corren con `python3 -I cN_*.py`, sin dependencias.
- `DIRECCIONES.md` con tres direcciones (D1–D3).
- Fuentes leídas desde el PDF: ver `FUENTES.md`.

**Pendiente.**
- Leer completos: los experimentos de Maruyama [29, 30], la adopción de Cornish, las respuestas a Hernández Caralt et al. 2026, el seguimiento de Bradley et al., Dudzik et al. 2023 y el trabajo compañero de la consistencia operádica.
- Revisar si la atención con normalización L2 de Abbott et al. tiene antecedentes no categóricos.
- Áreas sin ficha: DisCoCat y QNLP (Coecke et al., `lambeq`), explicabilidad categórica (Tull et al. 2023), topos para LLMs de Mahadevan (arXiv:2508.08293) y homotopía categórica para LLMs (arXiv:2508.10018). Las conozco por título, no las leí.
- Cotejar con el PDF del libro de 2026 las filas de la nota del repo que no recotejé.

**Próximo paso.** Leer DisCoCat/`lambeq`, porque es la línea con más experimentos propios fuera de las aquí cubiertas. Después, buscar réplicas de NSD posteriores a marzo de 2026.
