# Checkpoint PROG-01 — reanudación del 1 de diciembre de 2026

## Estado científico efectivo

**Corte local completo y listo para publicación incremental de consolidación.** No significa que se hayan cerrado las preguntas matemáticas abiertas, la prioridad global o los experimentos pendientes. A1–A3 se recuperaron sin repetir sus investigaciones. A4–A6 completaron sus continuaciones acotadas, con las limitaciones especificadas.

| Investigador | Estado persistente | Archivo vigente para continuar |
|---|---|---|
| A1 | Entregado; bloqueos documentales externos explícitos. | `A1.md` |
| A2 | Entregado; reconstrucción uniforme propuesta, pendiente revisión ulterior y precedencia. | `A2.md`, precisión EC-02 |
| A3 | Entregado; puentes a μP/SGD y ciertas formulaciones más fuertes abiertos. | `A3.md` |
| A4 | Corte pendiente de exploración completado; seis C y tres D cubiertos. | `A4_REANUDACION_2026-12-01.md`, precisión EC-01 |
| A5 | Corte bibliográfico entregado; once hallazgos y 18 familias. | `A5_REANUDACION_2026-12-01.md` |
| A6 | Corte comparativo/experimental entregado; protocolos futuros N1–N7. | `A6_REANUDACION_2026-12-01.md` |

Entregas finales congeladas antes de comparar: `4fc6253e98eacc737eb03941674d898a66000dad`. Los diez originales A1–A6 y auxiliares recuperados permanecen byte a byte intactos. Las catorce piezas nuevas de agentes están inventariadas y verificadas en `CONGELACION_ENTREGAS_2026-12-01.json`.

## Publicación y diferencia respecto del clon local

- Corte inicial recuperado y efectivamente comprobado en GitHub: `fc473c372cc55d0036e59cafb70fb5153219f151`.
- Commit nuevo de recuperación publicado: `469dacf4c6b779969fad9581cf53894ab7b843c7`.
- Commit nuevo de entregas independientes publicado: `4fc6253e98eacc737eb03941674d898a66000dad`.
- Consolidación, matriz y este checkpoint: siguiente commit de `audit/codex`, localizable por sus rutas y por la comprobación final de publicación. No se introduce el propio SHA dentro del contenido que determina ese SHA.
- El índice local está protegido: `git add` falló por permiso en `.git/index.lock`. No se modificaron permisos, índice, HEAD ni refs locales para eludirlo. La rama local sigue siendo `audit/codex`, en `fc473c3`; los archivos nuevos están guardados en disco. Los commits nuevos se hicieron mediante el conector de GitHub exclusivamente sobre la rama autorizada.
- El comprobante `PUBLICACION_CONFIRMADA_LOCAL_2026-12-01.json`, si existe, es un registro **local** posterior a la consulta del HEAD remoto y los hashes; no es un resultado científico pendiente de publicar.

## Límites y próximos pasos concretos

1. Recuperar por vía consentida prompts, adjuntos, registros de acceso y objetos de verificadores que A1 documenta como faltantes. No inferir causalidad a partir de fechas o genealogía.
2. Conseguir texto primario legible de Shamir–Yomdin/Rystsov y completar los cotejos específicos que A5 distingue de esos bloqueos. No repetir lecturas ya realizadas.
3. Someter a revisión adicional la prueba uniforme de A2, la aproximación ReLU/Hopf y la cota factorizada de A4 antes de formalizarlas. No declarar Lean verificado.
4. Elegir un protocolo confirmatorio entre los ya escritos, fijar régimen, predicción, controles, márgenes y unidades antes de ejecutar. Ninguna propuesta obtuvo E4 por esta reanudación.
5. Mantener separados Bayes, difusión y SGD; identidad de predictor y utilidad de rasgos; codificación ordinaria y un olvido concreto de estructura.
6. No consultar `learning-foundations`, no leer E1–E8 ni comparar ese equipo hasta su congelación autorizada, no modificar ramas de Leo y no iniciar formalizaciones sin decisión humana.

## Recuperación recomendada

Leer este checkpoint, `RECUPERACION_2026-12-01.md`, `INFORME_CONSOLIDADO.md`, `MATRIZ_CONSOLIDADA.csv` y `ERRATAS_COORDINACION_2026-12-01.md`. La secuencia antigua de checkpoints se conserva en Git y en el inventario de recuperación. Comprobar publicación con el endpoint de la ref real de GitHub, no sólo con la ref remota local que quedó antigua. Cualquier sincronización posterior debe conservar primero los archivos locales y comparar su contenido con los blobs publicados, evitando sobrescrituras o resets destructivos.
