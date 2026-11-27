# PROVENIENCIA

Registro de qué recibió cada agente, de dónde vienen las instrucciones y qué riesgos de contaminación hay.

## Instrucciones
- Origen: prompt de la directora de Leo, recibido el 2026-11-27 por la coordinadora Emmy.
- Los protocolos individuales reproducen las misiones del prompt. Cambios hechos por la coordinadora: el contexto de §1 se redactó de forma neutral (no se transmite la frase «ha permitido identificar limitaciones matemáticas en Mahadevan» como premisa, sino que todo el trabajo previo se presenta como revisable); se agregaron reglas operativas de persistencia y una escala cualitativa para la tabla de evaluación.
- Cambios de la maquinaria (programa `prog-01`): reglas de registro (`CLAIMS.toml`, `REFERENCIAS.toml`, `CHECKPOINT.toml`, trabajo por bloques), clones aislados por investigador y verificación por scripts. No cambian las misiones ni el contexto.
- Asignación de modelos (decisión de Leo, 2026-11-27): L1 y L3 con Codex / GPT-6.2 Astra (high); L2, L4 y L5 con Claude / Opus 5.5 (high). Cada entregable lo verifica la familia opuesta. Ver `estado.toml`.

## Aislamiento de la Fase II
- Los worktrees de git comparten `.git`: desde uno se ven las ramas de los demás (`git log --all`). Por eso cada investigador trabaja en un **clon** de una sola ref, creado con `maquinaria/crear_espacio.sh`: `git clone --single-branch --branch inv/prog-01-fase1-base --no-tags`. En ese clon no existen los commits de los demás.
- El clon queda sin refspec de fetch y con el push desactivado (`no-push`). `verificar_investigacion.py` rechaza en la Fase II un clon con refs ajenas.
- Los commits del clon se firman como `inv prog-01 <Lk>`, no con la identidad de una persona.

## Riesgos de contaminación que quedan
1. **Fetch explícito desde GitHub.** Un agente podría hacer `git fetch <url> inv/prog-01`. Mitigación: ninguna entrega de la Fase II se empuja a GitHub hasta que estén congeladas las cuatro (`congelar.py --push` sólo empuja con la fase completa); el mandato lo prohíbe.
2. **Otros clones en el mismo disco.** Los clones de los demás están en la misma máquina y un agente podría leerlos. No hay barrera técnica (los sandboxes limitan la escritura, no la lectura). Mitigación: el mandato lo prohíbe; los clones de la Fase II viven fuera de los directorios de trabajo de los agentes (`rutas.clones` en `estado.toml`) y la coordinadora revisa los comandos del agente si hay dudas.
3. **README y PREGUNTAS.md del repositorio** contienen conclusiones firmes del trabajo previo. Se pueden consultar (lo permite el prompt), pero el protocolo los declara revisables.
4. **El chat de la coordinadora** contiene el prompt completo y esta conversación: no se comparte con los investigadores.
5. **`AGENTS.md` de la raíz** describe el ciclo Lean. Los agentes se lanzan con el directorio de trabajo en `investigacion_explicativa/`, cuyo `AGENTS.md` lo anula.

## Registro de lanzamientos

| Fecha | Tarea | Agente / modelo / esfuerzo | Clon | Commit base | Prompt de lanzamiento |
|---|---|---|---|---|---|
