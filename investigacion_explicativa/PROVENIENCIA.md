# PROVENIENCIA

Registro de qué recibió cada agente, de dónde vienen las instrucciones y qué riesgos de contaminación hay.

## Instrucciones
- Origen: prompt de la directora de Leo, recibido el 2026-11-27 por la coordinadora Emmy.
- Los protocolos individuales reproducen las misiones del prompt. Cambios hechos por la coordinadora: el contexto de §1 se redactó de forma neutral (no se transmite la frase «ha permitido identificar limitaciones matemáticas en Mahadevan» como premisa, sino que todo el trabajo previo se presenta como revisable); se agregaron reglas operativas de persistencia y una escala cualitativa para la tabla de evaluación.
- Cambios de la maquinaria (programa `prog-01`): reglas de registro (`CLAIMS.toml`, `REFERENCIAS.toml`, `CHECKPOINT.toml`, trabajo por bloques), clones aislados por investigador y verificación por scripts. No cambian las misiones ni el contexto.
- Asignación inicial de modelos (decisión de Leo, 2026-11-27): L1 y L3 con Codex / GPT-6.2 Astra (high); L2, L4 y L5 con Claude / Opus 5.5 (high). Cada entregable lo verifica la familia opuesta. Ver `estado.toml`.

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

Para las fases III a V rigen las asignaciones de `estado.toml` y el protocolo complementario.

## Registro de lanzamientos

La base es el commit recibido en cada intento. Para la Fase II se reconstruyó desde el historial de `estado.toml`, el tag inicial y los commits de entrega. Para V2b se cotejaron los tags por rol con los clones y los dispatches y fechas de creación de las tareas en Orca.

| Fecha | Tarea | Agente | Modelo | Esfuerzo | Dispatch | Commit base |
|---|---|---|---|---|---|---|
| 2026-11-27T13:14:35-03:00 | F2-L1 | codex | gpt-6.2-astra | high | ctx_0462a9926db1 | 43d89e211bf16d66c8bcf62c95a628a05dbea226 |
| 2026-11-27T13:14:35-03:00 | F2-L2 | claude | claude-opus-5-5 | high | ctx_3f0e4f0ff64b | 43d89e211bf16d66c8bcf62c95a628a05dbea226 |
| 2026-11-27T13:23:38-03:00 | V2-L1 | claude | claude-opus-5-5 | high | ctx_18a9f3c440fe | 155640823fe68e43aba7ac844c0ca879aae1f666 |
| 2026-11-27T13:29:13-03:00 | F2-L1 | codex | gpt-6.2-astra | high | ctx_c2f93f249916 | 155640823fe68e43aba7ac844c0ca879aae1f666 |
| 2026-11-27T13:31:56-03:00 | V2-L1 | claude | claude-opus-5-5 | high | ctx_e172a69ac625 | e34f0c10e1d375fb39155c3265263db47af3bb1b |
| 2026-11-27T13:33:47-03:00 | F2-L3 | codex | gpt-6.2-astra | high | ctx_ff71f4dd56dc | 43d89e211bf16d66c8bcf62c95a628a05dbea226 |
| 2026-11-27T13:41:12-03:00 | V2-L3 | claude | claude-opus-5-5 | high | ctx_25285f8ec2fb | c4aab32d74abc8606dac000b5e72d0516ccb98db |
| 2026-11-27T13:44:37-03:00 | V2-L2 | codex | gpt-6.2-astra | high | ctx_12e8999a160b | 723bd6a01f9ee90d0137c9979c4e503352b28891 |
| 2026-11-27T13:46:18-03:00 | F2-L3 | codex | gpt-6.2-astra | high | ctx_6ea3e058ca7e | c4aab32d74abc8606dac000b5e72d0516ccb98db |
| 2026-11-27T13:49:27-03:00 | V2-L3 | claude | claude-opus-5-5 | high | ctx_1027585ddedb | 69b32363e85a274336d0cc76e8f2c21bda66da62 |
| 2026-11-27T13:51:52-03:00 | F2-L4 | claude | claude-opus-5-5 | high | ctx_524670e054ca | 43d89e211bf16d66c8bcf62c95a628a05dbea226 |
| 2026-11-27T13:53:17-03:00 | F2-L2 | claude | claude-opus-5-5 | high | ctx_8e92e8dc4818 | 723bd6a01f9ee90d0137c9979c4e503352b28891 |
| 2026-11-27T14:12:46-03:00 | V2-L2 | codex | gpt-6.2-astra | high | ctx_fb66e074702e | 131a6bad3b46f3a4fc6f61c02b7611740d52bd1d |
| 2026-11-27T14:17:05-03:00 | F2-L2 | claude | claude-opus-5-5 | high | ctx_e2d61c2a88b2 | 131a6bad3b46f3a4fc6f61c02b7611740d52bd1d |
| 2026-11-27T14:20:24-03:00 | V2-L2 | codex | gpt-6.2-astra | high | ctx_1631a566ce72 | 77cfc219de72abcca66e495cd4b167691b797ab3 |
| 2026-11-27T14:26:23-03:00 | V2-L4 | codex | gpt-6.2-astra | high | ctx_74321bf345f5 | ee1cb97c4c5cecafa01ba88c7512a0ca611f4ecb |
| 2026-11-27T14:32:55-03:00 | F2-L4 | claude | claude-opus-5-5 | high | ctx_d9e1a2d83526 | ee1cb97c4c5cecafa01ba88c7512a0ca611f4ecb |
| 2026-11-27T14:34:41-03:00 | F2-L2 | claude | claude-opus-5-5 | high | ctx_e4b2916a7255 | 77cfc219de72abcca66e495cd4b167691b797ab3 |
| 2026-11-27T14:36:56-03:00 | V2b-L1 | codex | gpt-6.2-astra | high | ctx_5477d677d8f4 | e34f0c10e1d375fb39155c3265263db47af3bb1b |
| 2026-11-27T14:36:59-03:00 | V2b-L3 | codex | gpt-6.2-astra | high | ctx_04201489ea0f | 69b32363e85a274336d0cc76e8f2c21bda66da62 |
| 2026-11-27T14:49:51-03:00 | V2-L4 | codex | gpt-6.2-astra | high | ctx_d60f5edbf61d | e160936214a22505c61a87d71971d9dfa9dbacf3 |
| 2026-11-27T14:55:23-03:00 | F2-L4 | claude | claude-opus-5-5 | high | ctx_2037aad7511e | e160936214a22505c61a87d71971d9dfa9dbacf3 |
| 2026-11-27T15:01:24-03:00 | V2-L4 | codex | gpt-6.2-astra | high | ctx_64b1d286e983 | 80f6c359133b2dfaf7183746b3f8230ec3d712b3 |
| 2026-11-27T15:22:40-03:00 | F3-L1 | codex | gpt-6.2-astra | high | ctx_54dec83341dc | 7b184f1e4cc4a6db22b12466324992f5f79a34a9 |
| 2026-11-27T15:22:43-03:00 | F3-L2 | claude | claude-opus-5-5 | high | ctx_556048bba061 | 7b184f1e4cc4a6db22b12466324992f5f79a34a9 |
| 2026-11-27T15:32:02-03:00 | F3-L3 | codex | gpt-6.2-astra | high | ctx_b35ea3d2c054 | 7b184f1e4cc4a6db22b12466324992f5f79a34a9 |
| 2026-11-27T15:41:59-03:00 | F3-L4 | claude | claude-opus-5-5 | high | ctx_9d7f174def40 | 7b184f1e4cc4a6db22b12466324992f5f79a34a9 |
| 2026-11-27T16:05:50-03:00 | F3-L4 | codex | gpt-6.2-astra | medium | ctx_a31efb386418 | b3b6430f2034d28956aedf8f77bd062123facfe2 |
| 2026-11-27T16:09:37-03:00 | V3-consolidada | codex | gpt-6.2-astra | high | ctx_2a6886977c3e | 8d78f897b275b2ac83634198bb4ad694b1e3ad6a |
| 2026-11-27T16:18:45-03:00 | F4-L5 | antigravity | gemini-4-neon-xhigh | — | ctx_1c77a5ac7d06 | 38debd7ccf5bb7e226691fea6a34545914d83d1f |
| 2026-11-27T17:10:49-03:00 | V4-L5 | codex | gpt-6.2-astra | xhigh | ctx_a7cf6768a87d | ea070b98428350b38196ef34dc04f88e49cc2a5f |
| 2026-11-27T17:21:20-03:00 | F4-L5 | antigravity | gemini-4-neon-xhigh | — | ctx_d809e800cea6 | ea070b98428350b38196ef34dc04f88e49cc2a5f |
| 2026-11-27T17:44:11-03:00 | V4-L5 | codex | gpt-6.2-astra | xhigh | ctx_4bdfde75ec4a | 226c8f42d2aed33b9fd629aa75cce54020a6d730 |
| 2026-11-27T17:50:23-03:00 | F5-S | antigravity | gemini-4-neon-high | — | ctx_44c9629ee464 | 5b5257ab3fb4a9cc712a90975d16007ee7395415 |
| 2026-11-27T18:03:01-03:00 | V5-S | codex | gpt-6.2-astra | medium | ctx_9f94e61db84d | 00fdbbaeb07957f059f369b06a4cb68b8809d1cb |
| 2026-11-27T18:06:09-03:00 | F5-S | antigravity | gemini-4-neon-high | — | ctx_484f3c24e9f5 | 00fdbbaeb07957f059f369b06a4cb68b8809d1cb |
| 2026-11-27T18:11:49-03:00 | V5-S | codex | gpt-6.2-astra | medium | ctx_98cc1bcdd76c | c4f37192af7eb0a63c6ce09f2df4d84ee6f252f6 |
| 2026-11-27T19:58:00-03:00 | F5-S-astra | codex | gpt-6.2-astra | medium | ctx_7a377b5d6c5c | 5b5257ab3fb4a9cc712a90975d16007ee7395415 |

## Síntesis independiente (Astra)

A pedido de Leo, después del cierre, GPT-6.2 Astra (esfuerzo medio) redactó una segunda síntesis en `sintesis_astra/`, sin acceso a la de Neon (`sintesis/`). Trabajó en un clon desde el tag `inv/prog-01-fase4-congelada`, anterior a la síntesis de Neon, sin fetch ni push, y no recibió las conversaciones de la coordinadora con Leo. No tuvo verificación cruzada. Las dos síntesis son lecturas independientes del mismo material de las fases II a IV.
