# Acuerdo para las fases III a V de prog-01

Este acuerdo complementa el protocolo común congelado. La coordinadora adjunta esta versión a los encargos de Fase III, cuyos clones parten del tag `inv/prog-01-fase2-congelada`. Cada autor declara en su informe agente, familia, modelo, esfuerzo, revisores previos y material que recibió. Una coincidencia entre autores de la misma familia aporta una comparación de argumentos y cuenta como una sola línea de evidencia. Para sostener una conclusión independiente se identifica su fuente, prueba o experimento independiente.

## Veredicto y corrección

El verificador abre su entrega con `Veredicto: observaciones` si identifica al menos un **error**. Es error un paso falso o un hueco en un claim `demostrado_aqui` o `refutado`, una cita inexistente o un teorema extrapolado en un claim `establecido`, o una contradicción entre afirmación y prueba. Para cada error indica claim, paso, hipótesis afectada y contraejemplo cuando lo hay. Señala qué falla y deja la redacción de la prueba al autor.

Cualquier otra observación es una **precisión**. Si sólo hay precisiones, corresponde `Veredicto: aprobado` y se trasladan al informe siguiente. Sólo los errores bloquean la conclusión afectada. El autor puede corregir el paso localmente o degradar el claim explicando qué falta. Hay como máximo una ronda de corrección y una comprobación de los errores señalados. Si persiste un error, la tarea queda `bloqueado` para decisión de la coordinadora.

Una demostración M3 que usa una premisa de menor madurez, o un argumento parcial, conjetura, intuición, hipótesis de trabajo o analogía, declara qué parte es condicional. Para que el control determinista pueda localizarla, escribir una línea por dependencia directa, con ambos identificadores y una explicación. Por ejemplo:

```text
Dependencia declarada: L2-R01 <- L1-C03 — La conclusión sólo vale bajo la hipótesis enunciada en L1-C03.
```

Todo rol puede hacer cálculos numéricos en su propio `scratch/`. Debe declarar en el informe la pregunta, el comando reproducible, las versiones, los datos de entrada y la semilla si corresponde, el resultado y su alcance. En Fase III se agregan archivos nuevos sin alterar los que ya tienen hash en el manifiesto.

## Búsqueda de antecedentes y evaluación

Antes de calificar la novedad, registrar consultas concretas, fuentes o índices consultados, resultados próximos, fecha y comparación de hipótesis y conclusiones. Incluso «no evaluable» requiere búsqueda documentada. En dictamen y matriz, **antecedentes verificados** admite `sí` si se cotejaron las fuentes pertinentes, `parcial` si queda una comparación identificada y `no` si la búsqueda documentada no permitió verificar antecedentes. Ninguno de esos valores constituye por sí solo prueba de originalidad.

Evaluar cada propuesta en dos ejes separados y justificar cada valor con claims. Se conserva la escala matemática del protocolo común, desde M0 (intuición), M1 (pregunta precisa) y M2 (conjetura con ejemplos) hasta M3 (resultados parciales demostrados). El nivel explicativo mide lo que se ha establecido sobre un fenómeno de aprendizaje.

| Nivel | Qué debe respaldar la evaluación |
|---|---|
| E0 | El resultado tiene interés matemático, sin vínculo identificado con un fenómeno de aprendizaje. |
| E1 | Hay una analogía o correspondencia descriptiva con un fenómeno identificado. |
| E2 | Un mecanismo bajo hipótesis explícitas explica una propiedad concreta de un modelo delimitado. |
| E3 | El mecanismo produce una consecuencia discriminante o predicción contrastable. Se identifican observable, condiciones y alternativa. |
| E4 | La consecuencia se contrastó con evidencia independiente en el régimen de aprendizaje declarado. Se documentan alcance y límites. |

## Secuencia de entregas

1. **III, revisiones.** Dos lotes de dos autores, L1 con L2 y luego L3 con L4. El segundo empieza cuando ambos informes del primero pasaron el control mecánico. La confrontación compara las hipótesis y consecuencias de los marcos, el solapamiento entre propuestas y el puente con el fenómeno de aprendizaje. Cada autor revisa antecedentes y responde la fe de erratas pertinente, en especial V2b para L1 y L3 y las precisiones para L4. L3 puede contrastar conjeturas con experimentos reproducibles. Se conservan las discrepancias y la genealogía de cada informe.
2. **V3-consolidada.** Tras los cuatro controles mecánicos, Astra high recibe las cuatro revisiones identificadas por commit y las fuentes congeladas. Audita sólo demostraciones, refutaciones y citas nuevas. Emite `verificacion/F3-consolidada.md`; un error queda identificado para L5 y excluye usar la conclusión afectada como establecida. Se congela la fotografía con su auditoría, sin rondas de V3.
3. **IV, dictamen.** Gemini 4 Neon xhigh recibe los ocho informes y todas las verificaciones. Evalúa M × E y antecedentes por propuesta. Astra xhigh verifica las demostraciones de L5 y los casos borde de toda propuesta M3 o recomendada para promoción. Sólo un error habilita la ronda de corrección.
4. **V, síntesis.** Gemini 4 Neon high escribe la matriz, problemas abiertos, conjeturas, discrepancias, resultados negativos, programa y resumen ejecutivo. Astra medium coteja únicamente la trazabilidad entre matriz, dictamen y claims, la conservación de discrepancias y que todo candidato a formalización tenga M3. La decisión de formalizar corresponde a las personas.
