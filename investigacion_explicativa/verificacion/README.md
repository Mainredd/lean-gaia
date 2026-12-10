# verificacion/ — salidas de los verificadores

Los investigadores no escriben acá. Lo escriben la coordinadora y los scripts:

- `F2-L1.md`, `F3-L2.md`, `F4-L5.md`, … — informe de la verificación cruzada
  de cada tarea (lo redacta el verificador de la otra familia de modelos; la
  coordinadora lo copia y lo commitea). Empieza con una línea
  `Veredicto: aprobado | observaciones` y lista, por referencia y por claim,
  lo encontrado.
- `referencias-<tarea>.json` — salida de `maquinaria/verificar_referencias.py`.
- `MANIFEST_FASE2.sha256`, `MANIFEST_FASE3.sha256`, … — hashes de lo
  congelado al cerrar cada fase (los escribe `maquinaria/congelar.py`; se
  comprueban con `sha256sum -c` desde la raíz del repositorio).
