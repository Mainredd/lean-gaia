# Estado recuperable de la auditoría PROG-01

> Actualización de reanudación, 2026-12-01: consultar [CHECKPOINT_2026-12-01.md](CHECKPOINT_2026-12-01.md) y [INFORME_CONSOLIDADO.md](INFORME_CONSOLIDADO.md). El contenido que sigue conserva el corte histórico anterior; sus estados «en ejecución» no describen los procesos actuales.

La rama de trabajo y publicación es `audit/codex` de `Mainredd/lean-gaia`. La base de coordinación es `822e4185e3888db8853b6bf413e7602710ad4179`. El directorio exclusivo de escritura y publicación es `auditoria/prog-01/`.

## Fuentes

- Programa explicativo, `c6237d4d9c65824610f57ca6c54c71ae4ea654c8`.
- Exploración categórica, `82d21e897ca16466c0068a2c84b87e0ed24f5c55`.

Se descargaron explícitamente ambos SHA como objetos en el clon dedicado a la auditoría. Se verificaron los SHA y se leen por `git show SHA:ruta`. El protocolo y las misiones están en [COORDINADOR.md](COORDINADOR.md). Los repositorios e informes de E1–E8 quedan fuera de las fuentes autorizadas. Cada auditor trabaja en su propio informe y los auxiliares con su prefijo.

## Punto de reanudación

| Auditor | Archivo persistente | Estado y próximo corte |
|---|---|---|
| A1 | [A1.md](A1.md) | Entregado. Cronología, manifiestos, límites de proveniencia y comandos. |
| A2 | [A2.md](A2.md), [script](A2_comprobaciones.py) | Entregado. Derivaciones L3-R17, L5-C04, L5-C07 y comprobaciones. |
| A3 | [A3.md](A3.md), [script](A3_calculos.py) | Entregado. Sonda, rigidez, contraejemplos, RLCT y comprobaciones. |
| A4 | [A4.md](A4.md) | En ejecución. Borde, riesgo, construcción ReLU y Hopf escritos. Avance sobre sincronización factorizada en preparación. |
| A5 | [A5.md](A5.md) | En ejecución. Cotejo de fórmulas de flujo y paso discreto, rigidez ReLU, Ferbach y RLCT. Continúa con pasajes de fuentes y registro de pendientes. |
| A6 | [A6.md](A6.md), [script](A6_controles.py), [salida](A6_controles.salida.txt) | En ejecución. Checkpoint de escala E y comprobaciones aisladas. Continúa con comparación de síntesis, especificación experimental y derivaciones. |

Hay tres plazas disponibles para auditores además de la coordinación. Se ejecutó la primera tanda en paralelo y se abrió cada plaza de la segunda al terminar un auditor. Cortes publicados en `audit/codex`: `52cc72e` (primer corte recuperable), `0e09b57` (primeras derivaciones), `1cbf3992c25fcc0fbd24427ee8798d747318782f` (entregas A1–A3 y checkpoints de los seis). El corte que incorpora esta actualización incluye nuevos resultados de la segunda tanda. La coordinación verificó los núcleos lineales de L3, obtuvo cotas para velocidad intermedia y coherencia, comprobó la agudeza de fibra y Codazzi, y registró un contraejemplo sobre el exponente conjunto de C65. El desarrollo y los comandos están en [COMPROBACIONES_COORDINACION.md](COMPROBACIONES_COORDINACION.md). Hay un borrador de [preguntas y recomendaciones](PREGUNTAS_Y_RECOMENDACIONES.md). Antes de comparar entregas, congelar los seis informes y sus auxiliares en commits y registrar sus identificadores. Después completar la matriz, las discrepancias, las referencias, el informe consolidado y las preguntas. Toda formalización requiere decisión humana.

Para recuperar el estado, verificar primero `git status --short --branch`, `git branch --show-current` y `git log --oneline -- auditoria/prog-01`. Comprobar cada SHA con `git rev-parse --verify SHA^{commit}` y, si falta, hacer `git fetch --no-tags origin SHA`. Leer este archivo y el último corte de cada informe. Cualquier edición local posterior al último commit puede recuperarse dentro del clon mediante `git status`; la publicación se verifica comparando `git rev-parse HEAD` con `git ls-remote origin refs/heads/audit/codex`. Publicar con el refspec explícito `HEAD:refs/heads/audit/codex`. Evitar que queden en el índice cambios fuera de esta carpeta. El protocolo excluye PR, issues, etiquetas y auto-merge.
