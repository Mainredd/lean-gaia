# CHECKPOINT — Investigación explicativa

<!-- GENERADO por maquinaria/checkpoint.py desde estado.toml. No editar a mano. -->

Programa `prog-01` · actualizado: 2026-11-27T18:13:17-03:00

## Referencia
- Repositorio: https://github.com/Mainredd/lean-gaia.git
- Commit base (de `main`): `52e9c8a`
- Rama de integración: `inv/prog-01` · tag base: `inv/prog-01-fase1-base`
- Concurrencia máxima: 2 · alarma sin commit: 45 min

## Fase actual: V — Síntesis

## Próximo paso

- V5-S: verificación terminada: leer el veredicto en investigacion_explicativa/verificacion/F5-S.md

## Tareas

| Tarea | Fase | Tipo | Rol | Lote | Agente / modelo / esfuerzo | Estado | Intentos | Último commit | Próximo paso |
|---|---|---|---|---|---|---|---|---|---|
| F2-L1 | 2 | investigacion | L1 | 1 | codex / gpt-6.2-astra / high | congelado | 2 | e34f0c10e1d375fb39155c3265263db47af3bb1b | congelado en inv/prog-01/L1-independiente |
| V2-L1 | 2 | verificacion | L1 | 1 | claude / claude-opus-5-5 / high | cerrado | 2 | — | cerrado (veredicto: aprobado) |
| F2-L2 | 2 | investigacion | L2 | 1 | claude / claude-opus-5-5 / high | congelado | 4 | 47d1547134140960681f6043c91085108888a4fc | congelado en inv/prog-01/L2-independiente |
| V2-L2 | 2 | verificacion | L2 | 1 | codex / gpt-6.2-astra / high | cerrado | 3 | — | cerrado (veredicto: observaciones) |
| F2-L3 | 2 | investigacion | L3 | 2 | codex / gpt-6.2-astra / high | congelado | 2 | 69b32363e85a274336d0cc76e8f2c21bda66da62 | congelado en inv/prog-01/L3-independiente |
| V2-L3 | 2 | verificacion | L3 | 2 | claude / claude-opus-5-5 / high | cerrado | 2 | — | cerrado (veredicto: aprobado) |
| F2-L4 | 2 | investigacion | L4 | 2 | claude / claude-opus-5-5 / high | congelado | 3 | 80f6c359133b2dfaf7183746b3f8230ec3d712b3 | congelado en inv/prog-01/L4-independiente |
| V2-L4 | 2 | verificacion | L4 | 2 | codex / gpt-6.2-astra / high | cerrado | 3 | — | cerrado (veredicto: aprobado) |
| V2b-L1 | 2 | verificacion_secundaria | L1 | 1 | codex / gpt-6.2-astra / high | cerrado | 1 | — | cerrado (veredicto: observaciones) |
| V2b-L3 | 2 | verificacion_secundaria | L3 | 2 | codex / gpt-6.2-astra / high | cerrado | 1 | — | cerrado (veredicto: observaciones) |
| F3-L1 | 3 | revision | L1 | 1 | codex / gpt-6.2-astra / high | congelado | 1 | 8d78f897b275b2ac83634198bb4ad694b1e3ad6a | congelado en inv/prog-01/L1-revision |
| F3-L2 | 3 | revision | L2 | 1 | claude / claude-opus-5-5 / high | congelado | 1 | 17494cc7e320c1ec337f169137ae686ffb98588c | congelado en inv/prog-01/L2-revision |
| F3-L3 | 3 | revision | L3 | 2 | codex / gpt-6.2-astra / high | congelado | 1 | 81c14ca6a12bdecd576998326595152c8c02fe99 | congelado en inv/prog-01/L3-revision |
| F3-L4 | 3 | revision | L4 | 2 | codex / gpt-6.2-astra / medium | congelado | 2 | c05c2420defec853f9bb1bc35dc3529cf8bb2b7b | congelado en inv/prog-01/L4-revision |
| V3-consolidada | 3 | verificacion | L1–L4 | 2 | codex / gpt-6.2-astra / high | cerrado | 1 | — | cerrado (veredicto: observaciones) |
| F4-L5 | 4 | referee | L5 | 1 | antigravity / gemini-4-neon-xhigh | congelado | 2 | 4a03c0bedc7b4264806344d548d4bc14afffe3ca | congelado en inv/prog-01/L5-dictamen |
| V4-L5 | 4 | verificacion | L5 | 1 | codex / gpt-6.2-astra / xhigh | cerrado | 2 | ff49b992237f798fe9c548033c9aeb6a7b195af7 | cerrado (veredicto: observaciones) |
| F5-S | 5 | sintesis | sintesis | 1 | antigravity / gemini-4-neon-high | verificando | 2 | c2588ca2290260b4d813957536143dce964d0c86 | esperar la verificación cruzada V5-S |
| V5-S | 5 | verificacion | sintesis | 1 | codex / gpt-6.2-astra / medium | entregado | 2 | cca3c4366036895a1e0574b394f10f25b48d9abc | leer veredicto (investigacion_explicativa/verificacion/F5-S.md): aprobado -> congelar; si no -> corregir |

## Notas

- F2-L1: corrección 1, dispatch ctx_c2f93f249916
- V2-L1: re-verificación ronda 1, dispatch ctx_e172a69ac625
- F2-L2: ajuste obs. 10, dispatch ctx_e4b2916a7255
- V2-L2: re-verificación ronda 2, dispatch ctx_1631a566ce72
- F2-L3: corrección 1, dispatch ctx_6ea3e058ca7e
- V2-L3: re-verificación ronda 1, dispatch ctx_1027585ddedb
- F2-L4: cierre/degradación, dispatch ctx_2037aad7511e
- V2-L4: verificación puntual del cierre, dispatch ctx_64b1d286e983
- V2b-L1: Auditoría a ciegas de Astra. Fe de erratas para la revisión de Fase III.
- V2b-L3: Auditoría a ciegas de Astra. Fe de erratas para la revisión de Fase III.
- F3-L1: dispatch ctx_54dec83341dc
- F3-L2: autorrefutación L2-R08 a auditar en V3
- F3-L3: dispatch ctx_b35ea3d2c054
- F3-L4: retomado con Astra medio desde b3b6430 (B1 por Opus high, detenido por cuota; autorizado por Leo); dispatch ctx_a31efb386418 (retry de ctx_9d7f174def40)
- V3-consolidada: dispatch ctx_2a6886977c3e
- F4-L5: Cierre de coordinación tras la ronda única: se excluye la igualdad general con S/2 por compacidad o finitud (E2); antecedente global de L4-C76 parcial, con M3 para la prueba delimitada (E14). Ver F4-L5-r1.md.
- V4-L5: 12 resueltos y 2 parciales. Ver alcance para síntesis en verificacion/F4-L5-r1.md
- F5-S: Cierre de coordinación de la ronda única con las tres salvedades vinculantes de verificacion/F5-S-cierre.md.
- V5-S: 7 puntos resueltos, 2 precisiones incorporadas, 3 salvedades localizadas. Ver F5-S-r1.md.
