# CHECKPOINT — Investigación explicativa

<!-- GENERADO por maquinaria/checkpoint.py desde estado.toml. No editar a mano. -->

Programa `prog-01` · actualizado: 2026-11-27T14:32:55-03:00

## Referencia
- Repositorio: https://github.com/Mainredd/lean-gaia.git
- Commit base (de `main`): `52e9c8a`
- Rama de integración: `inv/prog-01` · tag base: `inv/prog-01-fase1-base`
- Concurrencia máxima: 2 · alarma sin commit: 45 min

## Fase actual: II — Informes independientes

**Compuerta humana:** F2-L2: decisión de Leo tras 2 rondas (queda 1 observación de redacción)

## Próximo paso

- Esperar la decisión humana de la compuerta; después, `estado.py compuerta --limpiar`.

## Tareas

| Tarea | Fase | Tipo | Rol | Lote | Agente / modelo / esfuerzo | Estado | Intentos | Último commit | Próximo paso |
|---|---|---|---|---|---|---|---|---|---|
| F2-L1 | 2 | investigacion | L1 | 1 | codex / gpt-6.2-astra / high | congelado | 2 | e34f0c10e1d375fb39155c3265263db47af3bb1b | congelado en inv/prog-01/L1-independiente |
| V2-L1 | 2 | verificacion | L1 | 1 | claude / claude-opus-5-5 / high | cerrado | 2 | — | cerrado (veredicto: aprobado) |
| F2-L2 | 2 | investigacion | L2 | 1 | claude / claude-opus-5-5 / high | verificando | 3 | 77cfc21 | esperar la verificación cruzada V2-L2 |
| V2-L2 | 2 | verificacion | L2 | 1 | codex / gpt-6.2-astra / high | cerrado | 3 | — | cerrado (veredicto: observaciones) |
| F2-L3 | 2 | investigacion | L3 | 2 | codex / gpt-6.2-astra / high | congelado | 2 | 69b32363e85a274336d0cc76e8f2c21bda66da62 | congelado en inv/prog-01/L3-independiente |
| V2-L3 | 2 | verificacion | L3 | 2 | claude / claude-opus-5-5 / high | cerrado | 2 | — | cerrado (veredicto: aprobado) |
| F2-L4 | 2 | investigacion | L4 | 2 | claude / claude-opus-5-5 / high | en_curso | 2 | ee1cb97 | en curso desde 2026-11-27T14:32:55-03:00 |
| V2-L4 | 2 | verificacion | L4 | 2 | codex / gpt-6.2-astra / high | cerrado | 1 | — | cerrado (veredicto: observaciones) |
| F3-L1 | 3 | revision | L1 | 1 | codex / gpt-6.2-astra / high | pendiente | 0 | — | esperar la fase 3 |
| V3-L1 | 3 | verificacion | L1 | 1 | claude / claude-opus-5-5 / high | pendiente | 0 | — | esperar a que F3-L1 pase la verificación mecánica |
| F3-L2 | 3 | revision | L2 | 1 | claude / claude-opus-5-5 / high | pendiente | 0 | — | esperar la fase 3 |
| V3-L2 | 3 | verificacion | L2 | 1 | codex / gpt-6.2-astra / high | pendiente | 0 | — | esperar a que F3-L2 pase la verificación mecánica |
| F3-L3 | 3 | revision | L3 | 2 | codex / gpt-6.2-astra / high | pendiente | 0 | — | esperar la fase 3 |
| V3-L3 | 3 | verificacion | L3 | 2 | claude / claude-opus-5-5 / high | pendiente | 0 | — | esperar a que F3-L3 pase la verificación mecánica |
| F3-L4 | 3 | revision | L4 | 2 | claude / claude-opus-5-5 / high | pendiente | 0 | — | esperar la fase 3 |
| V3-L4 | 3 | verificacion | L4 | 2 | codex / gpt-6.2-astra / high | pendiente | 0 | — | esperar a que F3-L4 pase la verificación mecánica |
| F4-L5 | 4 | referee | L5 | 1 | claude / claude-opus-5-5 / high | pendiente | 0 | — | esperar la fase 4 |
| V4-L5 | 4 | verificacion | L5 | 1 | codex / gpt-6.2-astra / high | pendiente | 0 | — | esperar a que F4-L5 pase la verificación mecánica |
| F5-S | 5 | sintesis | sintesis | 1 | claude / claude-opus-5-5 / high | pendiente | 0 | — | esperar la fase 5 |
| V5-S | 5 | verificacion | sintesis | 1 | codex / gpt-6.2-astra / high | pendiente | 0 | — | esperar a que F5-S pase la verificación mecánica |

## Notas

- F2-L1: corrección 1, dispatch ctx_c2f93f249916
- V2-L1: re-verificación ronda 1, dispatch ctx_e172a69ac625
- F2-L2: corrección 2, dispatch ctx_e2d61c2a88b2
- V2-L2: re-verificación ronda 2, dispatch ctx_1631a566ce72
- F2-L3: corrección 1, dispatch ctx_6ea3e058ca7e
- V2-L3: re-verificación ronda 1, dispatch ctx_1027585ddedb
- F2-L4: corrección 1, dispatch ctx_d9e1a2d83526
- V2-L4: dispatch ctx_74321bf345f5
- V4-L5: Astra además revisa las demostraciones propias del dictamen de L5.
- F5-S: MOTOR.md asignaba la síntesis a la coordinadora y la propuesta Neon a L5; se deja con el modelo de L5. A confirmar.
