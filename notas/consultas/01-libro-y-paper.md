# El libro *Categories for AGI* frente al paper GAIA

Fecha: 2026-11-25. Fuentes: los dos PDF de `fuentes/`.

**Alcance.** Es un mapa de trabajo, no una auditoría. Se apoya en búsquedas de
texto sobre el libro, en las notas de extracción de `notas/libro/` (sin revisión
humana) y en la lectura completa de las notas de los capítulos 03, 06 y 08. Las
filas marcadas con † salen sólo de resúmenes de extracción, sin cotejo contra el
PDF. Los códigos E*n* remiten al registro de posibles errores del paper que se
lleva en el vault de la tesis y no está en este repositorio.

## 1. ¿El libro reemplaza al libro que anunciaba GAIA?

**Lo que dicen las fuentes.**

- El paper anuncia un libro: «This is a preliminary draft of a forthcoming book»
  (portada) y «a condensed version of a forthcoming book» (§1).
- El libro no se presenta como ese libro. El prefacio lo hace nacer del curso
  CMPSCI 692CT *Category Theory for AGI* (UMass Amherst, primavera de 2026). Es
  el «Volume I of the Categorical AI Research Program».
- El libro cita al paper como obra aparte: «Mahadevan [2024a] develops the
  higher-order architecture pursued later in this book» (p. 67); «The larger
  generative-AI architecture appears in Mahadevan [2024a]» (p. 75).
- La palabra «GAIA» aparece en pp. 54–55 y en una figura de p. 87; el resto son
  citas a [2024a] (pp. 67, 69, 75, 93).

**Interpretación.** Cumple la función tutorial anunciada y reutiliza material
del paper, pero no es «el libro de GAIA»: las tres capas ya no organizan el
texto. No reemplaza formalmente al paper; arXiv listaba sólo la v1 el 2026-10-30.

## 2. ¿El autor sigue con GAIA? ¿Hay una arquitectura que ande mejor?

El libro no anuncia ni que la abandone ni que la continúe. Lo que sigue es
inferencia.

- La bibliografía del libro lista unos quince trabajos del autor de 2025–2026
  (topos causal, *j*-do-calculus, DEMOCRITUS, CSQL, ODYSSEY, PROMETHEUS, entre
  otros). Ninguno lleva GAIA en el título. Esos trabajos no fueron leídos.
- Los volúmenes anunciados (nota al margen, p. 20) se titulan *Machine Learning
  from Enforcing Compositionality* e *Infinitesimal Creativity*.
- La capa simplicial, los horns y el lifting pasan al Geometric Transformer como
  plantilla de diseño.

GAIA nunca fue una arquitectura implementada, así que no hay comparación directa
posible. El libro sí implementa Geometric Transformer (GT), Kan Extension
Transformer y TopoCoend, y los compara con un Transformer común. †

- WikiText-103, régimen causal estricto: perplejidad de test 232,7 (Transformer)
  contra 215,4 (GT–Lite), con profundidad 2 y ancho 256. El libro pide
  repeticiones e intervalos de confianza antes de concluir. †
- El baseline autorregresivo gana en PTB; una variante Kan gana en WikiText-2 y
  WikiText-103. †
- Las perplejidades cercanas a 1 se atribuyen a fuga de tokens futuros. †
- En MovieLens no mejora a la ablación. †

Cautela del propio autor: GT es «finite approximation to that design target, not
an instance of the Yoneda lemma by definition».

## 3. Afirmación por afirmación

| Afirmación del paper | Qué da el libro | Balance |
|---|---|---|
| Categoría de Transformers $\mathcal C_T$ (Def. 32; E4, E36, E37) | Def. 27, p. 62: objetos $\mathbb R^{n\times d}$, morfismos $\mathcal C_T(d,e)=\{f:\mathbb R^{n\times d}\to\mathbb R^{n\times e}\mid f(PX)=Pf(X)\}$, composición usual. Advierte que una familia de ancho o profundidad fijos no tiene por qué ser cerrada | Reemplazo bien tipado pero más débil: es una categoría ambiente. La equivarianza del bloque queda en esbozo |
| Bloque Transformer (Def. 31; E35) | Def. 26, pp. 61–62, «position-free block», sin dimensiones de matrices | Reformulado |
| Retropropagación como coálgebra (Defs. 11–12; E9, E15, E17) | No aparece. Queda el funtor de Fong–Spivak–Tuyéras, con la prueba remitida a ellos (p. 67) | Sin reemplazo |
| Transformers como coálgebras (E33) | No aparece | Sin reemplazo |
| `Param` (Def. 6; E10) | `Para`, Def. 32, p. 66 | Reformulado. Hay un posible error nuevo, ver §4 |
| Orden cero ($U^0_I$; E16) | Un párrafo sin fórmulas, p. 67 | Rebajado |
| La retropropagación resuelve horns | Pp. 87–89: «This analogy does not identify gradient descent with a horn filler, and universal approximation of functions does not establish a simplicial lifting property». En su lugar, *Diagrammatic Backpropagation*: una pérdida que penaliza residuos de ecuaciones entre caminos | Retirado; reemplazo ingenieril |
| Solución única de horns (E3) | P. 89: relleno único sólo para 2-horns interiores del nervio; los exteriores se relacionan con invertibilidad; «GT does not claim either property» | Corregido |
| Lambek explica la convergencia (E19) | P. 425: «Neither final-coalgebra existence nor a computational procedure for finding it follows for an arbitrary endofunctor». La convergencia va por Banach (Teorema 29), para un MDP finito con descuento | Corregido, pero en otro problema: iteración de valor, no entrenamiento por gradiente |
| Yoneda caracteriza los bloques | «GT Yoneda heuristic»: objetivo de diseño | Rebajado a heurística. Queda un problema de tipos en $D_x\Rightarrow D_y$ (p. 82) |
| Yoneda métrico (§6.7; E61–E68) | No aparece ni «metric Yoneda» ni Bonsangue. Sí Defs. 28–29: categoría de caminos enriquecida en $([0,1],\le,\cdot,1)$ | Ver §5 |
| Conexión de Galois (E72) | Teorema 4, p. 209: el adjunto izquierdo preserva supremos | Corregido |
| Adjunción estadístico–causal (E74) | P. 210, propuesta programática | Sin avance |
| Extensiones de Kan como mecanismo | P. 128: la extensión derecha por la inclusión ingenua de prefijos da el objeto cero en $\mathbf{Vect}$ † | Resultado negativo; lo no trivial queda como programa |
| Erratas simpliciales | E26 y E30 siguen en pp. 85–86; E25 corregida | — |

## 4. Posible error nuevo en `Para` (sin auditar)

Marcado por un agente en la nota del capítulo 06 (pp. 65–67): los
difeomorfismos arbitrarios de parámetros no entrelazan la actualización
$p-\epsilon\nabla_pE_I$. Contraejemplo propuesto: $I(p,a)=p$, $I'(p',a)=p'/c$.
Falta revisarlo contra el texto.

## 5. Caminos enriquecidos y espacios de Lawvere (deducción propia)

La Def. 28 toma strings como objetos y
$\mathcal L(x,y)=\sup_\pi\prod_{e\in\pi}P(\cdot\mid\cdot)$, con
$\mathcal L(y,z)\,\mathcal L(x,y)\le\mathcal L(x,z)$. Como $-\log$ es un
isomorfismo de preórdenes monoidales entre $([0,1],\le,\cdot,1)$ y
$([0,\infty],\ge,+,0)$, esto es un espacio métrico generalizado de Lawvere,
asimétrico. La idea de §6.7 del paper sobrevive así con una construcción
concreta, pero habla de distribuciones de próximo token, no de la atención
$QK^{\top}$. El libro no hace esta observación.

## 6. Balance

El libro gana en corrección y pierde en ambición. Los teoremas con prueba
completa son estándar o de causalidad y decisión; para el Transformer no hay
ninguno. Las tres afirmaciones centrales del paper sobre el Transformer (es una
coálgebra, aprende resolviendo horns, Yoneda caracteriza sus bloques) quedan sin
argumento y sin sustituto equivalente.

Lo que queda sin hacer en ambas fuentes: $\mathcal C_T$ con la prueba de
equivarianza completa, y qué estructura adicional distingue a los bloques dentro
de la categoría ambiente.
