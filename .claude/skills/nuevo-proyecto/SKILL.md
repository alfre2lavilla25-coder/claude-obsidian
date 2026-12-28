---
name: nuevo-proyecto
description: Prepara una carpeta para trabajar con el equipo de agentes - versiones con Git, memoria del proyecto y CLAUDE.md.
argument-hint: "[de qué trata el proyecto]"
disable-model-invocation: true
---

# Nuevo proyecto

Proyecto: $ARGUMENTS

Prepara la carpeta actual. No borres ni reemplaces nada que ya exista: complétalo.

1. **Mira qué hay.** Si es la carpeta personal, el escritorio o Descargas, detente y pide una carpeta propia para el proyecto.
2. **Pregunta lo que falte:** qué es, para quién y cómo se sabrá que quedó bien. Una pregunta por vez y máximo tres.
3. **Muestra lo que vas a crear** y espera el sí.
4. **Git.** Si no hay repositorio, créalo. Asegura que `.gitignore` incluya `.env`, `.claude/agent-memory-local/` y `.claude/settings.local.json`.
5. **Memoria.** Si el CLAUDE.md ya nombra otro lugar para la memoria, usa ese y no crees `memoria/`. Si no, crea lo que falte:
   - `memoria/decisiones.md`: fecha, qué se decidió y por qué.
   - `memoria/pendientes.md`: qué falta, quién lo tiene y para cuándo.
6. **CLAUDE.md.** Agrega, en menos de 20 renglones: qué es el proyecto, cómo se comprueba y esta regla: «Consulta `memoria/` antes de planear y anota ahí las decisiones al terminar. Nunca guardes claves ni datos privados».
7. **Primera versión.** Revisa que no haya claves ni datos privados y pregunta antes de hacer el commit.

Si el repositorio es público, avisa que `memoria/` también lo será y ofrece excluirla en `.gitignore`.

Al final sugiere el siguiente paso: `/orquestar` con la primera tarea.
