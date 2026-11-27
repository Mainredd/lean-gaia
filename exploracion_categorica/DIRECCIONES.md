# Direcciones de investigación

## Conclusión

Veo tres direcciones que valen la pena. Ninguna supone que las categorías aporten algo por sí mismas. Las tres están armadas para *averiguarlo*: si la estructura categórica hace trabajo, debería verse en una ablación o en un teorema de caracterización que no salga sin elegir bien los morfismos. **[intuición]**

- **D1. Ablaciones estructurales.** Probar las arquitecturas de inspiración categórica contra versiones con la estructura trivializada. Es barata y decide rápido.
- **D2. Optimizadores como funtores sobre 2-celdas de `Para`.** Clasificar qué optimizadores conmutan con qué reparametrizaciones. Es una caracterización al estilo de Carlsson–Mémoli, donde la clase de morfismos hace el trabajo.
- **D3. Residuos de conmutatividad como señal.** Comparar diagramas elegidos por la estructura con diagramas de control al azar. Verifica si el patrón común a F7, F14 y F16 depende de la estructura o sólo de pedir consistencia.

Descarto, por ahora, seguir con GAIA en su forma estricta: el repositorio ya mostró que sus afirmaciones literales fallan (F15). También descarto buscar «el» teorema que sólo salga con categorías, porque en lo leído no hay indicios de dónde estaría. **[intuición]**

---

## D1. Ablaciones estructurales de arquitecturas categóricas

**La idea.** Para cada arquitectura justificada por una estructura categórica, entrenar también la versión con esa estructura trivializada: haz identidad, vecindarios aleatorios del mismo tamaño, extensión de Kan reemplazada por un promedio local, o atadura de pesos al azar. Después se comparan con el mismo presupuesto.

**Por qué tiene sentido.** Dos trabajos ya hicieron esto y en ambos la estructura no explicó el rendimiento:
- la red con haz identidad iguala a las redes de haces aprendidos en los benchmarks de Bodnar et al. **[conocido: Hernández Caralt et al. 2026, Tabla 1]**;
- 14 variantes de atención rinden igual dentro del ruido de hiperparámetros **[conocido: Khatri et al. 2024, §5]**.

En los dos casos que mejor documentaron los autores, KET y GT-Lite, la ganancia grande viene del régimen de información y no de la estructura, según el propio autor. **[conocido: KET §4.3; libro p. 90]**

**Qué se sabe.** Las comparaciones publicadas de F16 tienen profundidad 2, ancho 256, una semilla y no igualan parámetros. El autor mismo lo advierte. **[conocido: libro p. 90]**

**Primera evidencia.** Indirecta: las dos ablaciones citadas. No corrí ninguna. **[conocido]**

**Riesgos.**
- Un resultado nulo no prueba que la estructura sea inútil; puede faltar escala.
- Elegir «la versión trivial» deja libertad, y hay que fijarla antes de mirar resultados.

**Qué haría falta.**
- Un protocolo escrito de antemano: control trivial, parámetros igualados, al menos 5 semillas, intervalos de confianza.
- Empezar por KET y GT-Lite, que tienen código publicado según el autor (KET §4.1, «supplementary repository»), y por NSD sobre los benchmarks de Platonov et al. (2023).
- Un presupuesto chico de GPU (modelos de 2 a 8 capas).

---

## D2. Optimizadores como funtores: qué reparametrizaciones respetan

**La idea.** En `Para`, una reparametrización Q → P es una 2-celda (F2). Un optimizador es *funtorial* respecto de una clase de 2-celdas si dar el paso en Q y volver da lo mismo que darlo en P. La pregunta es: dada una clase de reparametrizaciones G, ¿qué optimizadores locales son funtoriales respecto de G? Para ciertas G, ¿hay uno solo, a menos de constantes, como *single linkage* en F9?

**Por qué tiene sentido.**
- Es justo el punto donde *Backprop as Functor* falla: su cociente por difeomorfismos no conmuta con el paso de gradiente. **[comprobado: C1]**
- Es el único lugar que encontré donde la estructura de 2-celdas de `Para` tiene contenido no trivial. En F2 los optimizadores *son* 2-celdas. **[conocido: Cruttwell et al. 2021, §6]**
- Es una pregunta de caracterización como la de Carlsson–Mémoli, donde la elección de morfismos hace el trabajo (F9). **[intuición]**

**Qué se sabe.** La invariancia del gradiente natural ante reparametrizaciones es un resultado de geometría de la información (Amari). Hay trabajos de Ollivier sobre métricas invariantes para redes. **[intuición: no los leí en esta exploración; pendiente]** No encontré una clasificación del tipo «el único optimizador de primer orden local y G-funtorial es...». **[intuición: búsqueda no exhaustiva]**

**Primera evidencia.** En regresión lineal con dos parámetros y aritmética exacta (C6):

| Optimizador | Rotación | Escala diagonal | Lineal general |
|---|---|---|---|
| SGD | sí | no | no |
| signSGD | sí | no | no |
| Gauss–Newton | sí | sí | sí |

La rotación de 90° es una permutación con signos, por eso signSGD conmuta. Con una rotación genérica no debería hacerlo. **[comprobado: C6 para la tabla; intuición para la rotación genérica]**

**Riesgos.**
- Que la clasificación ya exista en geometría de la información con otro nombre. Ese es el riesgo principal, y hay que leer a Amari y a Ollivier antes de trabajar.
- Que para las clases interesantes, como las simetrías de reescalado de ReLU, no haya unicidad y el resultado sea una lista.
- Que el lenguaje categórico no agregue nada al enunciado final. Eso no invalida el teorema, pero responde la pregunta central en negativo.

**Qué haría falta.**
1. Revisión bibliográfica: Amari, Ollivier, y la invariancia por escala de Adam y de las normalizaciones.
2. Fijar los axiomas: localidad, primer orden, dependencia sólo del gradiente y de una métrica.
3. Probar casos chicos, como el grupo diagonal positivo y las simetrías de reescalado de ReLU en una capa.
4. Si sale algo, formalizarlo en Lean, donde el repo ya tiene `Para` (fuera de esta carpeta).

---

## D3. Residuos de conmutatividad: ¿importa qué diagrama se impone?

**La idea.** Tres propuestas de este relevamiento comparten un patrón: medir cuánto falla un diagrama en conmutar y usarlo como pérdida o como señal.
- La energía de Dirichlet del haz (F7).
- La *Diagrammatic Backpropagation* del libro de 2026 (F16).
- La consistencia operádica (F14).

La pregunta es si la estructura categórica, es decir *qué* diagramas se eligen, explica el efecto. Para eso se compara el residuo de los diagramas que prescribe la estructura con el de diagramas de control del mismo tamaño elegidos al azar.

**Por qué tiene sentido.** La consistencia operádica es la señal más fuerte que encontré (r ∈ [0,86; 0,94] entre modelos). **[conocido: Bottman et al. 2026, abstract]** Los autores dicen que el operad la sugirió, pero la señal es una brecha composicional por pregunta, una idea previa sin categorías (Press et al. 2023). **[conocido: §1]** Si el efecto viene de pedir *cualquier* consistencia, el operad es una metáfora útil. Si viene de las composiciones que el operad declara legítimas, hay un aporte estructural. **[intuición]**

**Qué se sabe.** No encontré la comparación con diagramas al azar en ninguna de las tres fuentes. **[intuición: no leí completos el anexo de Bottman et al. ni el capítulo 9 del libro; pendiente]**

**Primera evidencia.** Ninguna propia. La crítica a las redes de haces (F7) sugiere que, al menos ahí, la estructura específica importó poco. **[conocido: Hernández Caralt et al. 2026]**

**Riesgos.**
- Definir «diagrama al azar del mismo tamaño» de forma justa no es trivial en el caso de preguntas en lenguaje natural.
- Usar LLMs como objeto de estudio cuesta caro y tiene mucha varianza entre modelos.

**Qué haría falta.**
- Empezar por el código publicado de la consistencia operádica (`github.com/natebottman/operadic-consistency-paper`, citado en el PDF).
- Agregar el control con descomposiciones permutadas o mal tipadas.
- Medir si cae la correlación con la exactitud.
- Un conjunto de QA y 2 o 3 modelos abiertos alcanzan para una primera respuesta.
