# Ciclo automático — plan de implementación

> Ejecutado en la misma sesión (modo nativo), a pedido: «configurá todo».

**Objetivo:** que un issue con `enunciado aprobado` termine, sin intervención,
en una prueba integrada o en un issue `bloqueado`/`trabado`.
**Diseño:** `docs/superpowers/specs/2026-11-25-ciclo-automatico-design.md`

## Restricciones

- No tocar `lean-toolchain`, `lake-manifest.json` ni `lakefile.toml`.
- Axiomas permitidos: `propext`, `Classical.choice`, `Quot.sound`.
- La protección de `main` con dueños se activa **después** de integrar este PR.

## Foco de revisión

- Lema auxiliar público en `Pruebas/` → la verificación falla: debe ser `private`.
- PR de prueba que además toca `LeanGaia.lean` (import) → sigue siendo de prueba.
- Rama sin número de issue → las etiquetas no se tocan, sin error.
- Integración hecha por la integración automática → el evento `closed` dispara
  igual las etiquetas (la activa el usuario, no `GITHUB_TOKEN`).
- Webhook de otro repositorio o de otra etiqueta → la tarea de T3 no corre.

## Tareas

1. **Verificador** `scripts/Verificar.lean` — probado contra `sorry`, axioma
   propio, teorema de `True` y `native_decide` (los cuatro fallan; el control pasa).
2. **CI** `.github/workflows/lean.yml`: paso `lake env lean scripts/Verificar.lean`;
   paso de separación (en PR: falla si el diff toca `LeanGaia/Enunciados/` y
   `LeanGaia/Pruebas/`). Verificación: el PR de este cambio pasa en GitHub.
3. **Etiquetas** `.github/workflows/etiquetas.yml` + etiqueta `trabado`.
4. **Dueños** `.github/CODEOWNERS`; ajustes del repositorio: integración
   automática, borrar ramas al integrar, protección con revisión de dueños.
   Verificación: un PR de prueba queda integrable sin revisión; uno que toca
   `Enunciados/` pide revisión.
5. **Reglas** `AGENTS.md`, `CLAUDE.md`, README.
6. **T3 Code**: proyecto, scripts de worktree y compilación, tarea por webhook,
   webhook en GitHub con secreto. Verificación: entrega de prueba del webhook
   recibida por T3.
