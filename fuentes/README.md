# Fuentes

Los archivos de esta carpeta son copias sin modificar. El análisis va en `notas/`.

## Incluidas como archivo

| Archivo | Referencia | Licencia |
|---|---|---|
| `Mahadevan 2024 - GAIA (arXiv 2402.18732v1).pdf` | S. Mahadevan, *GAIA: Categorical Foundations of Generative AI*, arXiv:2402.18732v1. Enviado a arXiv el 28 de febrero de 2024. La portada y el anuncio están fechados el 1 de marzo de 2024. <https://arxiv.org/abs/2402.18732v1> | CC BY 4.0, según la página de arXiv consultada el 2026-10-30 |
| `Mahadevan 2026 - Categories for AGI (borrador 2026-08-27).pdf` | S. Mahadevan, *Categories for AGI. Volume I of the Categorical AI Research Program*. Borrador del 27 de agosto de 2026; la portada interior dice «First printing, September 2026». 478 pp. | Apache 2.0, declarada en el libro |
| `Reporte sobre GAIA (documento de trabajo).pdf` | «GAIA: estado del arte, problemas abiertos y programa de formalización matemática». Documento de trabajo generado con ChatGPT. Propone los objetivos T1–T10. | Documento de trabajo del proyecto (generado con ChatGPT) |

SHA-256 (primeros 16 caracteres): GAIA `f6862d9ea24fe2ea`, libro `1d0acf834ffebc26`,
reporte `d5359e93c225306d`.

El libro es un borrador: versiones posteriores pueden tener otra numeración. Toda
cita a página o definición se refiere a este archivo.

## Consultadas, sólo con enlace

No se incluyen los archivos porque su licencia de redistribución no fue verificada.

| Referencia | Enlace | Para qué |
|---|---|---|
| B. Fong, D. Spivak, R. Tuyéras, «Backprop as Functor: A compositional perspective on supervised learning», arXiv:1711.10455v3 (2019) | <https://arxiv.org/abs/1711.10455v3> | Categoría `Learn` y funtor de retropropagación |
| A. Vaswani et al., «Attention Is All You Need», NeurIPS 30 (2017), arXiv:1706.03762v7 | <https://arxiv.org/abs/1706.03762> | Definición de la atención y del bloque |

## Código consultado

| Repositorio | Commit | Fecha | Observación |
|---|---|---|---|
| <https://github.com/sridharmahadevan/catagi> | `8ce79cdc9496` | 2026-04-11 | Es el que cita el libro (p. 445). 25 módulos. Auditado en `notas/consultas/02-auditoria-catagi-y-mathlib.md` |
| <https://github.com/sdwfrost/catagi> | `0deaf2a755bf` | 2026-03-24 | Versión anterior, 21 módulos. Es la que cita el reporte. No auditada |
| <https://github.com/leanprover-community/mathlib4> | `cd20542ace92` | — | Revisión fijada en este proyecto y en `catagi` |
