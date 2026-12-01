# A5 — Reanudación bibliográfica, 2026-12-01

## Checkpoint 1 (inicio)

Rama comprobada: `audit/codex`. Se leyeron `AGENTS.md`, `auditoria/AGENTS.md`, `auditoria/prog-01/COORDINADOR.md` y exclusivamente el informe propio previo `A5.md`. Este último queda intacto. No se leyeron informes A1–A4/A6, E1–E8 ni `learning-foundations`. No se ejecutó código de las fuentes auditadas.

Fuentes fijadas: **P** = `c6237d4d9c65824610f57ca6c54c71ae4ea654c8`; **X** = `82d21e897ca16466c0068a2c84b87e0ed24f5c55`. Se consultan objetos por `git show SHA:ruta`, sin cambiar ramas ni consultar `main` móvil.

El corte anterior cubrió Li y colaboradores, Barrett–Dherin, Ferbach, la cota Hessiana y la rigidez ReLU. No se repetirán esos cotejos. Shamir–Yomdin sigue con acceso parcial al resumen: el texto completo todavía no acredita lectura. Una URL válida tampoco acredita prioridad.

Objetivos de este corte finito: (i) cotejos exactos nuevos sobre RLCT/Bayes frente a SGD y sobre la sonda de ruido; (ii) registrar cobertura y límites de autómatas; (iii) poner límites bibliográficos concretos a D1–D3 de X, dando prioridad a antecedentes declarados pendientes. Cada lectura distinguirá acceso completo, pasajes efectivamente leídos y prueba cotejada. La prioridad global permanece abierta.

Lectura inicial nueva: `X:exploracion_categorica/DIRECCIONES.md` y `FUENTES.md`. D2 declara expresamente pendientes Amari/Ollivier; D3 no leyó completo el anexo de consistencia operádica ni el capítulo 9; D1 reconoce controles de escala y de presupuesto pendientes. Las lecturas del dictamen de P se harán por segmentos, pues una salida larga del terminal quedó truncada y no cuenta como lectura íntegra.

## Checkpoint 2 — Corte de resultados y alcance

Hay cotejos nuevos con pasajes primarios de Watanabe (2010 y 2012), Aoyagi (2024), Aoyagi–Watanabe (2005), Lau et al., Mandt et al., Voigtlaender, Lee et al. (2019), Ananichev, Amari (1996), Ollivier, Hernández Caralt et al., Khatri et al. y Bottman et al. **Acceder a un PDF completo significa que se pudo consultar el documento, no que se leyera íntegro ni que se verificara toda su prueba.** Los localizadores efectivos figuran abajo; no se atribuye lectura completa de ninguna monografía. Las búsquedas externas usaron sólo títulos y temas públicos.

### A5-R01 — RLCT y error bayesiano: antecedente confirmado, alcance condicionado

**Severidad:** media, por alcance. **Claims:** `L4-C07/C08`; [P:L4 claims, ll.59–75][P-L4-C07].

Watanabe 2012, §3, condiciones (1)–(4), pp.6–7, y teorema 2, p.9, da la expansión de energía libre con RLCT y multiplicidad. Exige dominio compacto semianalítico con interior, prior analítico no negativo por factor suave positivo, analiticidad en un espacio (L^s), (s\ge6), y control local (E f\ge c E f^2). La expansión corresponde a una integral de verosimilitud; no describe la distribución de un optimizador. [Texto primario, teorema 2](https://arxiv.org/pdf/1208.6338#page=9).

Watanabe 2010, versión **JMLR** pp.3576–3577 (§2.3.1), exige (s\ge8). En p.3585, teorema 2 y ecuación **(34)**, para (\beta=1), (E[B_g(n)]=\lambda/n+o(1/n)), con (B_g) definido por la pérdida logarítmica del **predictivo posterior** menos su valor óptimo. Se leyeron también sus definiciones (§2.2) y la demostración de ese teorema. La ficha de P cita la numeración (99) de otra edición; no debe buscarse (99) en JMLR. No identifica esa magnitud con el MSE de un punto elegido por SGD. [JMLR, pp.3584–3585](https://www.jmlr.org/papers/volume11/watanabe10a/watanabe10a.pdf#page=14).

**Recomendación:** conservar el antecedente y fijar edición, observable y estimador en cualquier uso explicativo. No hay novedad atribuible a estas asintóticas generales.

### A5-R02 — La condición bayesiana pendiente de C26 admite cierre directo

**Severidad:** media, reducción concreta de un pendiente. **Estado:** confirmado para la condición (4), con derivación propia. **Claim:** `L4-C26`, [P:L4 informe, ll.529–550][P-L4-C26].

El modelo declarado es (x\sim N(0,1)), (y=cx+e), (e\sim N(0,1)) independiente, predictor (s x), (s=\langle a,b\rangle). Sea (\delta=s-c). La razón logarítmica respecto de la verdad es

\[
f(x,y;w)=\log\frac{p_c(y\mid x)}{p_s(y\mid x)}
=-\delta x e+\tfrac12\delta^2x^2.
\]

Por independencia, (Ee=0), (Ex^2=Ee^2=1), (Ex^4=3),

\[
K(w)=Ef=\frac{\delta^2}{2},\qquad
Ef^2=\delta^2+\frac34\delta^4=2K+3K^2.
\]

Por tanto, en (K\le\epsilon_0), (K\ge(2+3\epsilon_0)^{-1}Ef^2). Ésta es precisamente la condición (4) pendiente en ll.547–548. La razón logarítmica es un polinomio en parámetros con coeficientes gaussianos que tienen todos los momentos; la analiticidad (L^8) tampoco presenta una obstrucción aquí. La bola y el prior uniforme satisfacen las condiciones de dominio y factorización tomando la densidad constante **sobre** el dominio, sin exigir que el indicador de la bola sea analítico fuera de él. La verdad realizable tiene distribución óptima única.

**Límite:** se cierra la comprobación estadística para ese modelo y esos priors, no la prioridad de `C76` global ni un resultado sobre SGD. Dados los valores (\lambda,m) de la fuente, el paso a (E[B_g]=1/(2n)+o(1/n)) queda justificado por R01. El cálculo no ejecuta ningún código auditado.

### A5-R03 — Primarios antes pendientes: Aoyagi 2024 y Aoyagi–Watanabe 2005

**Severidad:** media, originalidad y procedencia. **Claims:** `L4-C24/C26/C64`, [P:L4 claims, ll.212–236][P-L4-C24]; [P:L4 C64][P-L4-C64]. **Estado:** antecedente directo confirmado para las fórmulas, condicionado en el traslado literal del prior.

Se accedió por la página universitaria de la autora al artículo de **2024** completo. Se leyeron §3, teorema 1, observación 1, ejemplo 1 (p.3), y teorema 2 (pp.3–4). Son productos de matrices lineales, ruido gaussiano, densidad óptima esencialmente única y prior (C^\infty) de soporte compacto positivo en el punto relevante. Para entrada/salida escalar y verdad (c\ne0), rango (r=1), (H^{(1)}=H^{(L+1)}=1), la observación 1 da (\lambda=1/2,m=1), independiente de los anchos. La existencia de fórmula de `C24` ya puede cotejarse en el primario, no sólo en la reproducción de Lau. No se verificó toda la resolución de §4. [Aoyagi 2024, p.3](https://www2.math.cst.nihon-u.ac.jp/aoyagi/wp/wp-content/uploads/2025/02/neuralnet.pdf#page=3).

También se accedió al **2005** original alojado por la autora. Se leyeron §4, pp.927–928: covarianza de entradas positiva definida, ruido gaussiano y prior suave compacto positivo; lema 1 con su prueba y el **Main Theorem**. Sustituir (M=N=1,H=h,r=1) da (\lambda=1/2,m=1). Para (r=0,h=1), caso (1b), (\lambda=1/2,m=2); para (h=2), caso (1a), y (h>2), caso (4), (\lambda=1/2,m=1). Son los valores de C26. El prior uniforme cortado por una bola no es literalmente el prior suave del teorema; para transferir multiplicidades se necesita el argumento local y el soporte indicado en P. No se leyó toda la prueba por blow-ups. [Aoyagi–Watanabe, pp.927–928](https://trout.math.cst.nihon-u.ac.jp/~aoyagi.miki/neural.pdf#page=4).

**Recomendación:** el cálculo escalar de C26 no debe contarse como fórmula de RLCT nueva; puede conservarse su presentación y la comprobación R02. `C64` refuta aditividad universal mediante un caso particular, sin establecer una ley general para composiciones. El cotejo literal de `C76` con la monografía de 2009 continúa abierto.

### A5-R04 — Bayes, estimación del LLC y SGD requieren tres afirmaciones distintas

**Severidad:** alta si se usa como puente ya demostrado; **estado:** puente no verificado. **Claims:** `L4-C22/C23/C25`; [P:L4 C25, ll.283–303][P-L4-C25].

Lau et al., v2 (2024), apéndice A, pp.14–15, ecuaciones (18)–(19), da (\lambda=\inf_{P\in W_0}\lambda(P)), bajo sus hipótesis y prior positivo. El apéndice C, pp.16–17, prueba invariancia local por cambios suaves invertibles que preservan la pérdida, mediante comparación de jacobianos; se requiere trabajar en un entorno local con cotas positivas. §4.2–4.4, pp.6–7, usa posterior **localizado y temperado**, (\beta=1/\log n), y SGLD como muestreador para estimar una esperanza. Esa implementación no prueba que la ley estacionaria del SGD de entrenamiento sea el posterior ni que seleccione el RLCT mínimo. [Lau et al., §§4.2–4.4 y apéndices A/C](https://arxiv.org/pdf/2308.12108#page=6).

Mandt–Hoffman–Blei, JMLR 2017, §3.2, pp.6–8, hipótesis A1–A4, aproxima el ruido por gaussiano de covarianza constante, desprecia discretización y exige pérdida local cuadrática con Hessiano **positivo definido**. Su teorema 1, pp.10–11, ajusta el paso constante para minimizar KL entre una estacionaria gaussiana aproximada y el posterior gaussiano. Se leyeron las hipótesis, ecuación de covarianza y prueba del teorema 1. La hipótesis de Hessiano excluye la singularidad central de C25. No prueba el exponente iterado de subniveles propuesto allí, ni el caso de difusión reflejada con ruido dependiente del Hessiano. [Mandt et al., §§3.2–4.1](https://jmlr.org/papers/volume18/17-214/17-214.pdf#page=6).

**Recomendación:** mantener C25 como conjetura; la literatura consultada no la demuestra ni acredita su originalidad global. Tampoco convierte por sí sola un exponente estacionario distinto en una fórmula del error de generalización del SGD discreto.

### A5-R05 — Derivadas de la sonda: antecedente exacto de Price

**Severidad:** media, originalidad parcial. **Claim:** `L2-C32`, [P:L2 claims, ll.296–303][P-L2-C32]. **Estado:** confirmado como especialización.

Voigtlaender, *A general version of Price's theorem*, v2 (2020), teorema 1, p.3, permite (g\in\mathcal S'(\mathbb R^n)) y covarianza positiva definida. Da derivadas respecto de entradas diagonales de la covarianza con factor (1/2), y respecto de las no diagonales sin ese factor. Se leyó el enunciado y el inicio de §4, no toda la prueba. Aplicarlo a (g_\mu(z)=g(\mu+z)) y (\Sigma=tI), (t>0), da exactamente

\[
\frac{d}{dt}E g(\mu+\sqrt t Z)=\tfrac12E\Delta g,
\qquad \frac{d^2}{dt^2}E g(\mu+\sqrt t Z)=\tfrac14E\Delta^2g.
\]

Con crecimiento polinomial y regularidad de P, las derivadas distribucionales coinciden con las clásicas. El caso (t=0) requiere el paso adicional al borde. El antecedente cubre la maquinaria diferencial; no enuncia la recíproca con una clase rica de objetivos de L5-C06. [Teorema 1, p.3](https://arxiv.org/pdf/1710.03576#page=3).

**Recomendación:** citar ese antecedente para las identidades gaussianas y separar la propuesta de diagnóstico, su poder estadístico y la recíproca global.

### A5-R06 — Lee 2019 cubre afinidad exacta del modelo linealizado, no toda la sonda

**Severidad:** media. **Claims:** `L2-C30/C31/C37/C38`, [P:L2 claims, ll.278–354][P-L2-C30]. **Estado:** confirmado para el antecedente linealizado; pendientes el control uniforme de riesgo y la separación de regímenes.

Se leyeron Lee et al. v4, §2.2, ecuaciones (8)–(11), p.4, y teoremas 2.1–2.2, p.6. Para pérdida cuadrática, Gram inicial invertible y tiempo fijado, el predictor linealizado de prueba es

\[
f_T^{\rm lin}(x)=B_T(x)Y+\gamma_T(x),\quad
B_T(x)=\widehat\Theta_0(x,X)\widehat\Theta_0^{-1}(I-e^{-\eta\widehat\Theta_0T}),
\]

con (\gamma_T) independiente de (Y). Luego la afinidad y el cálculo del coeficiente de ruido a partir del núcleo inicial tienen antecedente explícito. La aproximación a la red no lineal exige condiciones del teorema, ancho creciente, Gram límite positivo definido y paso bajo el umbral. La cota puntual/probabilística no autoriza automáticamente intercambiar límite de ancho, promedio sobre etiquetas gaussianas y riesgo integrado de P sin integrabilidad uniforme. No se leyó toda la prueba del suplemento; no aporta una cota inferior en campo medio/μP para `C37`. [Lee et al., §2.2 y teoremas 2.1–2.2](https://arxiv.org/pdf/1902.06720#page=4).

**Recomendación:** atribuir la fórmula linealizada y mantener explícitas pérdida, parada y optimizador. Una curvatura detectada con otro algoritmo no identifica por sí misma aprendizaje de rasgos.

### A5-R07 — Cobertura de la rigidez estadística global

**Severidad:** media; **estado bibliográfico:** no verificado para prioridad exacta. **Claims:** `L2-C35/C36`, `L5-C05/C06`; [P:L5 dictamen, ll.144–165][P-L5-SONDA].

Se leyeron los enunciados y pasos de la prueba de L5-C06 hasta la cota cuadrática del Hessiano (ll.152–165): regla determinista independiente de la verdad, diseño (P)-nulo, clase de verdades cerrada por variaciones arbitrarias (L^2(P)) fuera del diseño, regularidad (C^4) global y crecimiento polinomial, afinidad del riesgo para **todas** esas verdades en un intervalo. La propagación por suavizado gaussiano usa datos globales; los contraejemplos EDP locales de C05 no la contradicen. Price da un antecedente para derivar el suavizado, pero no se encontró en los pasajes consultados un teorema idéntico a la recíproca. Esto **no acredita originalidad**. Tampoco se termina aquí una auditoría independiente de toda la prueba de L5-C06.

**Pendiente preciso:** literatura primaria sobre rigidez global de funciones poliarmónicas de crecimiento polinomial y sus segundos momentos, y/o una formulación equivalente en caos gaussianos; comparación con los cuantificadores exactos de L5.2. No basta citar Stein o grados de libertad: esos observables no son idénticos al cuadrado de sensibilidad ni a la recíproca universal.

### A5-R08 — Autómatas: cotejo exacto nuevo y límite de lectura de Rystsov

**Severidad:** media. **Claims:** `L1-C14`, `L1-R18`; [P:L1 revisión, ll.83–89][P-L1-AUT]. **Estado:** condicionado para novedad; confirmado el enunciado de la familia inferior.

Ananichev v1, pp.2–3, distingue el alfabeto arbitrario del fijo. Su teorema 3.2, p.11, dice: para (n\ge16), (n\equiv4\pmod{12}), existe un autómata **binario sincronizable con sumidero** y umbral (n^2/4+2n-9). Se leyeron introducción, enunciado y el pasaje que obtiene la familia desde (B_N); no toda su construcción/proof. Sustituir (n=k) sólo da la inferior de R18 si se usa la realización con un factor activo que P explica. El teorema cuenta (k) estados de un autómata, sin imponer transiciones factorizadas de dos aprendices de (k) estados sobre cuatro letras; no determina el orden de (M(k)). [Ananichev, teorema 3.2](https://arxiv.org/pdf/1701.07954v1#page=11).

**Rystsov 1997:** se localizó un PDF completo subido por el autor en ResearchGate; su extracción tiene glifos ilegibles. Las solicitudes de screenshot no devolvieron imágenes visibles a esta interfaz; la descarga local autorizada falló por conexión. El enlace relativo de descarga produjo primero 404; la URL canónica del autor abrió el PDF. CORE dio error de acceso y la editorial 403. **No cuento esos intentos como lectura del teorema 6.1 ni de su prueba**. La atribución de la cota genérica sigue apoyada en el antecedente citado por Ananichev, no en lectura íntegra propia del 1997. [PDF de Rystsov subido por su autor](https://www.researchgate.net/profile/Igor-Rystsov/publication/220151525_Reset_Words_for_Commutative_and_Solvable_Automata/links/627d7317b1ad9f66c8b8645a/Reset-Words-for-Commutative-and-Solvable-Automata.pdf).

**Recomendación:** no cerrar el problema restringido por la mera cota genérica ni llamar original al argumento triangular sin resolver la precedencia primaria.

### A5-R09 — D1: las dos ablaciones tienen un régimen empírico limitado

**Severidad:** media si «iguala» se lee como equivalencia estadística. **Fuente auditada:** [X:DIRECCIONES, ll.15–36][X-D1]. **Estado:** condicionado.

Hernández Caralt et al. v1, §3, p.3, definiciones 3.1–3.2 y tabla 1, compara haz identidad con variantes sobre Texas, Wisconsin, Squirrel, Chameleon y Cornell. Tabla 1 informa medias/desvíos; en Squirrel, Best-SNN supera a ISN (56.34\pm1.32) frente a (53.27\pm2.28). La convención de color usa diferencia frente al desvío del ISN. No es una prueba de equivalencia preespecificada, ni igualdad en todos los datasets/modelos; respalda competitividad del control en esa suite. Se leyeron esos pasajes y la nota sobre film/reproducibilidad, no una reejecución. [Primario, §3 y tabla 1](https://arxiv.org/pdf/2603.05395#page=3).

Khatri et al., §5, pp.9–10, sí compara **14** variantes y dice que la diferencia entre mejor y peor es menor que la observada al ajustar hiperparámetros. Se leyó también apéndice C, pp.34–35: Penn Treebank a nivel palabra, entrenamiento desde cero, modelos pequeños de 1–5 capas, dimensión 512, contexto 35 y 20 épocas. Se agregan normalizaciones por estabilidad y se usan MLP para transformaciones internas que suelen ser lineales. Esto no es una ablación universal de atención a gran escala ni una prueba de nulidad causal de categorías. [Khatri et al., §5](https://arxiv.org/pdf/2407.02423#page=9).

**Recomendación:** D1 es una propuesta experimental razonable; los antecedentes no prueban una inutilidad general. KET, GT-Lite y las páginas 88/90 del borrador **no se recotejaron en este corte**.

### A5-R10 — D2: el campo tangente y el paso finito tienen invariancias distintas

**Severidad:** alta para una futura clasificación con cuantificadores ambiguos. **Fuente auditada:** [X:DIRECCIONES, ll.40–71][X-D2]. **Estado:** confirmado el antecedente; clasificación global no verificada.

Amari, NIPS 1996, §3, lema 1, p.129 (PDF p.3), identifica el descenso más pronunciado para una métrica riemanniana positiva como ( -G^{-1}\nabla l). Se leyeron §2–3 y el enunciado del teorema 1 de §4; no su demostración de eficiencia asintótica. Es antecedente primario para la construcción geométrica, sin una clasificación de todos los optimizadores que respetan una clase arbitraria de 2-celdas. La frase sobre unicidad del Fisher de §4 remite a teoría previa y no sustituye sus hipótesis por las de D2. [Amari, lema 1](https://proceedings.neurips.cc/paper_files/paper/1996/file/39e4973ba3321b80f37d9b55f63ed8b8-Paper.pdf#page=3).

Ollivier v5, proposición 17 (p.26), §2.4 (p.34), proposiciones 30–31 (pp.40–41), distingue métricas intrínsecas, flujo continuo y **un paso** compatible con cambios afines. Se leyeron esos pasajes, no todo el artículo. La suma coordenada (\theta+v) no es intrínseca bajo un cambio no afín aunque el vector tangente sí lo sea. Por tanto Amari/Ollivier dejan de estar completamente sin leer para esta auditoría; subsiste la pregunta de clasificación bajo axiomas explícitos. [Ollivier, §2.4](https://arxiv.org/pdf/1303.0818#page=34).

**Comprobación propia:** en (x>0), pérdida (x^2/2), métrica (dx^2), el paso natural escrito en (x) da (x_+=x(1-h)). Con (x=e^q), la métrica es (e^{2q}dq^2), el vector natural es (\dot q=-1), y Euler en (q) da (x_+=xe^{-h}). Difieren para (h\ne0), aunque sus velocidades coinciden. Esta cuenta obliga a fijar si D2 clasifica campos, flujos, actualizaciones de Euler o pasos mediante una retracción elegida. La cabecera «Rotación» de la tabla de X sólo ensaya 90° para signSGD, como la propia nota reconoce; no cuantifica sobre todas las rotaciones.

Como seguimiento se leyó Song–Song–Ermon 2018, introducción, §§2–4 y enunciado informal del teorema 1 (pp.1–4): trata explícitamente la pérdida de invariancia al discretizar y correcciones geodésicas. No se obtuvo/verificó el enunciado riguroso del suplemento A; no se usa como prueba de una clasificación. [Primario, §§2–4](https://proceedings.mlr.press/v80/song18a/song18a.pdf#page=2).

### A5-R11 — D3: el antecedente sí incluye controles con descomposiciones

**Severidad:** media, fidelidad de comparación. **Fuente auditada:** [X:DIRECCIONES, ll.74–97][X-D3]. **Estado:** condicionado, sin cierre de prioridad.

Bottman–Liu–Richardson v1: se leyeron §3.1 (pp.6–7), apéndice A.2 (p.15), A.11 (pp.20–21) y protocolo de A.12 (pp.22–23), no todo el anexo. Ya contrasta OC con auto-consistencia sobre la respuesta descompuesta y con modelos de recompensa de proceso, además de los controles básicos. A.11 fija la respuesta inicial (a_1), muestrea diez respuestas a (Q_2[a_1]) y declara por costo pendiente el muestreo independiente de ambos pasos; los PRM se aplican fuera de dominio. A.2 restringe preguntas a descomposiciones de longitud dos. Esos controles **no son** diagramas aleatorios o mal tipados. Su existencia impide resumir el antecedente como correlación sin controles de descomposición; tampoco demuestra un efecto causal de la elección operádica. La búsqueda de `shuffle` no dio coincidencias, lo cual no acredita ausencia universal. [Bottman et al., A.11](https://arxiv.org/pdf/2606.13649#page=20).

**Recomendación:** D3 debe especificar qué control nuevo agrega a A.11, igualar presupuesto y preservar semántica/tipado cuando ése sea el objetivo de la comparación. Introducir errores de tipado cambia además la dificultad de la tarea. La comparación con Press et al. no se cerró; el capítulo 9 del libro de 2026 no fue leído en este corte.

## Registro de cobertura prioritaria al cerrar este corte

«Confirmado» en esta tabla se refiere al cotejo indicado, no a prioridad global ni a validación de Lean. El registro cubre las familias prioritarias asignadas; no son 143 fichas verificadas de nuevo.

| Familia / claims | Cobertura efectiva | Pendiente que se conserva |
|---|---|---|
| L5-C04, extremos/corchetes | Informe A5 previo, sin releer Li | Hipótesis literales completas de Shamir–Yomdin; prioridad de la adaptación exacta |
| L5-C07, L3-R17/R18 | A5 previo, sin repetir Barrett–Dherin | Comparación normalizada de pesos relativos, no resuelta por paso efectivo |
| L4-C20 y L5-C09, cota Hessiana | A5 previo, sin repetir Bushnaq | Agudeza/borde no se atribuyen por arrastre |
| L4-C53–C55, conectividad | A5 previo, sin repetir Ferbach | Límites y barrera propios de C53 |
| L1-C27, rigidez ReLU | A5 previo, sin repetir artículos | No transferir a mayor profundidad/borde aproximado |
| L4-C07/C08, Bayes | R01: hipótesis y teoremas primarios exactos | No hay transferencia general a SGD |
| L4-C24, redes lineales profundas | R03: Aoyagi 2024 original accesible y enunciados leídos | No se verificó toda la prueba ni toda monotonicidad experimental |
| L4-C26, ancho | R02 y R03: condición (4) y antecedente 2005/2024 | Traslado literal del soporte/prior, sin generalizar a redes no lineales |
| L4-C22/C23, LLC | R04: Lau, definiciones/apéndices leídos | Consistencia uniforme de estimación finita no auditada |
| L4-C25, difusión/SGD | R04: antecedente Mandt delimitado | Conjetura del exponente y pertinencia para SGD discreto |
| L4-C64/C76, composición/caso liso | R03: caso escalar comparado | C76 global frente a libro 2009; no ley general de subaditividad |
| L2-C30–C32/C38 | R05–R06: Price y fórmulas de Lee | Finitud de riesgo/uniformidad al pasar al ancho infinito |
| L2-C33–C36 y L5-C05/C06 | R07: enunciados, mecanismos y límites leídos | Cotejo exacto de rigidez global y prioridad no terminado |
| L2-C37, NTK frente a μP | R06: sólo antecedente del lado linealizado | Falta antecedente/cota inferior exacta y contraste empírico |
| L1-C14/R18, autómatas | R08: Ananichev teorema 3.2; acceso Rystsov localizado | Lectura legible de Rystsov y orden extremal restringido |
| X-D1 | R09: ambos antecedentes empíricos precisados | KET, GT-Lite, escala y controles preespecificados |
| X-D2 | R10: Amari/Ollivier y distinción de paso | Clasificación bajo axiomas; Adam/normalización; artículo Amari 1998 no leído |
| X-D3 | R11: controles adicionales del apéndice leídos | Press; capítulos 9/relación con haces; control estructural aleatorio |

## Accesos pendientes y límites de reproducción

| Situación de acceso | Fuentes / alcance | Cómo se registra |
|---|---|---|
| Texto completo consultable; pasajes concretos leídos | Primarios de R01 y R03–R06, Ananichev, antecedentes de D1–D3 | Lectura parcial efectiva con localizador; no se declara prueba íntegra verificada |
| Archivo completo abierto, contenido ilegible para este cotejo | Rystsov 1997 | Acceso localizado; lectura primaria del teorema pendiente |
| Texto primario completo no conseguido por las vías utilizadas | Shamir–Yomdin 1988 | Inaccesible en esta sesión; sólo resumen previamente leído |
| No cotejado en esta reanudación; no se atribuye un bloqueo de acceso | Watanabe 2009, Amari 1998, Press, KET, GT-Lite, capítulo 9 del borrador, Adam/normalizaciones | Pendiente de lectura o de comparación; no confundir con fuente inaccesible |
| Ya tratado en A5 previo; no releído | Li, Barrett–Dherin, Ferbach, rigidez ReLU y cota Hessiana | Cobertura heredada declarada, sin inflar el número de cotejos nuevos |

- **Shamir–Yomdin (1988):** nueva consulta al enlace editorial de IEEE devolvió desafío JavaScript/verificación humana. Dos búsquedas públicas por título/autores localizaron el mismo resumen y artículos que lo citan, sin un texto primario completo legible por vía autorizada. No se eludió el desafío ni se contactó a autores. Sigue pendiente la lectura de pp.1004–1009 y las hipótesis literales. [Editorial](https://ieeexplore.ieee.org/document/14412), [resumen primario indexado](https://scixplorer.org/abs/1988ITAC...33.1004S/abstract).
- **Watanabe 2009:** monografía no leída. Las reproducciones/citas en Watanabe 2012, Lau y Aoyagi no cuentan como lectura de la proposición «mínimamente singular» ni de los teoremas 6.5/6.6/7.1 del libro.
- **Rystsov 1997:** acceso al archivo mejoró respecto del corte previo, pero legibilidad insuficiente; permanece pendiente en el sentido preciso de R08.
- No se ejecutó Lean ni código de P/X, no hubo experimentos nuevos, ni commits, push, PR, issues o mensajes externos. No se interpreta una consulta bibliográfica como evidencia experimental independiente.

## Registro mínimo de operaciones

Fecha: 2026-12-01. Comandos de sólo lectura: `git branch --show-current` → `audit/codex`; `git ls-tree -r --name-only P ...` / `X ...`; `git show SHA:ruta` con enumeración de líneas y extracción de intervalos. Los SHA completos son los del checkpoint 1. Consulta del remoto, sólo para componer enlaces al snapshot: `https://github.com/Mainredd/lean-gaia.git`. Se usó búsqueda web por títulos/temas públicos y acceso directo a páginas primarias, no texto privado como consulta.

`Invoke-WebRequest` del PDF público de Rystsov a `A5_Rystsov1997.pdf` falló con «No es posible conectar con el servidor remoto»; no quedó ese archivo en el estado observado. Se detectaron `python`, `pdftoppm`, `pdftotext`, pero no se ejecutaron programas auditados ni se simula que se haya convertido un PDF no descargado. Dos salidas largas iniciales de terminal quedaron truncadas: sólo los segmentos recobrados cuentan como lectura.

Hash SHA256 de `A5.md` comprobado durante la reanudación: `70865BFB1632F3B8FEFBB12DA2A7E9EE842B229C21F14CEC2FAAAA150A80898E`. El archivo anterior no se editó. Este corte deja documentado qué cambió de estado y qué falta; **no declara cerrada la prioridad global de ninguna familia abierta**.

[P-L4-C07]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L4_marcos_alternativos/CLAIMS.toml#L59-L75
[P-L4-C26]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L4_marcos_alternativos/INFORME_INDEPENDIENTE.md#L529-L550
[P-L4-C24]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L4_marcos_alternativos/CLAIMS.toml#L212-L236
[P-L4-C64]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L4_marcos_alternativos/CLAIMS.toml#L572-L578
[P-L4-C25]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L4_marcos_alternativos/INFORME_INDEPENDIENTE.md#L283-L303
[P-L2-C32]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L2_fundamentos_aprendizaje/CLAIMS.toml#L296-L303
[P-L2-C30]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L2_fundamentos_aprendizaje/CLAIMS.toml#L278-L354
[P-L5-SONDA]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L5_referee/DICTAMEN.md#L144-L165
[P-L1-AUT]: https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L1_fundamentos_categoricos/INFORME_REVISION.md#L83-L89
[X-D1]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/DIRECCIONES.md#L15-L36
[X-D2]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/DIRECCIONES.md#L40-L71
[X-D3]: https://github.com/Mainredd/lean-gaia/blob/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica/DIRECCIONES.md#L74-L97
