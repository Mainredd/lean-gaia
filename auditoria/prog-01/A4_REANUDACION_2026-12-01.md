# A4 — Reanudación acotada, 2026-12-01

## Checkpoint 1: delimitación y lectura

- Rama comprobada: `audit/codex`. Se leyeron `AGENTS.md`, `auditoria/AGENTS.md`, `auditoria/prog-01/COORDINADOR.md` y solamente el informe previo propio `A4.md`. Ese informe queda intacto; no se releen sus demostraciones como trabajo nuevo.
- Fuente de este corte: X = `82d21e897ca16466c0068a2c84b87e0ed24f5c55`, exclusivamente `exploracion_categorica/`, leída mediante `git ls-tree` y `git show X:ruta`. P = `c6237d4d9c65824610f57ca6c54c71ae4ea654c8` sólo identifica el trabajo previo.
- Hecho: inventario de los seis scripts C1–C6, lectura completa como texto de sus cuerpos y `salidas.txt`; lectura de D1–D3, RELEVAMIENTO y FUENTES. Los scripts importan únicamente biblioteca estándar, no abren archivos ni lanzan procesos; todavía no se ejecutaron.
- Pendiente de este corte: verificar los seis cálculos, distinguir pruebas de muestras finitas, contrastar en fuentes primarias los puntos matemáticos necesarios y producir argumentos adversos para las tres direcciones. Cobertura bibliográfica centrada en esos nueve ítems; no reauditar las dieciséis fichas completas.
- Bloqueos: ninguno al checkpoint. Si una fuente primaria no resulta accesible, se registrará su límite sin reemplazar lectura por el resumen del relevamiento.
- Comandos ya usados: `git branch --show-current`; `Get-Content -Encoding UTF8 -LiteralPath ...` para las instrucciones y A4; `git ls-tree -r --name-only X -- exploracion_categorica`; `git show X:exploracion_categorica/{DIRECCIONES.md,RELEVAMIENTO.md,FUENTES.md}` y `git show X:ruta` numerado para C1–C6 y salidas. No hubo Lean, entrenamiento, commits ni push.

**Estado de este checkpoint:** trabajo en curso. Las conclusiones científicas se incorporarán debajo; este checkpoint no declara ya verificadas las seis comprobaciones.

## Checkpoint 2: reproducción y límites detectados

Los seis scripts se copiaron desde X bajo nombres `A4_X_c*.py`, después de inspeccionarlos, y se ejecutaron con `python -I`. Los seis terminaron con código 0 y reprodujeron `salidas.txt`; salida persistida en `A4_X_SALIDAS_2026-12-01.txt`. Intérprete: Python 3.11.0rc2. Esto reproduce los cálculos, no convierte búsquedas finitas en teoremas.

Contrastes primarios ya localizados: Fong–Spivak–Tuyéras Def. III.1/Teo. III.2; Bodnar et al. Def. 7/Props. 9–10; Carlsson–Mémoli Teo. 18 y prueba; Cornish Ej. 5.11/ec. (43); Wilson–Zanasi Prop. 21/**Def. 22**, que define una derivada sobre clases booleanas mediante representantes seguros; Martens §12, que distingue invariancia infinitesimal y pasos finitos. La última distinción y la Def. 22 requieren correcciones de alcance, desarrolladas en el corte final. Ningún bloqueo impide cerrar el corte acotado.

## Corte científico final: cobertura y localizadores congelados

**Estado: completadas las seis comprobaciones y la evaluación matemática/metodológica de las tres direcciones dentro del alcance autorizado.** No se entrenaron modelos ni se certificó exhaustividad bibliográfica. Las pruebas anteriores de A4 no se repiten. Las reconstrucciones matemáticas siguientes son del auditor; no se atribuyen como resultados nuevos de las fuentes ni se reclama originalidad.

| ID de este corte | Fuente en X y líneas | Veredicto y severidad del límite |
|---|---|---|
| A4-X-C1 | [c1, 3–30][xc1]; [RELEVAMIENTO, 44–50][xr] | Confirmado: el cociente indicado no soporta el paso euclídeo. Bajo para el ejemplo; evitar universalizar la necesidad de isometría en un modelo particular. |
| A4-X-C2 | [c2, 3–10, 19–29, 58–80][xc2]; RELEVAMIENTO 93–107 | Confirmado en K₂,₂; condicionado a proyección no nula y paso estable. Medio si se interpreta como garantía de clasificación entrenable. |
| A4-X-C3 | [c3, 14–29, 32–68][xc3]; RELEVAMIENTO 118–128 | Confirmado; prueba general de single linkage y contraejemplo sin empates para complete. Bajo: la búsqueda no prueba el teorema de unicidad. |
| A4-X-C4 | [c4, 3–9, 26–52][xc4]; RELEVAMIENTO 85–90 | Confirmada suficiencia; refutada la lectura universal de «falla si γ no es equivariante». Medio. |
| A4-X-C5 | [c5, 1–8, 45–56][xc5]; RELEVAMIENTO 60–65 | Cálculo formal confirmado; comprobación programada más débil que igualdad de polinomios. Medio: falta distinguir la derivada sobre representantes arbitrarios de la definida vía representantes seguros. |
| A4-X-C6 | [c6, 1–13, 39–76][xc6]; [DIRECCIONES, 49–59][xd] | Tabla de las tres matrices confirmada; condicionado al rango completo y ausencia de damping. Medio: columna «Rotación» sólo usa 90°. |
| A4-X-D1 | [DIRECCIONES, 15–36][xd] | Propuesta razonable condicionada a intervención bien definida; no decide utilidad universal. Medio: igualdad empírica no es equivalencia estadística. |
| A4-X-D2 | [DIRECCIONES, 40–70][xd] | Se resuelven casos acotados y se refutan extensiones de invariancia finita y unicidad sin axiomas. Medio; la clasificación completa sigue abierta. |
| A4-X-D3 | [DIRECCIONES, 74–97][xd] | Contraste razonable, pero requiere tipado, métricas y controles semánticos; «mismo tamaño» es insuficiente. Medio. |

[xc1]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/comprobaciones/c1_cociente_fst.py#L3
[xc2]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/comprobaciones/c2_haz_bipartito.py#L3
[xc3]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/comprobaciones/c3_clustering_funtorial.py#L14
[xc4]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/comprobaciones/c4_simetrizacion_estocastica.py#L3
[xc5]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/comprobaciones/c5_derivada_booleana.py#L1
[xc6]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/comprobaciones/c6_invariancia_optimizadores.py#L1
[xd]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/DIRECCIONES.md#L15
[xr]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/RELEVAMIENTO.md#L44

### A4-X-C1: cociente y actualización

La cuenta exacta es `U(1)=8/5` y `f⁻¹(U′(f(1)))=23/20`, con `f(p)=2p`, `a=3`, `b=5`, `ε=1/10`. **No basta en general exhibir que un testigo de equivalencia no conmuta:** podría existir otro testigo entre los aprendices. Aquí queda excluido: preservar la implementación para toda entrada obliga, tomando `a=1`, a `φ(p)/2=p`, luego `φ=f`. Como ese único candidato no preserva la actualización, los aprendices no son equivalentes. Esto sí refuta la buena definición del funtor con el cociente y gradiente euclídeo fijados. [Fong–Spivak–Tuyéras, §II (equivalencia de aprendices), §III antes de Def. III.1 y Teo. III.2](https://arxiv.org/html/1711.10455v3#S3).

En general, para coordenadas `p=Aq`, el covector de pérdida satisface `g_q=Aᵀg_p`. Transportar un paso euclídeo produce `p−εAAᵀg_p`, frente a `p−εg_p`. Para todos los gradientes, la igualdad equivale a `AAᵀ=I`; las traslaciones también se respetan. Para un solo modelo o gradiente pueden darse igualdades accidentales con A no ortogonal: con gradiente siempre paralelo a e₁, `A=diag(1,2)` funciona. Recomendación: distinguir el teorema universal sobre todos los modelos de una prueba puntual. El defecto es una elección de métrica/cociente; no prueba imposibilidad de una semántica composicional.

### A4-X-C2: núcleo, dinámica y observación

El laplaciano sin signos es

```
L = [[ 2, 0,-1,-1],
     [ 0, 2,-1,-1],
     [-1,-1, 2, 0],
     [-1,-1, 0, 2]].
```

Tiene núcleo `span(1,1,1,1)` y espectro `0,2,2,4`, por inspección de las direcciones constante, contraste bipartito y diferencias dentro de cada clase. Con `S=diag(1,1,−1,−1)`, el laplaciano firmado es `SLS`, con núcleo `span(1,1,−1,−1)` e igual espectro. El Euler `I−hL` converge a la proyección ortogonal al núcleo si `0<h<1/2`; el script usa `h=1/8`. Los coeficientes exactos de las dos proyecciones desde x₀ son `9/20` y `3/20`, lo que prueba los límites impresos sin depender del redondeo a 200 pasos. La evolución no es enteramente exacta: c2:58–64 convierte a float.

Contraejemplos al alcance excesivo: para x₀=(1,1,1,1), la proyección al núcleo firmado es cero; con h=1/2 el modo de autovalor 4 oscila y con h>1/2 crece en módulo. La excepción de condiciones iniciales es precisamente la de la [Def. 7 y Props. 9–10 de Bodnar et al., §3.2](https://arxiv.org/html/2202.04579v4#S3.SS2). El script ilustra esas proposiciones, no prueba su generalidad sobre otros grafos y normalizaciones.

Además, S se construye con las clases A y B. Es un testigo existencial de expresividad; no demuestra que un algoritmo pueda aprender el haz sin las etiquetas de prueba. La conjugación `SLS` permite convertir la difusión firmada en la trivial transformando también características y lectura: las observaciones fijadas son parte del problema de separabilidad. Para D1 importa evitar confundir cambio de coordenadas con ablación. Basta álgebra lineal para este observable; los datos del haz también forman un funtor ordinario del poset de incidencias del grafo a espacios vectoriales.

### A4-X-C3: la búsqueda se puede sustituir por argumentos completos

El ejemplo encontrado es válido sin empates: Y está en `0,2,12,15`; X tiene distancias `d₀₁=4,d₀₂=12,d₁₂=10` y se incluye en las primeras tres posiciones. La desigualdad triangular `12≤4+10` se cumple, y las distancias de la imagen son `2,12,10`, todas menores o iguales a las de X. Complete linkage fusiona en X a 0 y 1 a altura 4 y luego a 2 a altura 12. En Y fusiona (0,1) a 2 y (2,3) a 3, y une ambos grupos a 15. Por eso `u_X(0,2)=12<15=u_Y(0,2)`: viola (II). La explicación del docstring con distancias `1,1.5,2` es ilustrativa, no el caso efectivamente producido.

Prueba general independiente: single linkage da `u_SL(x,x′)=min_cadenas max_i d(x_i,x_{i+1})`. Un mapa no expansivo transforma cada cadena en una de costes no mayores, luego no aumenta u_SL. La búsqueda de 20000 ensayos sólo es evidencia accesoria.

También se verifica la unicidad con (I)–(III). Si u es otra ultramétrica de salida, (I)–(II) aplicadas desde un espacio de dos puntos de distancia d(x,y) dan `u(x,y)≤d(x,y)`. La desigualdad ultramétrica a lo largo de cadenas da `u≤u_SL`. Para la inversa, fije `r<u_SL(x,y)` y tome las componentes del grafo de aristas de longitud ≤r. Sus distancias cociente, definidas como mínimos entre componentes, son >r, pero pueden no satisfacer la desigualdad triangular. **No se las usa como métrica.** Elija la métrica equilateral de valor s igual al mínimo de todas las distancias entre componentes; se tiene s>r y el mapa a las componentes es no expansivo. Por (II) y (III), `u(x,y)≥s>r`. Al dejar r subir a u_SL, resulta `u≥u_SL`. [Carlsson–Mémoli, Teo. 18, p. 1451; prueba, pp. 1463–1464; contraejemplo publicado, Remark 20, pp. 1452–1453](https://jmlr.org/papers/volume11/carlsson10a/carlsson10a.pdf#page=27).

La categoría ordinaria de espacios métricos finitos y mapas no expansivos expresa exactamente esta condición; si sólo se dejan isometrías, complete linkage sin empates también las respeta. La clase de mapas es sustancial, la dimensión superior no está requerida por este resultado.

### A4-X-C4: suficiencia no equivale a necesidad puntual

Para un grupo finito, escriba la distribución simetrizada como

`K_x = Σ_g γ_x(g) g_* k_(g⁻¹x)`.

Si `γ_(hx)(hg)=γ_x(g)`, cambiar variable g=ha prueba `K_(hx)=h_*K_x`, para cualquier k. La suma finita prueba directamente el caso del script, además del test exhaustivo de sus 32 pares (g,x). La reconstrucción adversa verifica también una γ no uniforme y dependiente de x que cumple esa ecuación.

La hipótesis no se puede simplemente eliminar de un procedimiento válido para k arbitrario: γ=δ_e deja K=k y puede devolver el k no equivariante del script. Sin embargo, **no es necesaria para un k dado**: si k ya es equivariante, `g_*k_(g⁻¹x)=k_x` para todo g, de modo que cualquier γ_x probabilística produce K=k; por ejemplo k identidad y γ=δ_e. Esto refuta la frase universal leída literalmente en RELEVAMIENTO:90. Recomendación: «sin esa hipótesis la garantía para k arbitrario puede fallar».

El caso auditado tiene H trivial, coset G/H=G y sección identidad. No verifica la biyección natural del Teo. 5.1 para H general ni toda categoría de Markov. El antecedente preciso de la receta es [Cornish v5, Ej. 5.11, ec. (43), p. 39](https://arxiv.org/pdf/2406.11814v5#page=39). Una categoría ordinaria monoidal de conjuntos finitos y matrices estocásticas basta para la cuenta auditada; eso no agota el alcance abstracto de Cornish.

### A4-X-C5: polinomios y funciones booleanas

La identidad `x²=x` como funciones en F₂ y las derivadas formales `0≠1` son correctas. La derivación formal no desciende desde F₂[x] al cociente por `(x²−x)`, pues la derivada de ese elemento del ideal es 1, que no pertenece al ideal. Es una obstrucción a conservar simultáneamente ese cociente y las reglas formales de las compuertas, no a definir cualquier operador sobre funciones booleanas.

El script comprueba la regla de la cadena **después de evaluar** los polinomios en 0 y 1 (c5:54). Dos polinomios distintos pueden pasar ese test; x²+x es un testigo. El auxiliar propio compara coeficientes normalizados y verifica las 256 parejas de polinomios de grado ≤3. Para todo grado, la regla se prueba en cualquier anillo conmutativo: `(q^i)′=i q^(i−1)q′` por Leibniz e inducción, y se suma con los coeficientes de p. Ninguna búsqueda finita reemplaza esta prueba.

Corrección primaria decisiva: [Wilson–Zanasi, §3.1, Lemma 19, Prop. 21, Def. 22 y párrafo inmediatamente posterior](https://arxiv.org/html/2101.10488v1#S3.SS1) **sí definen R sobre clases de circuitos booleanos eligiendo representantes seguros**. Señalan que esa R no convierte BoolCirc en categoría de derivada reversa porque seguridad no es composicional y falla RD.5. Reconstrucción: multiplicación m(x,y)=xy y diagonal Δ(x)=(x,x) son multilineales, pero `m∘Δ=x²=x` en funciones booleanas; derivar el representante reducido da 1, mientras encadenar las derivadas de m y Δ da x+x=0. Recomendación: incorporar esa distinción al resumen F3; el hallazgo x/x² ilustra la dificultad y no agota la solución del artículo.

### A4-X-C6: los grupos exactos y las hipótesis

La regresión usa dos datos con matriz `J=[[3,1],[1,2]]`, determinante 5; `JᵀJ=[[10,5],[5,5]]`, determinante 25. Por tanto no hay regularización ni pseudoinversa en el código ejecutado, pese a la mención de damping en c6:9–11. Para p=Aq con A invertible:

`g_q=Aᵀg`, `G_q=AᵀGA`, `A G_q⁻¹ g_q=G⁻¹g`.

Esto demuestra invariancia **afín exacta** del paso Gauss–Newton con G invertible para todo A, no sólo las tres matrices ensayadas. La demostración vale igualmente con más datos y residuales no lineales al evaluar sus Jacobianos en puntos correspondientes; la reparametrización debe seguir siendo afín para que la actualización aditiva transporte exactamente.

SGD tiene la condición `AAᵀ=I` de C1. signSGD satisface para todos los gradientes `A sign(Aᵀg)=sign(g)` precisamente para matrices de permutación con signos. Una forma de ver la necesidad: el lado izquierdo es el gradiente, fuera de sus hiperplanos de quiebre, de `‖Aᵀg‖₁`; la igualdad impone `‖Aᵀg‖₁=‖g‖₁` por continuidad e integración radial. Las isometrías lineales de la bola ℓ¹ permutan sus vértices ±eᵢ. La suficiencia se comprueba directamente también cuando hay coordenadas cero. Así, 90° no representa todas las rotaciones. En los mismos datos el gradiente es `g=(−43/2,−13)`. Para `A=[[3/5,−4/5],[4/5,3/5]]`, el transporte de la dirección signSGD es `(−7/5,−1/5)`, frente a `(−1,−1)`.

Dos extensiones falsas quedan separadas:

- **Damping euclídeo fijo:** en dimensión 1, J=1, g=1, λ=1 y p=2q, la dirección directa `(G+λI)⁻¹g=1/2`, pero la transportada es `2·(4+1)⁻¹·2=4/5`. Se recupera covariancia si también se transforma el tensor regularizador, no si se reinicia λI en cada carta.
- **Difeomorfismo no lineal, paso finito:** para pérdida `p²/2`, p=q³ sobre (0,∞), p=q=1 y ε=3/10, Gauss–Newton directo da 7/10; en q la dirección es 1/3 y el transporte del nuevo q da `(9/10)³=729/1000`. El campo tangente sí transforma correctamente. La diferencia del paso viene del resto de Taylor de segundo orden.

El segundo límite coincide con el análisis primario de [Martens, §12, ecs. (11) y siguientes, sobre invariancia infinitesimal frente a pasos finitos](https://arxiv.org/html/1412.1193v11#S12). No se atribuye este límite como novedad.

### A4-X-D1: qué puede identificar una ablación

La propuesta experimental queda **condicionada**, no refutada: comparar un operador aprendido con uno fijado puede estimar el efecto de esa intervención en una distribución y presupuesto concretos. No existe una operación universal «quitar las categorías». Los cuatro controles de DIRECCIONES:17 modifican cosas distintas: parámetros, información de vecindad, operador y ataduras. Igualar número de parámetros no iguala clase de funciones ni coste de búsqueda.

Hay respaldo primario parcial para la motivación: [Hernández Caralt et al., §4 y Tabla 1](https://arxiv.org/html/2603.05395v1#S4) informan resultados comparables con ISN en cinco benchmarks; la propia tabla incluye una mejora señalada de Best-SNN en Squirrel (`56.34±1.32` frente a `53.27±2.28`). No es igualdad numérica universal ni una prueba de equivalencia estadística. [Khatri et al., §5, párrafo de resultados posterior a ec. (6)](https://arxiv.org/html/2407.02423#S5) describen resultados comparables de variantes de atención y variación por ajuste de hiperparámetros. Ese contraste no es automáticamente una ablación que elimine estructura categórica: las variantes se generan dentro del mismo formalismo.

Prueba adversa al significado de «trivial»: C2 tiene `L_signado=S L_trivial S`. Si al cambiar el haz se transforman entrada y lectura con S, las predicciones coinciden exactamente. Con entrada y lectura fijadas pueden diferir. Hay que fijar cuál es la intervención antes de atribuir una diferencia a estructura. Además, construir S desde etiquetas desconocidas sólo da un oráculo expresivo; la ablación de un algoritmo necesita una regla de aprendizaje sin información de prueba.

Recomendación acotada: definir un único contraste, mantener idénticos datos accesibles, splits, objetivo y presupuesto de búsqueda, publicar curvas por coste y un margen de equivalencia preespecificado. «Cinco semillas e intervalos» no garantiza poder; un intervalo que contenga cero tampoco prueba equivalencia. No se corrieron entrenamientos. Las afirmaciones de DIRECCIONES:23–25 sobre KET y el libro no se recotejaron en este corte y quedan como evidencia atribuida de X, no confirmación independiente; no son necesarias para los argumentos anteriores. Una conclusión sobre todos los marcos categóricos no se sigue de ninguno de estos experimentos.

### A4-X-D2: clasificación acotada y significado de «funtorial»

El planteamiento necesita separar **semántica de optimizadores como lentes** de **covariancia de una regla respecto de cambios de coordenadas**. [Cruttwell et al., §3.4, Def. 3.11 y Fig. 4](https://arxiv.org/html/2103.01931#S3.SS4) construyen el gradiente como una lente cuya componente de actualización suma la variación al parámetro. Eso no afirma que conmute con todo difeomorfismo de los parámetros; las lentes y el estado auxiliar importan para momentum y Adam. No se identifica una lente de actualización con una mera función Q→P en Smooth.

Para el problema de covariancia de D2, fijados modelos/pérdidas, puede formarse una **categoría ordinaria** cuyos objetos son sus parametrizaciones y cuyos morfismos h preservan el modelo. El funtor subyacente envía cada objeto a su espacio de estados y cada h a su mapa. La ecuación `h∘U_Q=U_P∘h` dice que U es una transformación natural de ese funtor a sí mismo. Que h se denomine 2-celda en Para es compatible con esta presentación: son las flechas de una categoría hom de la bicategoría. Para demostrar un funtor o compatibilidad monoidal con composición de modelos se necesitan además axiomas de identidad, composición y tensor; C6 no los verifica.

Se resuelven tres casos precisos por reconstrucción elemental:

1. **Regla sin memoria, dependiente sólo del covector g, continua en g=0 y covariante bajo todo GL(n): sólo la regla nula.** La covariancia para A=aI pide `a V(ag)=V(g)` para a>0. Si g es fijo, `V(ag)=V(g)/a`; continuidad al tomar a→0 obliga V(g)=0. No se permite dependencia adicional en parámetros, métricas o estado. Esto explica por qué no hay un gradiente intrínseco no trivial a partir de un covector desnudo.
2. **Con métrica G definida positiva, dependencia lineal en g y covariancia GL(n): `V(G,g)=c G⁻¹g`, para n fijo.** Escriba V=B(G)g. En G=I, covariancia ortogonal implica `B(I)=cI`: conmutar con todas las reflexiones de coordenadas elimina términos fuera de diagonal y con todas las permutaciones iguala las diagonales. Para G general, elija A con `AᵀGA=I`; la ecuación de covariancia da `B(G)=c AAᵀ=cG⁻¹`. El dato adicional de linealidad es decisivo. Si se retira, todas las reglas `V=φ(gᵀG⁻¹g)G⁻¹g` son covariantes, para cualquier φ continua adecuada. No hay unicidad a menos de constantes bajo mera localidad y primer orden.
3. **Sólo reescalados diagonales positivos, con acceso al parámetro:** las reglas `V_i(p,g)=p_i²g_i` y `W_i(p,g)=p_i²g_i (p_i g_i)²` son polinómicas distintas y covariantes. Bajo p=Dq, `g_q=Dg_p`, y multiplicar la actualización en q por D recupera exactamente la de p. No son múltiplos constantes entre sí. Esta clase de simetrías permite muchas reglas; una afirmación de unicidad requiere restricciones extra. No se proclama una clasificación completa de las simetrías ReLU acopladas.

Estos resultados resuelven una parte concreta de la pregunta, y C6 resuelve los grupos de los tres métodos lineales bajo sus hipótesis. La clasificación global de optimizadores con memoria, regularización o métricas singulares queda abierta y delimitada. La bibliografía pendiente de X puede reducirse: se consultaron [Ollivier v5, §2.1 y §3.2, incluidas Props. 30–31](https://arxiv.org/html/1303.0818v5#S3.SS2) y Martens §12; ambos contienen teoría de invariancia previa. No se leyó directamente a Amari ni se afirma novedad de las caracterizaciones anteriores.

### A4-X-D3: residuos, tipado y señal de corrección

El patrón común tiene contenido verificable, pero conmutar sólo define residuo cero. Su **magnitud** requiere una métrica, ley de entradas y normalización. Para haces lineales, `E(x)=Σ_e ‖F_(u<e)x_u−F_(v<e)x_v‖²=‖δx‖²` es la forma cuadrática `xᵀLx`. En una arista con mapas identidad, x=(1,0) da E=1. Reescalar la base del espacio de arista por 3 cambia ambos mapas a 3 y E a 9: el diagrama es isomorfo en espacios vectoriales, pero el residuo euclídeo no es invariante. Transportar también la métrica de arista por el factor 1/9 restaura E. Por tanto un control de igual cantidad de flechas puede ganar o perder por simple escala, rango o espectro. La conmutatividad exacta sí se conserva por isomorfismo.

Un control mal tipado no define una composición. Puede implementarse añadiendo adaptadores, pero entonces cambia simultáneamente tipos, compatibilidad semántica y operador: su caída no identifica por sí sola un aporte categórico. Un contraste más preciso permuta composiciones entre tareas con los mismos tipos, profundidad, distribución de dificultad, información, norma del operador y coste de consultas; conserva también puntuador y protocolo de decodificación. Cuando se usa sólo diagnóstico, no entrenamiento, hay que mantener esa diferencia explícita.

Contraejemplo a «consistencia implica corrección»: para operaciones de aridad positiva, un predictor que responde siempre el mismo valor equivocado puede dar la misma respuesta directa y compuesta, por tanto consistencia perfecta y exactitud cero en preguntas cuya respuesta no sea ese valor. Contraejemplo a interpretar correlación como identificación causal: dos respuestas binarias independientes con probabilidad q de acierto tienen acuerdo `q²+(1−q)²`, creciente en q para q≥1/2. Así, diferencias de habilidad entre modelos pueden producir asociación positiva entre acuerdo y exactitud sin selección de diagramas estructurales. Son modelos nulos, no refutaciones de un resultado empírico concreto.

El antecedente consultado se limita a [Bottman–Liu–Richardson, §2.2 Def. 2.3; §3.1; Apéndices A.11 y A.14](https://arxiv.org/html/2606.13649). La fuente pública disponible informa `r∈[0.86,0.94]` para doce modelos/cuatro datasets y controles que usan descomposiciones. No equivale a una prueba de causalidad de operads. Su A.14 también informa sensibilidad al puntuador en DROP: r pasa de 0.86 con su protocolo a 0.37 con el canónico. **El texto público consultado puede ser posterior al que leyó X**: no se atribuyen esos controles adicionales al estado congelado de la exploración, ni se infiere de ellos que el auditor haya reejecutado la evaluación. La identificación con el trabajo de Press en X es una comparación conceptual atribuida, no una igualdad de métricas demostrada aquí.

DIRECCIONES:97 propone 2–3 modelos como primera respuesta. Alcanzan para depurar el procedimiento, no para establecer una correlación entre modelos comparable a la informada: con dos modelos y ambas variables no constantes, Pearson tiene siempre módulo 1; con tres sólo queda un grado de libertad residual en regresión lineal. Deben separarse el contraste por pregunta con incertidumbre agrupada y la generalización a modelos no vistos. Este corte no entrenó ni consultó LLMs para nuevas mediciones, ni verificó las páginas del libro sobre Diagrammatic Backpropagation.

## Suficiencia categórica: conclusión limitada por observables

En C1/C6, matrices, covectores y una métrica permiten todos los cálculos; en C2, una matriz y la lectura fijada; en C3, mapas métricos y caminos; en C4, núcleos estocásticos y acciones; en C5, polinomios, compuertas y el cociente explícito. D2 puede expresarse por naturalidad en una categoría ordinaria de parametrizaciones. D3 usa diagramas ordinarios con norma y medida adicionales. Estas son **codificaciones suficientes para los observables auditados**, sin necesidad de afirmar que eliminan todo valor conceptual de categorías, 2-celdas o estructuras superiores.

La frase «puede enunciarse sin categorías» (RELEVAMIENTO:5) establece traducibilidad, no inutilidad ni falta de guía de diseño. La comparación válida exige fijar estructura retenida, olvido concreto y observable. Una matriz que guarda δ no es un olvido que retenga sólo la dimensión de tallos; un mapa natural con métricas no es el cociente que olvida la métrica. Ninguna de las seis cuentas prueba que toda teoría categórica de aprendizaje sea reemplazable por cualquier categoría ordinaria pobre, ni que exista una barrera que sólo una categoría superior pueda superar. D1 y D3 son propuestas falsables locales si se fijan sus controles; no teoremas universales de necesidad.

## Reproducibilidad, comandos reales y límites de cierre

Auxiliares nuevos, todos dentro de `auditoria/prog-01/` y bajo prefijo A4:

- `A4_X_c1_cociente_fst.py` a `A4_X_c6_invariancia_optimizadores.py`: copias exactas del texto de X, con LF y UTF-8 sin BOM.
- `A4_X_SALIDAS_2026-12-01.txt`: reproducción de las seis salidas.
- `A4_COMPROBACION_ADVERSA_2026-12-01.py`: reconstrucción propia con aritmética racional; no escribe archivos ni importa dependencias externas.
- `A4_COMPROBACION_ADVERSA_SALIDA_2026-12-01.txt`: salida de esa reconstrucción; final `ALL A4 EXACT CHECKS PASSED`.

Comandos de ejecución: `python --version` (3.11.0rc2); `python -I auditoria/prog-01/A4_X_<nombre original>.py` para cada uno de los seis; `python -I auditoria/prog-01/A4_COMPROBACION_ADVERSA_2026-12-01.py`. Todos devolvieron 0. Las copias se generaron con `git show 'X:exploracion_categorica/comprobaciones/<nombre>'` y `[IO.File]::WriteAllText(..., [Text.UTF8Encoding]::new($false))`; las salidas se persistieron del mismo modo. `Compare-Object` entre `git show X:exploracion_categorica/comprobaciones/salidas.txt` y la salida nueva no produjo diferencias.

Verificación de objetos: `git rev-parse '82d21e897ca16466c0068a2c84b87e0ed24f5c55^{commit}'` y `git rev-parse 'c6237d4d9c65824610f57ca6c54c71ae4ea654c8^{commit}'` devolvieron exactamente los SHA esperados. **Error de comando registrado:** la primera llamada dejó `^{commit}` sin comillas; PowerShell interpretó las llaves y Git falló con `ambiguous argument 'YwBvAG0AbQBpAHQA'`. Se corrigió citando el argumento; no hubo cambios de objetos, refs ni archivos por ese error. `git branch --show-current` volvió a devolver `audit/codex`.

Integridad del informe previo: `git diff --exit-code -- auditoria/prog-01/A4.md` devolvió 0; `git hash-object auditoria/prog-01/A4.md` y `git rev-parse HEAD:auditoria/prog-01/A4.md` coincidieron en `1b6b6310794ed906e0e2d894683fd8741a888ab3`. No se modificó A4.md.

Verificación final de las copias: para cada uno de los seis nombres se comparó `git hash-object auditoria/prog-01/A4_X_<nombre>` con `git rev-parse X:exploracion_categorica/comprobaciones/<nombre>`. Coincidieron los seis blobs, por tanto son copias byte a byte, no sólo transcripciones equivalentes. `git diff --check -- auditoria/prog-01` devolvió 0 para cambios rastreados; los diez archivos A4 nuevos siguen sin agregar al índice. No se usa ese diff como validación de contenido de archivos nuevos: su verificación es la lectura y las ejecuciones descritas.

Las consultas externas fueron accesos a fuentes públicas por títulos/IDs públicos de papers; no se enviaron documentos privados. Se usó `web.run open/find` sobre los enlaces primarios anteriores. El HTML de Cornish v5 devolvió timeout dos veces; su PDF sí fue accesible y se leyó el pasaje citado. La primera URL ensayada de JMLR para Ollivier no fue accesible; se usó arXiv v5. No se leyó bibliografía completa, no se verificaron todas las fichas F1–F16 ni réplicas posteriores. Los enlaces HTML sin versión de D1/D3 describen la fuente pública consultada el 2026-12-01 y no congelan el estado bibliográfico que leyó X.

**Pendientes delimitados, sin bloquear este corte:** entrenamientos de D1/D3; validación de KET/libro; clasificación de optimizadores con estado o métricas singulares; prioridad bibliográfica de las caracterizaciones elementales. No se hicieron formalizaciones Lean, cambios de dependencias, commits ni push. El coordinador conserva la responsabilidad exclusiva de congelar, revisar diffs y publicar.
