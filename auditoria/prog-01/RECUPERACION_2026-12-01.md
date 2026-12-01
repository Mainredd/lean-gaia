# Recuperación de la auditoría PROG-01 — 1 de diciembre de 2026

Rama verificada: `audit/codex`, repositorio `Mainredd/lean-gaia`, clon `C:\Users\carinita\lean-gaia-auditoria`. El directorio inicial de la conversación no era un repositorio: se localizó el clon a partir de los metadatos de la tarea anterior. Se leyeron las instrucciones de raíz, `auditoria/AGENTS.md`, el protocolo `COORDINADOR.md`, el checkpoint y las entregas A1–A6. Las fuentes auditadas siguen siendo los objetos `c6237d4d9c65824610f57ca6c54c71ae4ea654c8` y `82d21e897ca16466c0068a2c84b87e0ed24f5c55`; ambos se resolvieron localmente como commits.

## Integridad y publicación al retomar

El árbol estaba limpio. `HEAD` y la ref local `origin/audit/codex` eran `fc473c372cc55d0036e59cafb70fb5153219f151`. Una consulta actual mediante el conector GitHub a `GET /repos/Mainredd/lean-gaia/git/ref/heads/audit/codex` devolvió ese mismo SHA. Esto verifica publicación, no solo la existencia de una ref remota almacenada localmente.

| Corte | Contenido persistente recuperado |
|---|---|
| `52cc72e` | Primer corte de A1–A3, cálculo A3 y checkpoint. |
| `0e09b57` | Derivaciones A1–A3, script A2 y comprobaciones de coordinación. |
| `1cbf399` | Entregas A1–A3 y primeros checkpoints de A4–A6. |
| `fc473c3` | Segundo corte de A4–A6, controles A6, coordinación y preguntas. |

Los informes y checkpoints previos siguen recuperables mediante sus blobs en esos commits. El inventario JSON asociado registra cada versión por archivo, sus SHA y los cuatro checkpoints históricos. No había resultados locales sin commit al recuperar el clon. Las entradas nuevas de esta reanudación deben distinguirse de ese estado inicial.

## Estado efectivo de los seis investigadores

| Auditor | Resultado científico guardado | Pendiente / bloqueo | Última edición publicada |
|---|---|---|---|
| A1 | Auditoría documental de protocolos, cronología, genealogía, manifiestos, verificadores y límites de independencia. | Entrega terminada en su alcance. Prompts efectivos, registros de acceso y cuatro objetos históricos faltantes no pueden reconstruirse sin evidencia adicional. | `0e09b57` |
| A2 | Derivación del contraste continuo y discreto, prueba propuesta de uniformidad de R17/R18 incluso para Gram correlacionado, contraejemplos de alcance y script propio. | Entrega terminada. No volver a investigar la expansión como si no existiera: revisar su argumento al consolidar, separando la reconstrucción A2 del estado abierto de la fuente. No cubre SGD general, borde ni prioridad global. | `0e09b57` |
| A3 | Sonda y rigidez, clases de verdades, límites NTK/μP, RLCT, soporte/borde y separación Bayes–difusión. | Entrega terminada en su alcance. Separación general μP y transferencia a SGD no demostradas. Algunas formulaciones más fuertes y prioridad exacta siguen abiertas. | `1cbf399` |
| A4 | Borde y riesgo, aproximación ReLU, Hopf, autómatas y cota cúbica factorizada, certificados e imposibilidades condicionadas. | Corte parcial. Pendiente explícito: seis comprobaciones y tres direcciones de la exploración, con pruebas adversas y alcance. No repetir la cota cúbica ni la construcción ReLU. | `fc473c3` |
| A5 | Cotejos de flujo, paso finito, Hessiano/RLCT, Ferbach y rigidez ReLU con pasajes. | Corte parcial. Faltan cotejos prioritarios y registro completo de cobertura. Shamir–Yomdin íntegro no se había leído; barrera de acceso, no refutación. | `fc473c3` |
| A6 | Predicciones E3 locales, controles de paso/pesos, sonda, confusores de parada, script y salida. | Corte parcial. Faltan RLCT, visibilidad topológica, exploración, reproducibilidad y comparación de matrices/síntesis. | `fc473c3` |

«En ejecución» en el checkpoint anterior describe un proceso histórico, no una confirmación de actividad actual. La sesión previa terminó interrumpida y registró un límite de uso; eso no es un bloqueo científico. Los seis archivos y auxiliares válidos se conservan íntegros.

## Reanudación autorizada

Se retoman únicamente los pendientes de A4–A6 mediante tres auditores aislados, sin transmitirles conclusiones ajenas. Cada uno lee su propio corte y las fuentes congeladas y escribe en `A<n>_REANUDACION_2026-12-01.md` y auxiliares con su prefijo. No se leen E1–E8 ni `learning-foundations`. No se ejecuta el ciclo original de Leo, no se cambian sus ramas, dependencias o fuentes y no se inicia Lean.

La coordinación conserva los cortes antiguos, revisa los diffs, congela las nuevas entregas en commits antes de comparar y mantiene explícitos desacuerdos entre auditores. Por ejemplo, A2 ofrece una prueba uniforme que A6 todavía no había evaluado: la tabla inicial abreviada de la conversación no debe interpretarse como ausencia de esa derivación. El próximo corte debe registrar los resultados nuevos, cobertura, límites de acceso, matriz y síntesis de coordinación.

## Limitación operativa encontrada al guardar el primer commit

El intento autorizado de `git add` terminó con `Unable to create .git/index.lock: Permission denied`. El índice quedó vacío y `HEAD` local siguió en `fc473c3`; no se intentó cambiar permisos, eludir la restricción ni modificar ramas fuente. La publicación incremental se realiza mediante el conector autorizado de GitHub: crear árbol sobre el padre verificado, crear commit, inspeccionar diferencias y actualizar únicamente `refs/heads/audit/codex` con SHA esperado y sin fuerza. Los nuevos archivos permanecen guardados localmente; los SHA efectivamente publicados y la necesidad de sincronizar este clon se registran en el checkpoint posterior.
