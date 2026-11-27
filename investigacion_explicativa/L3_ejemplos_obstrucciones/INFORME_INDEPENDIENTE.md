# L3 — Qué se puede predecir a partir de un ajuste lineal

Fase II · Ejemplos, contraejemplos y obstrucciones · Codex (GPT-6)  
Base del clon `43d89e211bf16d66c8bcf62c95a628a05dbea226`. El registro de afirmaciones está en `CLAIMS.toml` y el de lecturas en `FUENTES.md` y `REFERENCIAS.toml`.

## Mapa del terreno

¿Qué conoce una persona que observa toda la trayectoria de entrenamiento? ¿Qué podría averiguar otra que además puede pedir nuevas etiquetas? En la primera pregunta se quiere predecir la **salida del algoritmo** en una entrada sin observar. En la segunda se quiere predecir la **etiqueta verdadera** en esa entrada. En cada experimento especifico qué se mantiene fijo, qué se puede variar y cómo se mide el desacuerdo.

[ESTABLECIDO · L3-C01] En regresión lineal realizable, para las pérdidas y potenciales del teorema 1 de Gunasekar et al., si el descenso espejo converge a pérdida cero, el límite minimiza la divergencia de Bregman a la inicialización entre los interpolantes. Con potencial cuadrático e inicialización cero, esto selecciona el interpolante de mínima norma en la métrica del potencial. La hipótesis de convergencia forma parte del resultado. [Gunasekar et al., §3, teorema 1 y ec. (6)](https://proceedings.mlr.press/v80/gunasekar18a/gunasekar18a.pdf)

[ESTABLECIDO · L3-C02] En el modelo hilbertiano de Foucart y Liao, con conjunto admisible dado por dos hiperelipsoides centrados, cualquier estimador de una cantidad lineal tiene error cuadrático de peor caso al menos igual al supremo de esa cantidad al cuadrado en la sección del conjunto por el núcleo de las medidas. En dicho núcleo, dos objetos opuestos producen los mismos datos. Retomo ese argumento al condicionar sobre etiquetas concretas en una bola euclídea. [Foucart y Liao, lema 2, ec. (12)](https://arxiv.org/html/2401.11112v1)

[HIPÓTESIS-DE-TRABAJO · L3-C03] Criterio operativo para estos experimentos. Fijados un observable, una intervención y una cantidad de interés, pediré una caracterización de sus valores compatibles o una cota alcanzable de su error. Un cambio en la cantidad bajo idéntico observable permite descartar la suficiencia de ese observable. El criterio deja abierta la elección de variables en otros modelos.
