# Ciclo automático de enunciado → prueba

Aprobado el 2026-11-25.

## Para qué

Trabajar con agentes sin seguir cada paso a mano. Una demostración está lista
cuando **el enunciado es el que queremos** y **compila sin trampas**. Entenderla
a mano viene después y queda fuera del ciclo.

## Enfoques considerados

- **A (elegido): primero el enunciado, después la prueba.** Las personas aprueban
  el enunciado; el agente sólo escribe la prueba y se integra sola si la CI pasa.
  La revisión humana es corta y está al principio; el agente no puede debilitar
  el enunciado.
- B: el agente escribe enunciado y prueba y las personas revisan cada PR. Más
  rápido de poner en marcha, pero cada PR espera revisión y hay que vigilar que
  no se debilite el enunciado.

Dónde corre el agente: **en la máquina local, con T3 Code** (elegido; usa la
suscripción y es donde se conectará grokbot) frente a una GitHub Action en la
nube (corre 24/7 pero se paga por uso y queda aparte de T3). Disparo: **webhook
de GitHub** (la etiqueta vive en GitHub) en lugar de Linear (dependería de la
sincronización GitHub ⇄ Linear).

## Diseño

1. **Proyecto T3 Code** sobre `~/Projects/lean-gaia`. Hilos en worktrees; cada
   worktree enlaza `.lake/packages` del clon principal (Mathlib pesa 7 GB).
2. **Un PR es de enunciado o de prueba.** CODEOWNERS: todo el repositorio
   tiene dueños salvo `LeanGaia/Pruebas/` y `LeanGaia.lean`, así que cualquier
   cambio fuera de las pruebas necesita la aprobación de la otra persona. La CI
   rechaza un PR que toque `Enunciados/` y `Pruebas/` a la vez.
3. **CI estricta.** Además de `lake build` y la búsqueda de texto,
   `scripts/Verificar.lean` exige que cada teorema público de `Pruebas/` use sólo
   `propext`, `Classical.choice` y `Quot.sound`, y que su tipo sea un enunciado
   de `Enunciados/`.
4. **Etiquetas automáticas** (por el número al principio del nombre de la rama):
   PR de enunciado integrado → `enunciado aprobado`; PR de prueba abierto →
   `en prueba`; integrado → `probado` y se cierra el issue.
5. **Agente al instante.** Webhook de GitHub (issue etiquetado
   `enunciado aprobado`) → tarea de T3 Code → hilo nuevo que intenta la prueba,
   abre el PR y activa la integración automática. Enunciado falso → `bloqueado`
   con el contraejemplo; no cierra → `trabado` con lo intentado.
6. **AGENTS.md**: el PR de prueba se integra solo si la CI pasa; lemas
   auxiliares `private`. `CLAUDE.md` apunta a `AGENTS.md`.

## Fuera de alcance por ahora

Slack, grokbot (sólo tendrá que poner etiquetas), Linear, la tesis.

## Riesgos conocidos

- Los PR del agente salen con la cuenta del dueño del repositorio, que no puede aprobarse a sí
  mismo: todo cambio fuera de `Pruebas/` necesita a Karina, y su invitación al
  repositorio está pendiente.
- El agente sólo corre con la computadora prendida (T3 retiene los avisos).
