-- Ajustes de las tablas y figuras para la exportación a PDF.
local table_widths = {
  ['Tarea'] = {0.11, 0.14, 0.10, 0.10, 0.55},
  ['Métrica'] = {0.36, 0.19, 0.225, 0.225},
  ['Riesgo'] = {0.27, 0.16, 0.43, 0.14},
  ['Grupo'] = {0.30, 0.26, 0.44},
  ['Integrante'] = {0.24, 0.16, 0.60}
}

function Table(tbl)
  local first = pandoc.utils.stringify(tbl.head.rows[1].cells[1].contents)
  local widths = table_widths[first]
  for i, col in ipairs(tbl.colspecs) do
    col[2] = widths and #widths == #tbl.colspecs and widths[i] or (1 / #tbl.colspecs)
  end
  return {
    pandoc.RawBlock('latex', '\\begingroup\\small\\setlength{\\tabcolsep}{4pt}\\raggedright'),
    tbl,
    pandoc.RawBlock('latex', '\\endgroup')
  }
end

function Para(paragraph)
  if pandoc.utils.stringify(paragraph):match('^Tabla %d+%.') then
    return {
      pandoc.RawBlock('latex', '\\Needspace{7\\baselineskip}'),
      paragraph,
      pandoc.RawBlock('latex', '\\nopagebreak[4]')
    }
  end
end

function Header(header)
  if pandoc.utils.stringify(header):match('^2%.2%.') then
    return {pandoc.RawBlock('latex', '\\Needspace{13\\baselineskip}'), header}
  end
end

-- Los recortes C4 eliminan el margen de los PNG exportados por Mermaid.
local image_options = {
  ['02-miembro-filtro-admins.png'] = 'height=0.24\\textheight',
  ['02-preview-details.png'] = 'width=0.84\\linewidth',
  ['validacion-integrada.png'] = 'width=0.84\\linewidth',
  ['arquitectura-c4-contenedores.png'] = 'height=0.34\\textheight,trim=45bp 190bp 218bp 375bp,clip',
  ['arquitectura-c4-componentes.png'] = 'height=0.34\\textheight,trim=65bp 215bp 244bp 430bp,clip'
}

function Blocks(blocks)
  local result = pandoc.List()
  local i = 1
  while i <= #blocks do
    local current, following = blocks[i], blocks[i + 1]
    if current.t == 'Para' and #current.content == 1 and current.content[1].t == 'Image'
        and following and following.t == 'Para'
        and pandoc.utils.stringify(following):match('^Figura %d+%.') then
      local source = current.content[1].src
      local size = image_options[pandoc.path.filename(source)] or 'width=\\linewidth'
      local latex_image = '\\includegraphics[' .. size .. ',keepaspectratio]{\\detokenize{' .. source .. '}}\\par'
      result:insert(pandoc.RawBlock('latex', '\\par\\addvspace{0.5\\baselineskip}\\noindent\\begin{minipage}{\\linewidth}\\centering'))
      result:insert(pandoc.RawBlock('latex', latex_image))
      result:insert(following)
      result:insert(pandoc.RawBlock('latex', '\\end{minipage}\\par\\addvspace{0.5\\baselineskip}'))
      i = i + 2
    else
      result:insert(current)
      i = i + 1
    end
  end
  return result
end

function Meta(meta)
  meta['header-includes'] = pandoc.MetaBlocks({
    pandoc.RawBlock('latex', '\\usepackage{needspace}\n\\usepackage{graphicx}\n\\setlength{\\parskip}{4pt plus 1pt minus 1pt}')
  })
  return meta
end
