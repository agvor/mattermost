# Generar el PDF de la entrega final

Desde esta carpeta, ejecute:

```bash
bash generar-pdf.sh
```

El script genera `Entregable_Final_Mattermost.pdf` a partir del Markdown y las imágenes versionadas. Requiere Pandoc 3, XeLaTeX, el paquete LaTeX `needspace` y las fuentes Latin Modern Roman y Latin Modern Mono. Se comprobó con Pandoc 3.1.3 y TeX Live 2023.

Para actualizar los C4 después de modificar sus fuentes, use Mermaid CLI 12.0.0 con Chromium:

```bash
mmdc --size 1000 --scale 2 -i arquitectura-c4-contenedores.mmd -o diagramas/arquitectura-c4-contenedores.png
mmdc --size 1000 --scale 2 -i arquitectura-c4-componentes.mmd -o diagramas/arquitectura-c4-componentes.png
```

Los recortes del PDF se ajustan en `pdf-layout.lua`. Revise el encuadre si cambia la distribución de los diagramas.
