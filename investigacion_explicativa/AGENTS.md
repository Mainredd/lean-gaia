# investigacion_explicativa — reglas para agentes

Esta carpeta es una investigación matemática, no el ciclo de formalización.
**Estas reglas anulan el `AGENTS.md` de la raíz del repositorio** (issues,
etiquetas, enunciados, pruebas, `lake build`, pull requests): nada de eso se
aplica acá. Del `AGENTS.md` raíz siguen valiendo sólo dos cosas: no tocar
`main` y no hacer `git push --force`.

## Si sos investigador (L1–L4) o referee (L5)

1. Leé `PROTOCOLO.md` (común) y el `PROTOCOLO.md` de tu carpeta (tu mandato).
2. Trabajás en un clon propio, en la rama `inv/prog-01/fase<N>-<Lk>`. No cambies
   de rama, no hagas `git fetch`, no busques otras ramas ni otros clones.
3. Escribí sólo dentro de tu carpeta. No toques `PROTOCOLO.md` (ni el común ni
   el tuyo), `estado.toml`, `CHECKPOINT.md`, `verificacion/`, `maquinaria/` ni
   nada fuera de `investigacion_explicativa/<tu carpeta>/`.
4. Nada de Lean: ni archivos `.lean`, ni `lake`, ni `LeanGaia/`.
5. Registrá cada afirmación en el archivo de claims y cada referencia en el de
   referencias (ver «Registro» en `PROTOCOLO.md`). Nunca inventes una
   referencia: si no leíste la fuente, va como `pendiente`.
6. Trabajá por bloques: al cerrar cada uno, actualizá `CHECKPOINT.toml` y
   commiteá (`Lk: B<n> <qué>`).
7. **No empujes.** El push está desactivado; la coordinadora recoge tu rama.
8. Antes de declarar terminado, corré desde esta carpeta
   `python3 maquinaria/verificar_investigacion.py --fase <N> --rol <Lk> --clon ..`
   hasta que pase; después `estado = "completado"` en `CHECKPOINT.toml` y commit.
9. Si estás trabado, `estado = "bloqueado"` con el motivo en `pendientes`, commit,
   y terminá.

Desde la Fase III rige también `PROTOCOLO_FASES_III_V.md` (adjunto al encargo si el clon parte del tag congelado). Cualquier rol puede correr cálculos reproducibles en su propio `scratch/`. En Fase II, L3 puede correr cálculos numéricos pequeños en `L3_ejemplos_obstrucciones/scratch/`
(ver su `README.md`).

## Si sos verificador cruzado

El encargo identifica las entregas y la genealogía de los autores y verificadores. En Fase III la auditoría es consolidada. Revisás
forma y respaldo, no dirección: si las referencias existen y dicen lo que se
cita, si cada afirmación tiene etiqueta y claim, si las `[DEMOSTRADO-AQUÍ]`
cierran, si se respeta el formato, si no hay Lean. Escribís sólo el archivo que
te indique la coordinadora (`verificacion/<tarea>.md`), que empieza con
`Veredicto: aprobado` o `Veredicto: observaciones`. No modificás el entregable.

## Si sos la coordinadora

- `estado.toml` lo cambian sólo `maquinaria/estado.py` y `maquinaria/congelar.py`;
  `CHECKPOINT.md` se regenera desde él (`maquinaria/checkpoint.py`).
- Corré siempre tu copia de los scripts (la de `inv/prog-01`), nunca la de un clon.
- Ver `maquinaria/README.md` para el ciclo completo.
