-- hgg-latex.lua: adapt the Manubot front matter to LaTeX output for the HGG
-- Advances submission PDFs (build/build_hgg.sh).
--   * Drops the inline SVG icons (ORCID, GitHub, ...) that LaTeX cannot embed;
--     the ORCID identifiers themselves stay as text.
--   * Limits each figure to half the text height as well as its set width, so
--     that a figure and its caption fit on one page (keepaspectratio applies
--     both limits).
--   * Puts tables of eight or more columns on a landscape page, where their
--     columns are wide enough for their longest words.
--   * Replaces the envelope that marks corresponding authors with an asterisk,
--     and the Unicode hyphens (U+2010, U+2011) that some reference titles
--     carry with ASCII hyphens, since the text font lacks those glyphs.

function Image(el)
  if el.classes:includes("inline_icon") then
    return {}
  end
  if not el.attributes.height then
    el.attributes.height = "50%"
    return el
  end
end

local swaps = {["✉"] = "*", ["\u{2010}"] = "-", ["\u{2011}"] = "-"}

function Str(el)
  local text = el.text
  for from, to in pairs(swaps) do
    text = text:gsub(from, to)
  end
  if text ~= el.text then
    return pandoc.Str(text)
  end
end

function Table(tbl)
  if #tbl.colspecs >= 8 then
    return {
      pandoc.RawBlock("latex", "\\begin{landscape}"),
      tbl,
      pandoc.RawBlock("latex", "\\end{landscape}"),
    }
  end
end
