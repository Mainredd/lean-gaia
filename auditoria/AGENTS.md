# Protocolo de auditoría
Leer también AGENTS.md de la raíz como contexto del equipo original. Nuestra tarea es de auditoría exclusivamente; no ejecutar su ciclo de pruebas, etiquetas o integración.
- Trabajar únicamente en audit/codex o worktrees locales separados de esa rama; escribir sólo dentro de auditoria/. No modificar archivos existentes fuera de ella, configuración, workflows, etiquetas, issues ni PR. No push a main, force-push ni auto-merge. Sólo el coordinador publica commits en audit/codex tras revisar los diffs.
- Auditar el SHA de SNAPSHOT.md, no el main móvil. Registrar versiones, comandos, resultados, errores y fecha. No alterar dependencias fijadas.
- Cada auditor trabaja inicialmente sin leer conclusiones de los otros auditores. Distinguir evidencia de inferencias y no declarar compilación sin ejecutarla. No aceptar afirmaciones bibliográficas sin fuente primaria y localizador preciso; si no hay acceso, marcar pendiente.
- Separar validez de Lean, fidelidad del enunciado, no vacuidad, alcance, originalidad y relevancia. No cambiar hipótesis para obtener una prueba. No presentar sorry como prueba.
- Cada hallazgo incluye ID, severidad, archivo/líneas o declaración Lean, fuente, argumento reproducible, limitaciones y recomendación. Citar enlaces al SHA congelado.
- No publicar fuera del repositorio privado ni enviar contenido privado a servicios externos no autorizados.
