# Instrucciones para Codex — coordinación
Lee auditoria/AGENTS.md y SNAPSHOT.md. Antes de trabajar verifica la rama y el SHA base. Si la plataforma permite subagentes, delega las cinco instrucciones de los directorios indicados en paralelo, con razonamiento alto o máximo si está disponible; si no, solicita sesiones independientes. No simules agentes ni resultados. Usa entornos de trabajo aislados si hay comandos concurrentes. Los agentes no hacen commits ni push: entregan sus informes en rutas exclusivas; tú revisas el diff y publicas únicamente auditoria/ en audit/codex, sin PR ni cambios externos.
1. formal/INSTRUCCIONES.md
2. matematica/INSTRUCCIONES.md
3. bibliografia/INSTRUCCIONES.md
4. contraejemplos/INSTRUCCIONES.md
5. referee/INSTRUCCIONES.md
Cada agente guarda INFORME.md en su directorio. Consolida en AUDIT_REPORT.md con matriz por resultado, evidencias, discrepancias, tareas pendientes y preguntas para los investigadores. Comprueba si las discrepancias de estados provienen de generación asíncrona de documentos. No resuelvas desacuerdos por mayoría de agentes. No afirmes novedad ni refutación global de GAIA sin evidencia precisa. Verifica que el diff contra la base sólo contenga auditoria/. No abras PR ni issues hasta revisión humana.
