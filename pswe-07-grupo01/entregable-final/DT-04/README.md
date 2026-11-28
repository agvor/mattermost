# DT-04: Validación del incremento y prueba E2E

Incremento validado: secciones colapsables `<details>`/`<summary>` en mensajes (DT-01 a DT-03).
Línea base (antes): [`evidencia-base/issue-38480`](../../evidencia-base/issue-38480/README.md).

DT-04 se entregó el 28 de noviembre de 2026 sobre `master`, en el commit `57e05f427ea81eecea83093b3dbcd8e4e85d0c6c`. La validación de la versión integrada reprodujo la vista previa, la publicación y la edición, el clic y el teclado, el foco visible y los estados en el árbol de accesibilidad de Chromium. Una segunda cuenta vio la sección cerrada aunque el autor la había abierto. [Aprobación técnica](https://github.com/agvor/mattermost/issues/17#issuecomment-7244387287).

![Vista del lector con una sección cerrada y otra abierta](validacion-integrada.png)

## 1. Prueba E2E automatizada

Archivo: [`collapsible_sections.spec.ts`](../../../e2e-tests/playwright/specs/functional/channels/messaging/collapsible_sections.spec.ts)
(Playwright, Chromium, servidor local de desarrollo).

Ejecución:

```bash
cd e2e-tests/playwright
export PW_BASE_URL=http://localhost:8065 PW_ADMIN_USERNAME=sysadmin
read -rsp 'Contraseña del administrador local: ' PW_ADMIN_PASSWORD
printf '\n'
export PW_ADMIN_PASSWORD
npm run test -- collapsible_sections --project=chrome
unset PW_ADMIN_PASSWORD
```

Resultado: 10 pruebas pasaron, 0 fallaron (3 de preparación del servidor y 7 de secciones colapsables).
Evidencia de dos ejecuciones: [`resultado_e2e.txt`](resultado_e2e.txt) e [`informe_e2e.png`](informe_e2e.png). José reprodujo la prueba y la regresión sobre `3596d57a` antes de la integración. [Revisión de DT-04](https://github.com/agvor/mattermost/pull/30#pullrequestreview-6098589912) · [CI del SHA integrado](https://github.com/agvor/mattermost/actions/runs/46177583764).

| Prueba | Casos cubiertos |
|---|---|
| Se publica cerrada y se abre/cierra con clic | CA-DT-01, CA-DT-02 (V1) |
| `open` inicia abierta; Enter y Espacio alternan sin enviar | CA-DT-08, CA-DT-09 (V2) |
| Sin cierre, `ontoggle` y HTML en el resumen no ejecutan código | CA-DT-12 (I1), CA-DT-14 (M1, M2) |
| Editar a `<details open>` cambia el estado inicial | CA-DT-06 |
| Vista previa del editor alterna con clic y conserva el borrador | CA-DT-05 (vista previa) |
| I2 a I4 y N2 a N5 se muestran como texto | CA-DT-12, CA-DT-13 |
| `<script>`, `<iframe>` y enlaces `javascript:` quedan neutralizados | CA-DT-14 (M3, M4) |

## 2. Validación manual

Realizada en el servidor local con los usuarios `member1` y `member2`.

| Verificación | Resultado |
|---|---|
| Mensaje V1 sale contraído y se abre con clic | Sí |
| `<details open>` sale abierto | Sí |
| Teclado: Tab llega al resumen, foco visible, Enter y Espacio alternan | Sí |
| M1 (`ontoggle`) se muestra como texto y no ejecuta nada | Sí |
| Otro usuario (`member2`) ve la sección contraída aunque quien publica la abrió (CA-DT-03) | Sí |

Captura: [`validacion_manual.png`](validacion_manual.png)

## 3. Pruebas complementarias y de regresión

Pruebas unitarias existentes de Markdown, componente de sección, utilidades y `show_more`:

```bash
cd webapp/channels
npx jest src/utils/markdown src/components/details_section src/utils/utils.test.tsx src/components/post_view/show_more
```

Resultado: 12 suites y 384 tests pasaron, 0 fallaron (8 snapshots).

- `details_section_views.test.tsx` comprueba el formato del resumen y el cuerpo, la edición y el uso de Enter y Espacio en vista previa (CA-DT-04, 06, 07 y 11). El revisor también comprobó CA-DT-11 en Chromium con una prueba local adicional.
- `utils/markdown/details_section.test.ts` cubre N1 y N6 en las pruebas unitarias, además de la regresión de mensajes ordinarios, del texto para notificaciones, búsqueda y resúmenes de hilos, y de bloques de código y LaTeX (CA-DT-15 a 17).

## 4. Alcance y límites

- La E2E corre solo en Chromium y contra un servidor local de desarrollo; no se probó en Firefox ni Safari.
- La comprobación de accesibilidad incluyó teclado, foco y el árbol de Chromium. Quedó pendiente comprobar el anuncio con un lector de pantalla (CA-DT-10). El resaltado de código y el formato de menciones, emojis y enlaces se revisaron fuera de la E2E.
- La prueba se escribió con apoyo de IA (Claude) y la revisó el equipo.
