# Estado recuperable de la auditoría PROG-01

La rama de trabajo y publicación es `audit/codex` de `Mainredd/lean-gaia`. La base de coordinación es `822e4185e3888db8853b6bf413e7602710ad4179`. El directorio exclusivo de escritura y publicación es `auditoria/prog-01/`.

## Fuentes

- Programa explicativo, `c6237d4d9c65824610f57ca6c54c71ae4ea654c8`.
- Exploración categórica, `82d21e897ca16466c0068a2c84b87e0ed24f5c55`.

Se descargaron explícitamente ambos SHA como objetos en el clon dedicado a la auditoría. Se verificaron los SHA y se leen por `git show SHA:ruta`. El protocolo y las misiones están en [COORDINADOR.md](COORDINADOR.md). Los repositorios e informes de E1–E8 quedan fuera de las fuentes autorizadas. Cada auditor trabaja en su propio informe y los auxiliares con su prefijo.

## Punto de reanudación

| Auditor | Archivo persistente | Estado y próximo corte |
|---|---|---|
| A1 | [A1.md](A1.md) | En ejecución. Cronología, manifiestos y límites de proveniencia; completar la reconstrucción y el registro de comandos. |
| A2 | [A2.md](A2.md) | En ejecución. Derivación discreta volcada; completar análisis de flujo e incluir comprobaciones. |
| A3 | [A3.md](A3.md) | En ejecución. Derivación de sonda, rigidez y RLCT en preparación; incorporar controles y contraejemplos. |
| A4 | A4.md | Pendiente de plaza. Borde, ReLU, autómatas, certificados y suficiencia categórica. |
| A5 | A5.md | Pendiente de plaza. Cotejo de fuentes primarias y originalidad. |
| A6 | A6.md | Pendiente de plaza. Diseño experimental, síntesis y reproducibilidad. |

Hay tres plazas disponibles para auditores además de la coordinación. Registrar cada nuevo archivo al iniciarse una plaza y hacer commits incrementales a medida que haya cortes aptos. Antes de comparar, congelar los seis informes y sus auxiliares en commits y registrar sus identificadores. Después completar la matriz, las discrepancias, las referencias, el informe consolidado y las preguntas. Los experimentos nuevos son comprobaciones aisladas. Toda formalización requiere decisión humana.

Para recuperar el estado, verificar primero `git status --short --branch`, `git branch --show-current` y `git log --oneline -- auditoria/prog-01`. Comprobar cada SHA con `git rev-parse --verify SHA^{commit}` y, si falta, hacer `git fetch --no-tags origin SHA`. Leer este archivo y el último corte de cada informe. Cualquier edición local posterior al último commit puede recuperarse dentro del clon mediante `git status`; la publicación se verifica comparando `git rev-parse HEAD` con `git ls-remote origin refs/heads/audit/codex`. Publicar con el refspec explícito `HEAD:refs/heads/audit/codex`. Evitar que queden en el índice cambios fuera de esta carpeta. El protocolo excluye PR, issues, etiquetas y auto-merge.
