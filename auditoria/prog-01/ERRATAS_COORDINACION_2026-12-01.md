# Precisiones de coordinación tras congelar las entregas

Las continuaciones independientes A4–A6 están congeladas en `4fc6253e98eacc737eb03941674d898a66000dad`. Se conservan sus textos y auxiliares. Esta nota corrige o delimita su lectura sin reescribirlos.

## EC-01 — Gradiente numérico de C6 en la continuación A4

**Severidad baja; corrección numérica, sin cambio del contraejemplo.** El pasaje A4-X-C6 y el comentario del auxiliar A4 toman `g=(-43/2,-13)` como gradiente de los datos congelados. En el punto inicial efectivo `p0=(1/2,-1)`, las líneas 17 y 68 de [X:C6](https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/comprobaciones/c6_invariancia_optimizadores.py#L17) dan residuos `(-9/2,-1/2)` y gradiente `(-14,-11/2)`, como ya registra A2. La fórmula del gradiente está en las líneas 39–46.

Para la rotación racional de A4, ambas elecciones tienen los mismos signos después de aplicar la transpuesta: con el gradiente efectivo, `A sign(Aᵀg)=(-7/5,-1/5)`, distinto de `sign(g)=(-1,-1)`. La refutación de invariancia de signSGD frente a rotaciones genéricas se conserva. El auxiliar de coordinación extrae sólo los literales `data` y `p0` del AST congelado mediante un evaluador restringido, sin ejecutar el programa fuente, y verifica el cálculo con fracciones. Esta rectificación no altera el veredicto de la tabla publicada por X para sus tres matrices.

## EC-02 — R17: una derivación nueva y un pendiente de la fuente

A2 ya propuso una demostración uniforme de R17/R18, incluidos pesos positivos que se acercan a cero, paso que se acerca a cero con margen superior fijo y Gram correlacionado. A6 mantiene condicionado ese cierre al describir lo demostrado por la **fuente** congelada y sus propios controles anteriores. No se debe convertir esa diferencia de alcance en ausencia de la derivación A2, ni afirmar que las simulaciones prueban uniformidad.

La coordinación revisó el mecanismo del argumento A2: la suma modal de `F^m hC` evita un factor de condición `C^{-1/2}`, la convolución controla la longitud y el error sumable, y la proyección elimina la parte normal común del contraste. Es una prueba matemática propuesta en la auditoría, no un teorema Lean comprobado ni una tasa uniforme de entrenamiento. La revisión independiente adicional del argumento completo y su precedencia se mantienen como pasos explícitos antes de cualquier formalización.

## EC-03 — C26 no son tres hallazgos científicos nuevos

La identidad de momentos `E f²=2K+3K²` y el cierre local de la condición (4) de Watanabe estaban ya en A3. A5 y A6 los verificaron de manera independiente al completar sus encargos bibliográfico y experimental. La matriz consolidada cuenta **un** resultado matemático, distingue esos cotejos y no los presenta como tres descubrimientos ni como E4. El aporte nuevo de A5 incluye acceso y comparación puntual con los originales de Aoyagi y Aoyagi–Watanabe y la delimitación de soporte/prior.

## EC-04 — Ejemplos de difusión compatibles, no refutaciones opuestas

A3 construye una pérdida con dos pozos en la que el exponente estacionario de la difusión especificada difiere del RLCT. La continuación A6 presenta el control positivo `L=x⁴`, donde coinciden. Son modelos diferentes: comprobar igualdad en uno no refuta una afirmación existencial de desigualdad. «Mínimo degenerado de la pérdida» y «conjunto reducido geométricamente singular» no son intercambiables. La formulación más fuerte sobre este último y la transferencia a SGD siguen abiertas.

## EC-05 — C5: operador sobre representantes seguros y regla composicional

La coordinación volvió a consultar [Wilson–Zanasi v1, §3.1, Definición 22 y párrafo siguiente](https://arxiv.org/html/2101.10488v1#S3.SS1). El artículo define un operador bien determinado sobre clases booleanas seleccionando representantes seguros; explica también que la seguridad no es composicional y falla RD.5. No es correcto sustituir ese resultado por la afirmación de que no puede definirse operador alguno sobre funciones booleanas. A4 hace esta precisión; A6 había cotejado sólo el alcance de la Proposición 21. El ejemplo `x²=x` refuta el descenso de la derivación formal sin esa selección, no la existencia de toda definición alternativa.

## Límites del cotejo de coordinación

La condición (4) se recotejó en [Watanabe 2013, §3, ecuación (12), p. 872](https://www.jmlr.org/papers/volume14/watanabe13a/watanabe13a.pdf#page=6). Un intento directo de abrir el PDF de Aoyagi–Watanabe desde coordinación falló por accesibilidad del host; por tanto ese acceso no se cuenta como lectura propia y los localizadores primarios nuevos permanecen atribuidos a A5. No se reejecutaron los cálculos antiguos de A1–A3 ni se contactó a autores. Ninguna de estas precisiones acredita exhaustividad bibliográfica o validación experimental independiente.
