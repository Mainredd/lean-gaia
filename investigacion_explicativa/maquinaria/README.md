# maquinaria/ — scripts del motor de investigación

Python 3.11+ (sólo biblioteca estándar) y bash. Ninguno hace red salvo
`verificar_referencias.py`. Tests: `cd investigacion_explicativa/maquinaria && python3 -m unittest -v`.

| Script | Para qué |
|---|---|
| `crear_espacio.sh <rol> <destino> [--fase N] [--base TAG] [--url URL] [--verificador CLON_AUTOR]` | Clon aislado de una sola ref (tag base de la fase), rama `inv/prog-01/fase<N>-<rol>`, sin refspec de fetch y sin push. |
| `verificar_investigacion.py --fase N --rol R --clon RUTA [--parcial] [--verificador] [--json]` | Verificación mecánica de una entrega: rutas tocadas, nada de Lean, esquemas de claims/referencias/checkpoint, trazabilidad, manifiestos anteriores. Exit 0 sólo si pasa. |
| `verificar_referencias.py REFERENCIAS.toml [--sin-red] [--salida F.json]` | Existencia de arXiv (API de export) y DOI (Crossref), título y año; archivos en `fuentes/`. JSON con `encontrada | no_encontrada | discrepancia | sin_verificar`. |
| `congelar.py --fase N --rol R --clon RUTA [--push]` | Trae la rama del clon (fetch + merge `--no-ff`), crea `inv/prog-01/<rol>-independiente` (o `-revision`, `-dictamen`, `-final`), actualiza `estado.toml`; con la fase completa, `verificacion/MANIFEST_FASE<N>.sha256` y tag `inv/prog-01-fase<N>-congelada`. |
| `precheck.py [--json]` | Exit 0 sólo si hay trabajo para la coordinadora (ver su docstring). Sin red, < 10 s. |
| `checkpoint.py` | Regenera `CHECKPOINT.md` desde `estado.toml`. |
| `estado.py marcar|fase|compuerta|validar` | Cambia `estado.toml` sin editarlo a mano (y regenera `CHECKPOINT.md`). |
| `comun.py`, `motor.py` | Módulos compartidos (esquemas, git, manifiestos; reglas del motor). |

## Ciclo de una tarea (Fase II, ejemplo L2)

```sh
M=investigacion_explicativa/maquinaria
# 0. Una vez, con la autorización de Leo:
python3 $M/estado.py compuerta --limpiar
# 1. Lanzar (precheck dice «lanzar F2-L2»):
bash $M/crear_espacio.sh L2 ~/orca/investigacion/prog-01/F2-L2
python3 $M/estado.py marcar F2-L2 en_curso --clon ~/orca/investigacion/prog-01/F2-L2 --dispatch "$DISPATCH"
#    agente con directorio de trabajo .../F2-L2/investigacion_explicativa,
#    estado.py registra la base HEAD, dispatch y genealogía en PROVENIENCIA.md
# 2. Terminó (CHECKPOINT.toml del clon en completado; precheck dice «terminada»):
python3 $M/estado.py marcar F2-L2 entregado
python3 $M/verificar_investigacion.py --fase 2 --rol L2 --clon ~/orca/investigacion/prog-01/F2-L2
python3 $M/verificar_referencias.py ~/orca/investigacion/prog-01/F2-L2/investigacion_explicativa/L2_fundamentos_aprendizaje/REFERENCIAS.toml \
    --salida investigacion_explicativa/verificacion/referencias-F2-L2.json
python3 $M/estado.py marcar F2-L2 verificando        # o `corregir` si no pasó
# 3. Verificación cruzada (otra familia) -> verificacion/F2-L2.md
python3 $M/estado.py marcar V2-L2 en_curso --clon ~/orca/investigacion/prog-01/V2-L2 --dispatch "$DISPATCH"
python3 $M/estado.py marcar V2-L2 entregado --veredicto aprobado   # leído verificacion/F2-L2.md
#    (si hay observaciones: F2-L2 -> corregir, V2-L2 -> pendiente; tope max_rondas_correccion)
# 4. Commit de estado.toml, CHECKPOINT.md y verificacion/, y congelar:
python3 $M/congelar.py --fase 2 --rol L2 --clon ~/orca/investigacion/prog-01/F2-L2
# 5. Con las cuatro congeladas, congelar.py escribe el manifiesto y el tag de la fase;
#    `--push` (o un push a mano de la rama y los tags) y después:
python3 $M/estado.py fase 3
```

Notas:
- La rama `inv/prog-01` impide ramas `inv/prog-01/...` en el mismo repo (git no
  permite una ref y un «directorio» con el mismo nombre). Por eso las ramas de
  trabajo existen sólo en los clones y `congelar.py` las trae a `FETCH_HEAD`;
  quedan registradas por sus tags.
- Nada de la Fase II se empuja a GitHub hasta que estén las cuatro entregas.
- Para revisar una entrega desde otro clon: `crear_espacio.sh L2 DESTINO --fase 3 --verificador CLON_AUTOR`. Se conserva el commit de entrega, la rama y el tag base y se desactivan fetch y push. Usar la maquinaria de la coordinadora y `verificar_investigacion.py --verificador` sobre esa copia. Ese modo admite refs de seguimiento de origin y archivos no versionados externos al rol. Los cambios versionados y los archivos sueltos del rol siguen siendo errores.
- Para cada lanzamiento, incluida una corrección, dar `--dispatch ID`. También se admite la nota previa `--nota "dispatch ID"`. El commit base registrado es HEAD al lanzar; si el worker puede haber avanzado, capturar el SHA antes del dispatch y pasarlo con `--base SHA`. En la consolidada, registrar como base el commit de coordinación y enumerar en el encargo los cuatro SHA revisados.
- Las fases III a V siguen `../PROTOCOLO_FASES_III_V.md`. Entregar el complemento con el encargo de Fase III porque el tag congelado antecede al complemento. Verificar cada revisión y marcarla `verificando`. Al recibir la auditoría conjunta, versionar su salida, marcar `V3-consolidada entregado --veredicto aprobado|observaciones` y congelar cada clon. El último congelamiento cierra la auditoría. Las auditorías secundarias se lanzan sobre tareas ya congeladas y se cierran por separado.
- Sólo los errores justifican marcar `corregir`. El motor cuenta las rondas efectivamente lanzadas. Agotar el tope deja la tarea bloqueada y despierta a la coordinadora. Las precisiones acompañan la entrega a la fase siguiente.
