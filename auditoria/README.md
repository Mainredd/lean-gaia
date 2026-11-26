# Auditoría científica independiente — Codex

Base congelada: 52e9c8ab3ef370999918a6c45fe84c9dd0f8acb1. Consultar SNAPSHOT.md y AGENTS.md.

Objetivo: evaluar corrección formal, fidelidad matemática, alcance bibliográfico y originalidad, no maximizar teoremas probados. Los hallazgos son propuestas de discusión para Carina y Leo.

## Ejecución
Desde la raíz de un checkout de audit/codex, iniciar Codex y entregar auditoria/COORDINADOR.md. Cinco auditores independientes escriben en sus propios directorios; el coordinador consolida en AUDIT_REPORT.md. Si no hay subagentes disponibles, ejecutar sesiones independientes sobre la misma base. No se han ejecutado todavía las auditorías.

No modificar main ni abrir PR/issues automáticamente. Los experimentos Lean se guardan en auditoria/lean/ con instrucciones reproducibles; no se importan al proyecto original.
