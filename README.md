# lean-gaia

Formalización en Lean 4 de resultados vinculados a *GAIA* (Mahadevan 2024), al
libro *Categories for AGI* (Mahadevan 2026) y al Transformer, trabajando con
agentes. Las reglas, para personas y agentes, están en [AGENTS.md](AGENTS.md).

Ciclo: se aprueba un enunciado → un agente escribe la prueba → se integra sola
si compila sin trampas. Diseño en
[`docs/superpowers/specs/`](docs/superpowers/specs/2026-11-25-ciclo-automatico-design.md).

## Estado

Al 2026-11-25 no hay ningún resultado propio probado. `LeanGaia/` contiene sólo
un control de instalación: dos hechos que Mathlib ya trae, separados en
enunciado y prueba para mostrar la convención.

## Qué hay en el repositorio

| Carpeta | Contenido |
|---|---|
| `LeanGaia/Enunciados/` | Definiciones y enunciados, cada uno una `Prop` con su fuente |
| `LeanGaia/Pruebas/` | Las pruebas |
| [`fuentes/`](fuentes/README.md) | El paper, el libro, el reporte de trabajo y la bibliografía consultada |
| [`notas/libro/`](notas/README.md) | Una nota por capítulo del libro (extracción asistida, sin revisar) |
| [`notas/consultas/`](notas/README.md) | Libro frente a paper; auditoría de `catagi` y de Mathlib |

## De dónde partimos

Detalle en [`notas/consultas/`](notas/consultas/).

- **El libro corrige al paper pero no agrega teoremas sobre el Transformer.**
  Retira o rebaja «retropropagación como coálgebra», «el aprendizaje resuelve
  horns» y el Yoneda métrico; redefine $\mathcal C_T$ (Def. 27) de forma bien
  tipada.
- **`catagi`, la formalización del autor, compila pero no sirve de base.** Sus
  enunciados son mucho más débiles que los del libro: su $\mathcal C_T$ son
  todas las funciones entre arreglos de `Float`, y su funtor de
  retropropagación no involucra derivadas.
- **Mathlib ya tiene** coálgebras de un endofuntor con Lambek, semiconjugación e
  iteradas, punto fijo de Banach, conjuntos simpliciales, horns, cuasicategorías,
  nervio y propiedades de levantamiento.
- **Mathlib no tiene** softmax, atención, `Learn`/`Para` ni retropropagación.

## Qué se quiere probar

Propuesta inicial, sin aprobar. Un objetivo pasa a ser tal cuando su enunciado
está integrado en `Enunciados/`.

### Primera etapa: $\mathcal C_T$, el Transformer como categoría

1. El softmax por filas es compatible con permutaciones:
   $\mathrm{softmax}(PAP^{\top})=P\mathrm{softmax}(A)P^{\top}$.
2. La autoatención es equivariante: $\mathrm{Att}(PX)=P\,\mathrm{Att}(X)$.
3. El bloque sin codificación posicional es equivariante.
4. $\mathcal C_T$ (libro, Def. 27) es una categoría y los bloques son morfismos.

### Después

5. `Learn` con su relación de equivalencia completa y el funtor de
   retropropagación de Fong–Spivak–Tuyéras, con derivadas.
6. Objetivos del reporte de trabajo que no están en Mathlib: compatibilidad
   simplicial–coalgebraica (T2), dinámicas sobre límites (T5), estabilidad ante
   incompatibilidad aproximada (T8). T6, T9 y T10 están sin relevar.

### Ya resuelto en Mathlib

Sirve para practicar el flujo, no como resultado: categoría de coálgebras (T1),
compatibilidad de iteraciones (T3), preservación de puntos fijos (T4),
convergencia por Banach (T7).

## Uso

Instalar [elan](https://lean-lang.org/install/) y, en la carpeta del proyecto:

```
lake exe cache get
lake build
```

La versión de Lean está en `lean-toolchain` (`v4.29.0-rc6`) y la de Mathlib en
`lake-manifest.json` (commit `cd20542ace92`).
