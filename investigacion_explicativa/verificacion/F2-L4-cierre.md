Veredicto: aprobado

Revisé el cierre entre `e160936` y `80f6c35`. Los cuatro ajustes locales resuelven las objeciones. La prueba de C76 cierra y las degradaciones son coherentes con los resultados que las usan. Las líneas citadas corresponden al informe en `80f6c35`.

| Objeción | Comprobación |
|---|---|
| E1 · C26, líneas 529–550 | Para verdad cero, el corolario restringe la multiplicidad de C19 al prior uniforme en la bola unidad centrada en el origen. En el rectángulo del contraejemplo, el factor correspondiente a \(a\in[1,2]\) es finito y positivo en \(z=-1/2\), de modo que el polo simple de la integral en \(b\) conserva su orden. El registro recoge la restricción. |
| E2 · C65, líneas 1558–1566 | En la fibra \(ab=c\ne0\), el signo de \(a\) distingue las dos órbitas para \(t>0\). Cada rama es transitiva y \(t=-1\) intercambia las ramas, lo que da una sola órbita para \(t\in\mathbb R^\times\). |
| E4 · C43, líneas 902–917 | La conjetura restringe el paso a \(0<\eta<2\) y conserva el término \(-1/2\) de la cota. El contraejemplo con \(\eta=3\) queda fuera de ese rango. La suficiencia para GD sigue etiquetada como conjetura. [Nacson et al., teorema 1, ec. (10)](https://arxiv.org/pdf/2306.17499) |
| E5 · P1.8, líneas 318–329 | Con ambos vectores no nulos, el mínimo sobre la órbita se alcanza en \(\alpha^2=\lVert b\rVert/\lVert a\rVert\). Con exactamente uno nulo, el recorrido es \((0,\infty)\). En el origen el hessiano es nulo. Los recorridos indicados para la fibra completa son compatibles con estos tres casos. |

**C76 (Proposición 1.5(b), líneas 464–507).** La cota superior usa cartas ambientales en todos los ceros, incluidos los del borde. La cota inferior usa una sola carta contenida en el interior de \(W\), donde el prior y el jacobiano del cambio de coordenadas están acotados por debajo por constantes positivas. Ambas cotas controlan la misma integral cuando \(z\downarrow-d_F/2\). La holomorfía a la derecha y la meromorfía de C16 justifican la existencia del polo, y las dos cotas fuerzan orden uno.

En el extremo \(d_F=d\) desaparece la variable tangencial \(y\) y su factor de volumen vale uno. En el otro extremo, una submersión sobre una variedad de dimensión cero haría a \(R\) localmente constante e igual a \(f^*\) cerca del cero interior. La convención de las líneas 248–251 excluye ese germen nulo antes de elegir \(0<s<d_F/2\). Explicitar \(d_F>0\) en el resumen de C76 es una precisión de lectura.

**Dependencias.** En `CLAIMS.toml`, C15, C17, C20 y C21 figuran como `argumento_parcial`, M2. C25, que depende de C15, sigue siendo conjetura. C76 usa las coordenadas de (a) y la meromorfía de C16, sin invocar la conclusión parcial de (a). C26, C64 y C65 remiten ahora a C76 para la fibra con verdad no nula. C26 conserva su condición probabilística pendiente y C64 conserva además el cálculo explícito de C18 para verdad cero. En C74 (líneas 513–522), la integral del disco da directamente la holomorfía a la derecha de \(-3/4\) y la divergencia al acercarse a ese punto, por lo que la refutación sigue en pie al degradar C15.
