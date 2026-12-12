-- Enlaza cada página con su versión en el otro idioma (para Google).
-- Cada página declara arriba:  url-es: /pagina.html   y   url-en: /en/page.html
local base = "https://agonzalezheras.github.io"

function Meta(m)
  if not (m["url-es"] and m["url-en"]) then return m end
  local es = base .. pandoc.utils.stringify(m["url-es"])
  local en = base .. pandoc.utils.stringify(m["url-en"])
  local html = '<link rel="alternate" hreflang="es" href="' .. es .. '">\n' ..
               '<link rel="alternate" hreflang="en" href="' .. en .. '">\n' ..
               '<link rel="alternate" hreflang="x-default" href="' .. es .. '">'
  local bloque = pandoc.MetaBlocks({ pandoc.RawBlock("html", html) })
  local previo = m["header-includes"]
  if previo == nil then
    m["header-includes"] = pandoc.MetaList({ bloque })
  elseif previo.t == "MetaList" then
    previo[#previo + 1] = bloque
    m["header-includes"] = previo
  else
    m["header-includes"] = pandoc.MetaList({ previo, bloque })
  end
  return m
end
