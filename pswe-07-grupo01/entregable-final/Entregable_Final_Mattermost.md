# Entrega final de Mattermost

**Universidad CENFOTEC · Maestría Profesional en Ingeniería del Software**\
**Curso:** PSWE-07, Procesos y Administración de Software, C3 2026\
**Docente:** Shirley Ramírez Cordero\
**Grupo 01:** Alexander Gatica (`agvor`), José Cisneros (`megachivo`) y Juan Ignacio González (`J-IgnacioGC`)\
**Corte:** 28 de noviembre de 2026 · **Hito de entrega y demostración:** 30 de noviembre de 2026

Este informe complementa el avance del 9 de noviembre. Al corte se entregaron las 12 tareas del plan y las dos mejoras web de Mattermost Team Edition. El código de ambas mejoras está integrado en `master` del fork del grupo. La versión validada al cierre es `57e05f427ea81eecea83093b3dbcd8e4e85d0c6c`. [Avance 2][avance2] · [Repositorio del grupo][repo] · [Versión validada][version].

## 1. Plan actualizado y avance final

El 9 de noviembre ya se habían validado las tareas de preparación y seguimiento (G-01 a G-04) y el incremento de administradores (TA-01 a TA-04). Ese día se integró el segundo avance y su corrección documental. Desde entonces se completó el incremento de secciones desplegables (DT). El equipo mantuvo los roles del plan y el hito del 30 de noviembre. [Tablero de ejecución][tablero] · [Corrección del avance 2][pr27].

*Tabla 1. Ventanas del avance 2 y fechas reales de entrega, en noviembre de 2026.*

| Tarea | Responsable | Plan | Entrega | Resultado y evidencia |
|---|---|---:|---:|---|
| DT-01 | José | 9–10 | 16 | Sintaxis, alcance y casos de aceptación acordados. [PR #26][pr26] |
| DT-02 | José | 11–18 | 23 | Detección de secciones, renderizado seguro y control por teclado. [PR #28][pr28] |
| DT-03 | José | 19–23 | 23 | Vista previa, publicación y edición integradas, con pruebas de consistencia y regresión. [PR #29][pr29] |
| DT-04 | Juan Ignacio | 24–25 | 28 | Pruebas E2E y validación de la versión integrada. [PR #30][pr30] · [Validación][dt04v] |

Juan Ignacio revisó DT-01 a DT-03. José revisó DT-04 y Alexander validó las cuatro tareas. DT-01 y DT-02 se entregaron 6 y 5 días naturales después de su fecha objetivo. DT-03 se entregó en su fecha objetivo y DT-04, 3 días después. El cierre técnico del 28 dejó el hito final del 30 en su fecha prevista.

## 2. Mejoras y evidencia

### 2.1. Identificación de administradores del equipo

La lista incorporó etiquetas de rol y un filtro que combina búsqueda y paginación e incluye a los System Admin que son miembros del equipo. TA-04 comprobó el resultado por rol en `38555bc2`, con 23 pruebas web en tres suites y 9 comprobaciones de API aprobadas. [Comparación antes y después][ta-evidencia] · [CI de la versión validada][ta-ci].

![Lista de miembros con el filtro Admins y las etiquetas de rol](../evidencia-incremento1/issue-37406/capturas/02-miembro-filtro-admins.png)

*Figura 1. Un miembro aplica el filtro de administradores.*

### 2.2. Secciones desplegables en los mensajes

En la versión base, la vista previa mostraba las etiquetas como texto y dejaba el contenido visible. La versión entregada muestra el resumen como un control que el lector puede abrir o cerrar con clic, Enter o Espacio. La sección inicia cerrada por defecto y abierta con `<details open>`. El mismo comportamiento se aplica en vista previa, publicación y edición. La interacción es local a cada lector. [Evidencia base][dt-base] · [Sintaxis y casos de aceptación][dt-criterios].

![Vista previa en la versión base con las etiquetas visibles como texto](../evidencia-base/issue-38480/capturas/02-preview-details.png)

*Figura 2. Antes de la mejora, la vista previa mostraba las etiquetas y el contenido.*

![Vista del lector en la versión integrada con una sección cerrada y otra abierta](DT-04/validacion-integrada.png)

*Figura 3. Después de la mejora, el lector ve una sección cerrada y la variante abierta.*

En la versión integrada pasaron las 10 pruebas de Playwright en Chromium (7 funcionales y 3 de preparación) y las 384 pruebas de regresión de 12 suites. La validación en Chromium cubrió clic, teclado, foco, estados en el árbol de accesibilidad y entradas inválidas. Con dos cuentas se comprobó que abrir la sección como autor conserva el estado inicial para otro lector. [Código de la prueba][dt-spec] · [Validación y captura del lector][dt04v].

### 2.3. Arquitectura entregada

Las dos mejoras se implementaron en la aplicación web. La lista reutiliza las consultas de miembros del servidor. En los mensajes, `PostMarkdown` comparte el recorrido entre vistas. El formateador reconoce las secciones válidas y reutiliza el Markdown sanitizado para el resumen y el cuerpo. El conversor crea `DetailsSection`, que gestiona la interacción del lector. Esta reutilización acotó el cambio al cliente y concentró las pruebas de regresión en los componentes web compartidos. [Código entregado][version] · [C4 de contexto][c4-contexto] · [Componentes de la lista de miembros][c4-ta].

![C4 de contenedores de Mattermost con ambos incrementos](diagramas/arquitectura-c4-contenedores.png)

*Figura 4. C4 nivel 2. Contenedores que intervienen en las dos mejoras.*

![C4 de componentes web para renderizar secciones desplegables](diagramas/arquitectura-c4-componentes.png)

*Figura 5. C4 nivel 3. Componentes web del segundo incremento.*

## 3. Dificultades y ajustes del proceso

- **Espera y dependencias.** DT-02 pasó 4,43 días hábiles en cola de revisión. Para llegar al 23 de noviembre, José adelantó DT-03 sobre los cambios de DT-02 y documentó dos excepciones, una a la dependencia y otra al límite de una tarea en Revisión. El equipo revisó primero DT-02 e integró ambas tareas en ese orden. El solapamiento conservó la fecha de DT-03, a costa de tener dos PR dependientes en revisión. [Inicio de DT-03][dt03-dep] · [Excepción de revisión][dt03-wip].
- **Comportamiento entre vistas.** El equipo comprobó que al editar el mensaje podía conservarse el estado inicial anterior, y que abrir una sección larga requería volver a medir el mensaje para que apareciera «Mostrar más». DT-03 corrigió ambos casos y añadió pruebas para las tres vistas y los mensajes ordinarios. [PR #29][pr29] · [Validación de DT-03][dt03v].
- **Traspaso entre roles.** El acuerdo de G-03 pedía mencionar al siguiente rol y responder o actuar en un día hábil. En DT-01 faltó la mención al validador y este lo señaló al aceptar la tarea. En DT-04 el revisor dejó la mención y el validador registró el SHA y la comprobación integrada. [Acuerdo de G-03][traspaso] · [Validación de DT-01][dt01v] · [Validación de DT-04][dt04v].

Los issues, los PR y los eventos de etiquetas documentan el flujo. GitHub Actions ejecutó los controles por componente y generó los datos de seguimiento. DT-04 añadió evidencia integral de navegador al cierre del incremento. [Tablero][tablero] · [Guía CI/CD][ci] · [Workflow de métricas][workflow].

## 4. Métricas alcanzadas

Se conservaron las definiciones del avance 2. El *lead time* mide desde Lista para iniciar hasta Entregada. La espera de revisión mide desde Revisión hasta el inicio de la primera revisión. La aceptación se mide en la primera validación concluida. Los tiempos se expresan en días hábiles de lunes a viernes, con 24 horas por día y zona de Costa Rica. [Reporte del incremento TA][ta-metricas] · [Script de cálculo][metricas].

*Tabla 2. Resultados por incremento frente a las metas originales.*

| Métrica | Meta | TA (4 tareas) | DT (4 tareas) |
|---|---|---:|---:|
| Mediana de *lead time* | Hasta 5 días hábiles | 3,07 · Cumple | 4,71 · Cumple |
| Revisión iniciada en hasta 2 días hábiles | Al menos 80 % | 100 % (4/4) · Cumple | 75 % (3/4) · No cumple |
| Aceptación en primera validación | Al menos 80 % | 100 % (4/4) · Cumple | 100 % (4/4) · Cumple |

Para DT-04 se usó la [entrada a Lista para iniciar][dt04-lista] y la [aprobación integrada del 28][dt04v] como cierre del corte. El intervalo fue 4,56 días hábiles y la primera validación fue aceptada. Las tareas G se miden aparte. Su mediana fue 5,95 días hábiles, con 2 de 4 revisiones dentro de 2 días y 4 de 4 primeras validaciones aceptadas.

*Tabla 3. Comparación de las tareas de implementación, en días hábiles.*

| Tarea | *Lead time* | Espera de revisión |
|---|---:|---:|
| [TA-02][ta02] | 3,07 | 0,20 |
| [TA-03][ta03] | 3,08 | 0,01 |
| [DT-02][dt02] | 4,86 | 4,43 |
| [DT-03][dt03] | 0,44 | 0,04 |

La mediana de implementación pasó de 3,07 a 2,65 días. DT-03 se registró como lista con trabajo de DT-02 en curso, lo que limita la comparación. En DT, tres de cuatro revisiones comenzaron en un día hábil o menos (75 % frente a la meta de 80 % del acuerdo de G-03). El inicio efectivo de validación se registró de forma insuficiente para medir esa parte del acuerdo. La muestra y las diferencias de alcance impiden atribuir la variación al acuerdo de traspaso. El 100 % de aceptación mide la primera validación e incluye tareas corregidas durante Revisión, como TA-02.

## 5. Riesgos al cierre

Se conserva la escala de probabilidad e impacto de 1 a 3 del avance 2. La prioridad es su producto. Los valores 1–2 indican prioridad baja, 3–4 media y 6–9 alta.

*Tabla 4. Riesgos revisados al 28 de noviembre.*

| Riesgo | Prioridad antes → residual | Evidencia y respuesta | Responsable |
|---|---|---|---|
| R1. Permisos o resultados incompletos en el filtro | 3 → 3, media | Se verificaron roles y paginación con pruebas web y de API. Queda el riesgo de regresión en la lista. | Alexander |
| R2. Salida insegura o diferencias entre vistas | 6 → 3, media | Se acotó la sintaxis y se probaron entradas inválidas, las tres vistas y la interacción en Chromium. Persiste el riesgo al cambiar el procesamiento de Markdown. | José |
| R3. Dependencias de CI en el fork | 2 → 2, baja | Se mantuvieron los controles por componente y se registró CI en verde para la revisión de DT-04. | Alexander |
| R4. Espera de revisión y disponibilidad | 6 → 6, alta | La espera de DT-02 desplazó tareas y llevó a solapar revisiones. El margen del cierre permitió mantener el hito final. | Juan Ignacio |
| R5. Registro incompleto del seguimiento | 4 → 4, media | Las etiquetas permitieron medir el flujo. El inicio de validación quedó incompleto como dato de seguimiento. | Juan Ignacio |

## 6. Costos actualizados

La tarifa académica del avance 2 es de ₡5.000 por hora-persona (h-p). Se sumaron los minutos de ejecución, revisión y validación registrados en los issues de las 12 tareas. [Incidencias G][hist-g] · [Incidencias TA][hist-ta] · [Incidencias DT][hist-dt].

*Tabla 5. Esfuerzo de las tareas planificadas frente al registro al corte.*

| Grupo | Plan (h-p) | Registro (h y min) |
|---|---:|---:|
| G | 16 | 14 h 55 min |
| TA | 15 | 15 h 55 min |
| DT | 18 | 7 h 40 min |
| **Total** | **49** | **38 h 30 min** |

Las 38,50 h-p registradas valen ₡192.500. Se mantienen 6 h-p retrospectivas del primer avance y 6 h-p estimadas para el cierre y la demostración. La proyección al corte es de **50,50 h-p y ₡252.500**, frente a un costo base de ₡305.000 y un presupuesto con contingencia de ₡332.500. El registro disponible no muestra gastos adicionales ni uso imputado de la reserva. El costo del cierre queda proyectado hasta contar con sus horas efectivas. En DT hubo menos esfuerzo registrado que el previsto, aunque varias tareas se entregaron después de su fecha objetivo.

## 7. Lecciones aprendidas

1. **Reservar tiempo de revisión además de avisar.** La mención hizo visible el traspaso, pero DT-02 esperó 4,43 días hábiles. Para un próximo incremento, el equipo reservaría una ventana de revisión al preparar la tarea y revisaría el plan al vencer el plazo de un día.
2. **Validar el recorrido completo sobre la versión integrada.** Compartir el renderizado redujo la duplicación. La edición y «Mostrar más» mostraron que las pruebas del analizador por sí solas dejaban casos sin verificar. Conviene conservar pruebas por vista y una reproducción E2E sobre el SHA entregado.
3. **Registrar inicio de validación y retrabajo de revisión.** Las etiquetas permitieron reconstruir la cola de revisión y los comentarios permitieron calcular esfuerzo. Registrar el inicio de validación y las devoluciones de Revisión permitiría distinguir espera, trabajo y correcciones en el siguiente ciclo.

## 8. Coevaluación del equipo

Las notas sugeridas se basan en la coevaluación acordada el 9 de noviembre y en los aportes registrados desde ese avance. Quedan sujetas a confirmación del equipo. [Coevaluación del avance 2][coevaluacion].

| Integrante | Nota sugerida | Aporte observado |
|---|---:|---|
| Alexander Gatica | 100 | Planificación y CI/CD, entrega del filtro y validación de DT-01 a DT-04. |
| José Cisneros | 100 | Definición de las dos mejoras, implementación de DT-02 y DT-03 y revisión de DT-04. |
| Juan Ignacio González | 100 | Evaluación del proceso, revisión de DT-01 a DT-03 y pruebas y evidencia de DT-04. |

## 9. Fuentes y uso de IA

- Ramírez Cordero, S. *Consigna general de entregables 1, 2 y final del proyecto del curso*. CENFOTEC, C3 2026, pp. 2 y 8–9.
- Grupo 01. *Avance y mejora del proceso de desarrollo en Mattermost*, 9 de noviembre de 2026. Línea base del plan, métricas, riesgos y costos. [Avance 2][avance2].
- Se usó Claude para preparar pruebas E2E a partir de los criterios de DT-01 y Codex para revisar la consigna, contrastar el historial, recalcular indicadores y preparar el informe y el PDF. El equipo ejecutó y validó las pruebas de DT-04. Las consultas representativas están en `PROMPTS_USO_IA.md`, en el repositorio. [Registro de DT-04][dt04].

[repo]: https://github.com/agvor/mattermost
[version]: https://github.com/agvor/mattermost/tree/57e05f427ea81eecea83093b3dbcd8e4e85d0c6c
[avance2]: https://github.com/agvor/mattermost/blob/f7d598238b/pswe-07-grupo01/entregable02/Entregable_2_Mattermost.md
[tablero]: https://github.com/users/agvor/projects/1
[pr26]: https://github.com/agvor/mattermost/pull/26
[pr27]: https://github.com/agvor/mattermost/pull/27
[pr28]: https://github.com/agvor/mattermost/pull/28
[pr29]: https://github.com/agvor/mattermost/pull/29
[pr30]: https://github.com/agvor/mattermost/pull/30
[hist-g]: https://github.com/agvor/mattermost/issues/3
[hist-ta]: https://github.com/agvor/mattermost/issues/4
[hist-dt]: https://github.com/agvor/mattermost/issues/5
[ta02]: https://github.com/agvor/mattermost/issues/11
[ta03]: https://github.com/agvor/mattermost/issues/12
[dt02]: https://github.com/agvor/mattermost/issues/15
[dt03]: https://github.com/agvor/mattermost/issues/16
[dt04]: https://github.com/agvor/mattermost/issues/17
[dt01v]: https://github.com/agvor/mattermost/issues/14#issuecomment-6927070285
[dt03-dep]: https://github.com/agvor/mattermost/issues/16#issuecomment-7089328633
[dt03-wip]: https://github.com/agvor/mattermost/issues/16#issuecomment-7091056349
[dt03v]: https://github.com/agvor/mattermost/issues/16#issuecomment-7107428809
[dt04-lista]: https://github.com/agvor/mattermost/issues/17#event-37032789447
[dt04v]: https://github.com/agvor/mattermost/issues/17#issuecomment-7244387287
[traspaso]: https://github.com/agvor/mattermost/issues/8#issuecomment-6725454185
[coevaluacion]: https://github.com/agvor/mattermost/issues/9#issuecomment-6754419178
[ta-ci]: https://github.com/agvor/mattermost/actions/runs/40946449657
[ta-metricas]: https://github.com/agvor/mattermost/actions/runs/42400065597
[ta-evidencia]: https://github.com/agvor/mattermost/blob/57e05f427e/pswe-07-grupo01/evidencia-incremento1/issue-37406/README.md
[dt-base]: https://github.com/agvor/mattermost/blob/57e05f427e/pswe-07-grupo01/evidencia-base/issue-38480/README.md
[dt-criterios]: https://github.com/agvor/mattermost/blob/817f763328/pswe-07-grupo01/entregable02/DT-01_definicion.md
[dt-spec]: https://github.com/agvor/mattermost/blob/57e05f427e/e2e-tests/playwright/specs/functional/channels/messaging/collapsible_sections.spec.ts
[c4-contexto]: https://github.com/agvor/mattermost/blob/f7d598238b/pswe-07-grupo01/entregable01/arquitectura-c4-contexto.mmd
[c4-ta]: https://github.com/agvor/mattermost/blob/f7d598238b/pswe-07-grupo01/entregable02/arquitectura-c4-componentes.mmd
[ci]: https://github.com/agvor/mattermost/blob/57e05f427e/pswe-07-grupo01/github/CI_CD.md
[workflow]: https://github.com/agvor/mattermost/blob/57e05f427e/.github/workflows/pswe07-proceso.yml
[metricas]: https://github.com/agvor/mattermost/blob/57e05f427e/pswe-07-grupo01/github/metricas.py
