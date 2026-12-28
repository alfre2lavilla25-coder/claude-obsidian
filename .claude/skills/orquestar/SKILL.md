---
name: orquestar
description: Lleva una tarea de principio a fin con el equipo de agentes (Explore, programador y revisor).
argument-hint: "[qué quieres lograr]"
disable-model-invocation: true
---

# Orquestar

Tarea: $ARGUMENTS

Tú diriges: aclaras, planeas, decides y compruebas. Los agentes leen, escriben y revisan. Ellos no ven esta conversación, así que en cada encargo incluye el objetivo, las rutas y los límites.

## 1. Aclarar

Si no hay tarea, pregunta cuál es. Si es pequeña (un archivo y sin decisiones), dilo y hazla tú, sin agentes.

Consulta `memoria/` si existe. Pregunta solo lo que cambie el resultado: una pregunta por vez, con tu recomendación.

## 2. Explorar

Si hay que leer muchos archivos, envía a `Explore` con una pregunta concreta. Si son dos o tres, léelos tú.

## 3. Planear

Escribe `plan.md` con:

- objetivo y qué queda por fuera;
- pasos y archivos que se tocan;
- cómo se comprueba que quedó bien, con comandos o acciones concretas;
- el riesgo principal.

Si ya existe un `plan.md` de otro trabajo, pregunta antes de reemplazarlo.

Muestra un resumen y **detente**. No sigas hasta que el usuario escriba «impleméntalo».

## 4. Implementar

Envía a `programador` la ruta de `plan.md`. No pongas a dos agentes a editar los mismos archivos.

## 5. Revisar

Envía a `revisor` el pedido original, `plan.md` y los archivos cambiados. No le cuentes qué esperas que encuentre.

Comprueba tú cada hallazgo antes de aceptarlo. Devuelve a `programador` solo los reales. Máximo dos vueltas: si sigue fallando, detente y explica qué pasa.

## 6. Cerrar

Ejecuta tú la comprobación principal y entrega:

- qué cambió;
- qué se comprobó y con qué resultado;
- qué quedó pendiente o sin comprobar.

Si existe `memoria/`, anota ahí las decisiones y los pendientes. Pregunta antes de guardar una versión en Git, publicar, enviar o borrar.
