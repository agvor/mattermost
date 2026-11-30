# Registro de prompts de apoyo del proyecto

Este registro reúne las consultas representativas de los dos avances y de la entrega final. Los prompts se normalizaron para permitir su reutilización. El equipo conservó la responsabilidad de revisar y validar los resultados.

## Entregable 1

### 1. Evaluar si un issue es apto para el proyecto

```text
Analice el issue de software disponible en:

<URL_DEL_ISSUE>

Considere en su totalidad la consigna del proyecto ubicada en:

<RUTA_AL_PDF_DEL_PROYECTO>

Determine si el issue tiene un alcance apropiado para un proyecto de maestría
del curso Procesos de Ingeniería de Software. Evalúe, como mínimo:

- alineación con los objetivos y entregables del curso;
- tamaño y viabilidad para un equipo de tres personas;
- complejidad técnica y partes del sistema potencialmente afectadas;
- oportunidades para aplicar planificación, estimación, gestión de riesgos,
  requisitos, diseño, pruebas, control de versiones, CI/CD y mejora continua;
- riesgos, dependencias e incertidumbres;
- evidencia que debería capturarse antes y después del cambio;
- alcance recomendado y exclusiones explícitas.

No implemente la solución. Concluya con uno de estos dictámenes: apto, apto con
ajustes de alcance o no apto, y justifique la decisión con referencias concretas
al issue y a la consigna.
```

### 2. Revisar coherencia del plan y del documento

```text
Revise <RUTA_ENTREGABLE_UNIFICADO> contra la consigna del proyecto y el calendario
oficial del curso. Actúe como revisor académico de una maestría en ingeniería de
software.

Compruebe que:

- los hitos coincidan con los avances de las semanas 6 y 11 y la entrega final de
  la semana 14;
- cada actividad tenga un responsable identificable y un revisor diferente;
- exista trazabilidad entre issues, incrementos, criterios, tareas, pruebas y
  evidencia;
- las métricas tengan definición, fuente y meta inicial;
- el diagrama C4 sea realmente de nivel contexto y no incluya componentes internos;
- las afirmaciones estén respaldadas y no se presenten supuestos como resultados.

Devuelva primero los hallazgos ordenados por impacto y después una propuesta de
redacción mínima para corregirlos. Mantenga el documento claro, conciso y dentro
del límite de extensión indicado por la consigna.
```

### 3. Preparar un ambiente de desarrollo reproducible

```text
Prepare una guía reproducible para configurar y ejecutar el repositorio ubicado en
<RUTA_AL_REPOSITORIO>. Use como referencia la guía oficial de desarrollo de
Mattermost y verifique en el repositorio las versiones requeridas de Go, Node.js y
demás herramientas antes de recomendar comandos.

El ambiente objetivo es Windows con WSL2, Ubuntu, VS Code conectado a WSL y Docker
Engine ejecutándose dentro de Linux. No use Docker Desktop. Para instalar Docker,
remita a la documentación oficial de Ubuntu e incluya la posinstalación necesaria
para que el usuario Linux pueda ejecutar Docker sin sudo, explicando el riesgo del
grupo docker.

La guía debe cubrir:

- requisitos y validaciones previas;
- clonación del fork y fijación del commit base;
- instalación y comprobación de versiones;
- puertos o servicios locales que puedan generar conflictos;
- build separado del frontend y del servidor;
- inicio, comprobación y detención del ambiente;
- resultado esperado de cada etapa;
- solución de los errores más probables.

No suponga que un comando funcionó: distinga instrucciones de resultados verificados.
Mantenga actualizado un archivo Markdown que pueda seguir otra persona del equipo
desde una máquina nueva.
```

### 4. Proponer casos de prueba para los criterios de aceptación

```text
Revise los criterios de aceptación definidos en <RUTA_ENTREGABLE> para los issues
#37406 y #38480. Proponga casos de prueba positivos, negativos y de regresión que
puedan ejecutarse sobre Mattermost web.

Incluya permisos por rol, búsqueda, paginación, estados vacíos, vista previa,
publicación, edición, teclado y foco. Para la sintaxis desplegable, agregue entradas
incompletas y casos maliciosos relacionados con XSS. Relacione cada prueba con un
criterio de aceptación y describa el resultado observable esperado.

No genere ni modifique código. Trate los casos como propuestas que deben revisarse
contra el comportamiento actual, las prácticas de OWASP y las pruebas existentes
del repositorio antes de incorporarlos.
```

## Entregable 2

### 1. Revisar la planificación del segundo avance

```text
Revise el plan descrito en <RUTA_PLAN_DEL_PROYECTO> considerando la consigna
<RUTA_CONSIGNA> y el alcance aprobado en <RUTA_ENTREGABLE_ANTERIOR>.

Identifique vacíos o inconsistencias en:

- actividades, fechas, capacidad y dependencias;
- responsabilidades de ejecución, revisión y validación;
- evidencia necesaria para demostrar el avance;
- continuidad entre los incrementos del proyecto.

Presente observaciones y recomendaciones concretas para que el equipo
evalúe los ajustes. Mantenga costos y riesgos pendientes cuando todavía
no corresponda desarrollarlos. Distinga trabajo previsto de resultados
respaldados por evidencia.
```

### 2. Evaluar la descomposición de una mejora en tareas

```text
Considere la mejora <DESCRIPCION_O_URL_DEL_ISSUE>, sus criterios de aceptación
<CRITERIOS> y el backlog <RUTA_BACKLOG>.

Evalúe si las tareas tienen tamaño acotado, un resultado verificable y
dependencias claras. Sugiera ajustes para cubrir análisis, implementación,
pruebas y documentación sin duplicar actividades.

Compruebe que cada tarea tenga un responsable, un revisor distinto y una
persona que valide el resultado. Incluya las actividades generales de
preparación del entorno, documentación inicial y CI/CD cuando correspondan.

Relacione las recomendaciones con los criterios de aceptación y señale
las decisiones que requieran análisis técnico adicional del equipo.
```

### 3. Revisar el flujo de seguimiento y medición

```text
Revise el flujo de trabajo descrito en <RUTA_PROCESO> para un equipo que
utiliza <HERRAMIENTA_KANBAN>.

Compruebe que sean claros:

- la relación entre historias, tareas y pull requests;
- la asignación de responsables y los traspasos entre roles;
- las condiciones para iniciar, revisar, validar y cerrar una tarea;
- el tratamiento de bloqueos, devoluciones y límites de trabajo en curso;
- los eventos necesarios para medir lead time, espera de revisión y
  aceptación sin retrabajo.

Identifique ambigüedades y proponga reglas sencillas. Para cada métrica
indique fuente, inicio y fin de medición, unidad de observación y posibles
duplicaciones. No suponga que mover una tarjeta demuestra aceptación
funcional ni que el tiempo transcurrido equivale al esfuerzo trabajado.
```

### 4. Contrastar la estrategia de integración y entrega

```text
Revise la estrategia de ramas y CI/CD de <RUTA_PROCESO> contra los workflows
y comandos existentes en <RUTA_REPOSITORIO>.

Evalúe si contempla:

- ramas breves por tarea y pull requests hacia <RAMA_INTEGRACION_DEL_FORK>;
- revisión independiente y controles pertinentes antes de integrar;
- pruebas unitarias, de integración y funcionales según el cambio;
- identificación de código y artefactos mediante SHA;
- despliegue reproducible, comprobación del resultado y recuperación de
  la versión anterior;
- evidencia de ejecución vinculada a cada tarea.

Señale dependencias, filtros de ramas o configuraciones que deban
comprobarse en el fork. Recomiende ajustes fundamentados en los archivos
del proyecto y la documentación oficial, sin dar por ejecutados los
controles todavía pendientes.
```

### 5. Generar y revisar el PDF a partir de Markdown

```text
Genere un PDF a partir de <RUTA_DOCUMENTO_MARKDOWN> utilizando Pandoc
con XeLaTeX. Considere <DOCUMENTO_DE_REFERENCIA> para mantener un formato
consistente y respete <TAMANO_PAPEL>, <MARGENES> y <TAMANO_FUENTE>.

La conversión directa produce tablas que exceden los márgenes y muestra
los bloques Mermaid como código en lugar de diagramas. Prepare los
archivos auxiliares necesarios para resolver estos problemas y explique
su propósito:

- Un filtro Lua para Pandoc: asignar anchos a las columnas, ajustar el
  texto, permitir encabezados repetidos y mantener los títulos junto
  al contenido. El filtro también debe detectar los bloques Mermaid,
  invocar el renderizador e incorporar los PNG resultantes en el PDF,
  conservando las proporciones de las imágenes. Estos ajustes pertenecen
  a la exportación; el Markdown debe conservar su fuente editable.
- Un renderizador de PNG en Python: Pandoc no interpreta Mermaid por sí
  solo. Para los diagramas sencillos del documento, convertir los nodos
  y las conexiones a una representación equivalente con Graphviz y
  generar las imágenes. Documentar el subconjunto de sintaxis admitido
  y detener la exportación si se encuentra una construcción incompatible.
  Regenerar los PNG en cada ejecución para reflejar los cambios de la
  fuente y evitar capturas manuales desactualizadas.
- Un script de generación del PDF: reunir la comprobación de dependencias,
  la ubicación de los archivos y las opciones de Pandoc, XeLaTeX, fuentes,
  márgenes y filtro Lua en un único comando reproducible. El script debe
  iniciar la conversión; el filtro debe coordinar la generación de las
  imágenes mediante el renderizador antes de incorporarlas al PDF.

Agregue títulos en cursiva y numeración consecutiva e independiente para
tablas y figuras: títulos encima de las tablas y debajo de las figuras.
Permita que las tablas continúen en otras páginas con encabezados
repetidos, sin dejar su título separado del inicio de la tabla.

Compruebe que los enlaces, las tildes, los símbolos monetarios y el código
se representen correctamente, sin desbordamientos ni caracteres faltantes.
Revise visualmente el PDF generado y preserve el contenido del documento.

Documente los archivos auxiliares, las dependencias, las instrucciones de
uso y las limitaciones. Distinga el Markdown y los scripts editables de
los PNG y el PDF generados.
```

### 6. Representar la planificación mediante un Gantt definido por código

```text
Sustituya el diagrama de dependencias del calendario de <RUTA_ENTREGABLE>
por un Gantt definido en un archivo fuente editable y versionable.
Conserve el diagrama del proceso que explica los estados de trabajo.

Utilice las tareas, responsables y estimaciones PERT del plan para
mostrar ventanas de ejecución, esfuerzo en horas-persona, dependencias
y fechas de entrega. Use <FECHA_INICIO_ACORDADA> como supuesto de inicio.
Mejore la legibilidad con columnas para tarea, responsable y esfuerzo,
colores por grupo de trabajo, una leyenda y una escala semanal clara,
sin resaltar texto en negrita. Distinga el esfuerzo acumulado del equipo de la
duración de calendario; no convierta horas directamente a días ni
presente tareas pendientes como ejecutadas.

Actualice las fechas de trabajo considerando la disponibilidad del
equipo, las dependencias y los límites de trabajo en curso. Explique
los ajustes y conserve los hitos de entrega. Identifique las cadenas
que requieren seguimiento sin afirmar que se ha calculado una ruta
crítica cuando falta distribuir el esfuerzo y estimar las esperas.

Integre la generación del gráfico en el script del PDF, mantenga el
título y la numeración de la figura y documente cómo editar la fuente
y regenerar la imagen. Compruebe que fechas, responsables y esfuerzo
coincidan con las tablas y que el gráfico sea legible en el PDF.
```

### 7. Redondear el esfuerzo planificado a intervalos de media hora

```text
Actualice <RUTA_ENTREGABLE> y <RUTA_FUENTE_GANTT> para utilizar horas-persona
en intervalos de media hora, redondeadas hacia arriba por tarea. Conserve los valores originales
de PERT y muestre por separado el esfuerzo planificado. Aplique el redondeo
antes de sumar las tareas y explique el criterio con un ejemplo:
3,67 pasa a 4 y 4,33 pasa a 4,5; los múltiplos exactos se mantienen.
Calcule la contingencia como el porcentaje exacto del trabajo pendiente,
sin aplicar de nuevo el redondeo de tareas a esa reserva.

Actualice las etiquetas del Gantt, el presupuesto, la contingencia y el
umbral de actuación, conservando la tarifa, los porcentajes y las fechas
acordadas. Distinga el margen del redondeo de la reserva por riesgos.
Adapte los anchos de la tabla al añadir la columna de planificación,
regenere la imagen y el PDF y compruebe la coherencia de los cálculos.
```


### 8. Ajustar identificación, esfuerzo y alcance de CI

```text
Corrija el anexo de métricas para documentar el marcador de tarea que
requiere el script y su comprobación en G-01. Revise las estimaciones
con supuestos explícitos e incluya implementación, revisión, validación
y coordinación. Distribuya las horas por rol y semana sin superar cuatro
horas por integrante; sincronice calendario, Gantt y presupuesto.
Acote CI a los componentes afectados y al despliegue académico manual.
Reduzca explicaciones repetidas y use la tipografía del entregable 1.
Mantenga las cosas simples y realistas, conserve el alcance funcional
y no presente estimaciones o acuerdos pendientes como hechos ejecutados.
```

### 9. Revisar una tarea como revisor

```text
Revise <RUTA_DEL_ENTREGABLE> y los artefactos de <TAREA> como revisor del
plan descrito en <RUTA_PLAN>. Recalcule las estimaciones, el presupuesto y
la distribución semanal; compruebe que los enlaces existan en <RAMA> y que
el PDF corresponda al Markdown. Ejecute las pruebas del script <RUTA_SCRIPT>
y busque casos del historial que puedan distorsionar las métricas.

Reporte cada hallazgo con su archivo y línea, un caso reproducible y una
propuesta de corrección. Distinga defectos de pendientes sin evidencia y
no modifique etiquetas, estados ni incidencias.
```


### 10. Revisar las tareas y preparar una definición

```text
Revise el estado de las tareas de <REPOSITORIO> asignadas a <USUARIO> según
el flujo de <RUTA_PLAN>: roles, dependencias, etiquetas, límites de trabajo
en curso y evidencia de los PR y de CI. Indique qué puede hacer cada rol y
qué depende de otras personas, sin cambiar etiquetas ni incidencias hasta
que el equipo lo confirme.

Para <TAREA>, localice en el código los componentes y la API afectados,
compruebe cada referencia en la versión actual y proponga la solución y
los casos de aceptación por rol, búsqueda, paginación y resultados vacíos.
Deje como decisiones abiertas lo que corresponde a otras tareas y mantenga
la redacción simple.
```

### TA-03: preparar datos representativos

```text
Prepare un script para completar el equipo local hasta 60 miembros con la
distribución acordada: miembros comunes, tres Team Admins, un System Admin,
un rol doble y un miembro que administre otro equipo. Conserve los usuarios
y roles originales, evite duplicados al repetir, guarde las contraseñas fuera
de Git y explique cómo ejecutarlo y utilizar los datos en las capturas.
```

### DT-01: definir la sintaxis y los casos de aceptación

```text
Para <TAREA>, localice el analizador y los renderizadores de mensajes y las
vistas que los usan, compruebe cada referencia en la versión actual y
ejecute el analizador con ejemplos para ver el comportamiento de la base.
Proponga la sintaxis según <ISSUE> y ejemplos válidos, incompletos, no
admitidos y maliciosos, con el estado inicial y la variante `open`. Deje
como decisiones abiertas lo que corresponde a otras tareas y mantenga la
redacción simple, con el mismo formato de <DEFINICION_ANTERIOR>.
```

### DT-02: implementar la sección desplegable

```text
Para <TAREA>, implemente la sintaxis acordada en <DEFINICION> sin modificar
la dependencia del analizador: reconozca el bloque antes del formato, fuera
de los bloques de código, y deje como texto todo lo que no cumpla las
decisiones. Procese el resumen y el cuerpo con el mismo formato seguro que
el resto del mensaje y represente la sección con un componente accesible
por teclado. Escriba pruebas para cada ejemplo y caso de aceptación de la
definición y ejecute las pruebas existentes de Markdown y formato.
```

### DT-03: integrar los recorridos del mensaje

```text
Para <TAREA>, revise la sección desplegable de <TAREA_ANTERIOR> en la vista
previa, el mensaje publicado y la edición. Busque diferencias entre esas
vistas y casos en los que el mensaje cambie sin que la sección se actualice.
Corrija solo lo necesario y escriba pruebas de consistencia entre las tres
vistas y de regresión de los mensajes sin sección, comparando con la salida
anterior. Compruebe que cada prueba falla sin la corrección.
```

## Entrega final

### Claude · DT-04

Se usó como apoyo para preparar las pruebas de Playwright y organizar la evidencia. El responsable ejecutó las pruebas y documentó sus resultados. El revisor reprodujo la E2E y la regresión, y el validador comprobó el commit integrado. [PR #30](https://github.com/agvor/mattermost/pull/30) · [Validación en #17](https://github.com/agvor/mattermost/issues/17#issuecomment-7244387287).

> A partir de los criterios de DT-01, prepara una prueba E2E de la sección desplegable en Chromium. Cubre la vista previa, la publicación, la edición, el teclado y las entradas inválidas. Resume lo comprobado, el resultado de la regresión y las limitaciones a partir de los resultados ejecutados.
