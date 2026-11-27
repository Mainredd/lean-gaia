# Fuentes

**Cómo se leyó.** Cada PDF se bajó de arXiv (o de JMLR) y se convirtió a texto con `pdftotext -layout`. Leí el abstract, la introducción, los enunciados citados y las tablas de resultados. Las pruebas completas no las verifiqué salvo donde se indica.

Columna «Estado»:
- **leída**: leí las partes indicadas del PDF.
- **parcial**: leí sólo el abstract o busqué términos en el PDF.
- **pendiente**: no la leí; la conozco por un título, por la búsqueda o por otra fuente.

«Verificado» quiere decir que hice una cuenta propia (C1–C6 en `comprobaciones/`).

## Fuentes primarias leídas

| Ficha | Fuente | Enlace | Partes leídas | Estado |
|---|---|---|---|---|
| F1 | Fong, Spivak, Tuyéras, *Backprop as Functor* (v3, 2019) | https://arxiv.org/abs/1711.10455 | Abstract, §I–III (Def. III.1, Teo. III.2, Ej. III.4), §V (Prop. V.1) | leída; el cociente se verificó (C1) |
| F2 | Cruttwell, Gavranović, Ghani, Wilson, Zanasi, *Categorical Foundations of Gradient-Based Learning* (2021) | https://arxiv.org/abs/2103.01931 | Abstract, §1, Prop. 2.7, §5 (implementación), §6 (comparación con F1) | leída |
| F2 | Ídem, *Deep Learning with Parametric Lenses* (2024, LMCS) | https://arxiv.org/abs/2404.00408 | Abstract y portada | parcial |
| F2 | Gavranović, *Fundamental Components of Deep Learning* (tesis, 2024) | https://arxiv.org/abs/2403.13001 | Sólo la descarga | pendiente |
| F3 | Wilson, Zanasi, *Reverse Derivative Ascent* (ACT 2020) | https://arxiv.org/abs/2101.10488 | Abstract, §1, Props. 7, 9 y 21, §4.2 y Tabla 1 | leída; la Prop. 21 se ilustró (C5) |
| F4 | Gavranović et al., *Position: Categorical Deep Learning…* (ICML 2024) | https://arxiv.org/abs/2402.15332 | Abstract, §1–2, §3 final, §4, Apéndice G (Teo. G.10, Cor. G.11, Conj. G.12) | leída |
| F5 | Fritz, *A synthetic approach to Markov kernels…* (v8, 2020) | https://arxiv.org/abs/1908.07021 | §1 (pp. 2–3), enunciados 14.5, 15.8 y 16.3 | leída (enunciados) |
| F5 | Fritz, Gonda, Perrone, *De Finetti's Theorem in Categorical Probability* (2021) | https://arxiv.org/abs/2105.02639 | Teo. 2.1 y Teo. 4.4 | parcial |
| F5 | Fritz, Rischel, *Infinite products and zero-one laws…* (2020) | https://arxiv.org/abs/1912.02769 | Introducción (Kolmogorov, Hewitt–Savage) | parcial |
| F6 | Cornish, *Stochastic Neural Network Symmetrisation in Markov Categories* (v5, 2025) | https://arxiv.org/abs/2406.11814 | Abstract, §1, Teo. 5.1, Prop. 5.5, Ej. 5.11, §7 | leída; la ec. (43) se verificó (C4) |
| F7 | Bodnar et al., *Neural Sheaf Diffusion* (NeurIPS 2022) | https://arxiv.org/abs/2202.04579 | §2 (Defs. 1–2), §3 (Props. 8–13), enunciados de los Teos. 15–16 | leída; las Props. 9–10 se verificaron (C2) |
| F7 | Hernández Caralt, González i Català, Liò, Bazaga, *On the Necessity of Learnable Sheaf Laplacians* (GRaM @ ICLR 2026) | https://arxiv.org/abs/2603.05395 | Abstract, §1, Defs. 3.1–3.2, Tabla 1 (título) | leída |
| F7 | Hansen, Ghrist, *Toward a Spectral Theory of Cellular Sheaves* (2019) | https://arxiv.org/abs/1808.01513 | Sólo la portada | pendiente |
| F8 | de Haan, Cohen, Welling, *Natural Graph Networks* (NeurIPS 2020) | https://arxiv.org/abs/2007.08349 | Abstract, Teo. 1, §7, Tablas 1–2 | leída |
| F8 | Maruyama, *Categorical Equivariant Deep Learning* (v2, 2025) | https://arxiv.org/abs/2511.18417 | Abstract, §1, enunciados del Teo. 1 y de los Cors. 2–6 | leída (enunciados) |
| F8 | Mašulović, *Coalgebras for categorical deep learning* (2026) | https://arxiv.org/abs/2603.03227 | Abstract | parcial |
| F8 | Shahverdi, Marchetti, Bökman, Kohn, *Identifiable Equivariant Networks are Layerwise Equivariant* (2026) | https://arxiv.org/abs/2601.21645 | Abstract; búsqueda en el PDF (Teo. 4.1, Remark 3.3) | parcial |
| F9 | Carlsson, Mémoli, *Characterization, Stability and Convergence of Hierarchical Clustering Methods* (JMLR 11, 2010) | https://jmlr.org/papers/volume11/carlsson10a/carlsson10a.pdf | Teo. 1 (Kleinberg), Teo. 18 (p. 1451) | leída (enunciados); se verificó con C3 que *complete linkage* viola (II) |
| F9 | Carlsson, Mémoli, *Classifying Clustering Schemes* (2010; FoCM 2013) | https://arxiv.org/abs/1011.5270 | Teo. 6.4 y Obs. 6.5 | leída (enunciados) |
| F9 | Shiebler, *Functorial Manifold Learning* (ACT 2021) | https://arxiv.org/abs/2011.07435 | Abstract, §1, Props. 8–9, §4 y Tabla 1 | leída |
| F10 | Dudzik, Veličković, *Graph Neural Networks are Dynamic Programmers* (NeurIPS 2022) | https://arxiv.org/abs/2203.15544 | Abstract, §7, Tablas 1–2 | leída |
| F10 | Ibarz et al., *A Generalist Neural Algorithmic Learner* (2022) | https://arxiv.org/abs/2209.11142 | §3.2 («Triplet reasoning») y la referencia [57] | leída (ese pasaje) |
| F11 | Khatri, Laakkonen, Liu, Wang-Maścianica, *On the Anatomy of Attention* (2024) | https://arxiv.org/abs/2407.02423 | Abstract y §5 (resultados) | leída |
| F11 | Abbott, Zardini, *FlashAttention on a Napkin* (2024) | https://arxiv.org/abs/2412.03317 | Abstract | parcial |
| F11 | Abbott, Kamiya, Glowacki, Atsumi, *Accelerating ML Systems via Category Theory* (2025) | https://arxiv.org/abs/2505.09326 | Abstract, Lema 1, Teo. 1, §3 | leída |
| F11 | Abbott, Zardini, *Weaves, Wires, and Morphisms* (2026) | https://arxiv.org/abs/2604.07242 | Abstract | parcial |
| F12 | Capucci, Gavranović, Hedges, Rischel, *Towards Foundations of Categorical Cybernetics* (2021) | https://arxiv.org/abs/2105.06332 | Abstract, §1, Prop. 5 | parcial |
| F12 | Hedges, Rodríguez Sakamoto, *Value Iteration is Optic Composition* (2022) | https://arxiv.org/abs/2206.04547 | Abstract, §1 y la discusión de convergencia | leída |
| F13 | Bradley, Terilla, Vlassopoulos, *An enriched category theory of language* (v2) | https://arxiv.org/abs/2106.07890 | Abstract, índice, enunciados de los Teos. 1, 3–6; búsqueda de experimentos (no hay) | leída (enunciados) |
| F14 | Bottman, Liu, Richardson, *Operadic consistency* (2026) | https://arxiv.org/abs/2606.13649 | Abstract, §1 y contribuciones | leída |
| F15 | Mahadevan, *GAIA: Categorical Foundations of Generative AI* (v1, 2024) | `../fuentes/` y https://arxiv.org/abs/2402.18732 | Abstract, §1, §8 (conclusión), lista de enunciados numerados: Teo. 1 Lambek, 2 dual de Lambek, 3 nervio pleno y fiel, 4 flecha universal, Lema 1 Yoneda, 5 universalidad de diagramas, 6 (funtores sobre categorías de elementos), 7 (desigualdades en [0,∞]), 8 Bonsangue et al., 9 Yoneda isométrico, 10–14 adjunciones y límites, 15–17 MacLane–Moerdijk, 18 Avery | leída (enunciados) |
| F16 | Mahadevan, *Categories for AGI*, Vol. I (borrador 2026-08-27) | `../fuentes/` | pp. 88 y 90 cotejadas contra el PDF; búsquedas de términos | parcial; el resto se apoya en la nota del repo `notas/consultas/01-libro-y-paper.md`, sin recotejar |
| F16 | Mahadevan, *Kan Extension Transformers* (v2, 2026) | https://arxiv.org/abs/2605.27259 | Abstract, §4.1–4.4, Tabla 2 | leída |
| F16 | ter Horst, Mahadevan, Zambrano, *Categorical Belief Propagation* (2026) | https://arxiv.org/abs/2601.04456 | Lista de enunciados (Teo. 5.16) | parcial |

## Fuentes citadas sin leer (pendientes)

| Fuente | Dónde aparece | Por qué está |
|---|---|---|
| Cockett et al. 2019, *Reverse derivative categories* | Citada en F2 (Prop. 31) | El resultado se toma de F2 |
| Fong, Johnson 2019, *Lenses and Learners* (https://arxiv.org/abs/1903.03671) | Bajado, no leído | Relación entre aprendices y lentes |
| Hansen, Gebhart 2020, *Sheaf Neural Networks* (https://arxiv.org/abs/2012.06333) | Listado de arXiv | Antecedente de F7 |
| Barbero et al. 2022 (https://arxiv.org/abs/2206.08702) y variantes de haces de 2024–2026 | Listado de arXiv | Estado de F7 |
| Platonov et al. 2023 (https://arxiv.org/abs/2302.11640); Luan et al. 2024 (https://arxiv.org/abs/2409.05755) | Resultados de búsqueda web | Críticas a los benchmarks de heterofilia |
| Morris et al. 2019, *Weisfeiler and Leman go neural* | Ref. [57] de Ibarz et al. | Antecedente de los tripletes (F10) |
| Press et al. 2023, *Compositionality gap* | Citado por F14 | Antecedente de F14 |
| Kim et al. 2023, simetrización probabilística | Citado por F6 | Línea de base de F6 |
| Maruyama [29, 30] | Citado por F8 | Experimentos de las CENN |
| Dudzik et al. 2023, *Asynchronous algorithmic alignment with cocycles* | Citas de F4 | Seguimiento de F10 |
| Shiebler, Gavranović, Wilson 2021, *Category Theory in Machine Learning* (https://arxiv.org/abs/2106.07032) | Bajado, no leído | Panorama general |
| Amari (gradiente natural); Ollivier (métricas invariantes) | DIRECCIONES, D2 | Hay que leerlos antes de D2 |
| DisCoCat / QNLP (Coecke et al., `lambeq`); Tull et al. 2023 (explicabilidad categórica) | Sin ficha | Áreas no cubiertas |
| Mahadevan 2025: *Topos Theory for Generative AI and LLMs* (https://arxiv.org/abs/2508.08293); *Categorical Homotopy Theory for LLMs* (https://arxiv.org/abs/2508.10018); y el resto de sus preprints de 2025–2026 | Listado de arXiv por autor | Estado de F16 |
| Citas de 2025–2026 a F4 (Semantic Scholar, consultado el 2026-11-27) | Listado | Seguimiento de F4 |

## Búsquedas hechas

- API de arXiv (`export.arxiv.org/api/query`): por autor (Gavranović, Mahadevan, Hansen–Ghrist), por título («Markov categories», «sheaf neural networks», «equivariant + categor») y verificación de IDs.
- Semantic Scholar: citas a arXiv:2402.15332.
- Web: seguimiento de *Categorical Deep Learning*; críticas a *Neural Sheaf Diffusion*.
