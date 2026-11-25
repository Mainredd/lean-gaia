---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Code Companion and Sample Repository"
parte: "VI — Frontiers of AGI"
paginas: "459–461"
estado: "extracción asistida; sin revisión del tesista"
---

# Code Companion and Sample Repository

> Fuente: Mahadevan, *Categories for AGI*, pp. 459–461. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Presenta un [repositorio pedagógico](https://github.com/sridharmahadevan/Category-Theory-for-AGI-UMass-CMPSCI-692CT) de notebooks, *microdemos* y materiales de curso. A diferencia de Lean, ofrece demostraciones ejecutables, no pruebas matemáticas. A diferencia de CLIFF, aísla construcciones en ejemplos pequeños en vez de integrar un sistema de investigación sobre corpus reales.

## Estructura

- *How This Appendix Differs from the Lean Map* (p. 459).
- *Repository Layout*; *Representative Chapter-to-Notebook Map* (p. 460).
- *How Readers Can Use the Repository* (pp. 460–461); *Suggested Reading* (p. 461).

## Construcciones y ejemplos clave

**Organización (p. 460):** `README.md` da enlaces a Colab y a la instalación local; `notebooks/` contiene experimentos; `lectures/`, materiales semanales; `colab/`, instrucciones de Sudoku GT/DB; `environment.yml`, el entorno local opcional; `data/democritus/manifold.npz`, datos de un ejemplo liviano.

| Tema (p. 460) | Notebook representativo |
|---|---|
| Aprendizaje funtorial; *backpropagation* como funtor en la demo | `week01_backprop_as_functor.ipynb` |
| Yoneda y *attention* | `week02_yoneda_self_attention_demo1.ipynb` |
| Límites, colímites, *pullbacks* y *diagrammatic backpropagation* | `week03_db_colimit_energy.ipynb` |
| *Geometric Transformers* y regímenes de información causal | `week01_lm_causal_leakage_check.ipynb` |
| Extensiones de Kan y completación estructurada | `week05_kan_extension_transformer_demo.ipynb` |
| Haces, coberturas y consistencia en solapamientos | `week07_sheaves_covers.ipynb` |
| Descubrimiento causal, $j$-estabilidad y Kan–Do | `week10_kan_do_rn.ipynb` |
| Coálgebras, URL y estructuras de RL | `week01_coalgebra_demo.ipynb` |
| Geometría relacional y variedades de tipo Democritus | `week13_democritus_manifold.ipynb` |
| *Open games* y economía de la atención | `week13_open_games_attention_economy.ipynb` |

El libro propone elegir el ejemplo más chico que acompañe la lectura de un capítulo y correrlo en Google Colab o en el entorno conda local antes de pasar a los experimentos mayores (pp. 460–461).

## Cautelas del propio autor

Los notebooks permiten inspeccionar ejemplos y hacer ablaciones, pero no constituyen pruebas ni literatura primaria (pp. 459, 461).

## Referencias a trabajos previos

Spivak (2014), Fong y Spivak (2018), Riehl (2017) para el trasfondo matemático (p. 461).
