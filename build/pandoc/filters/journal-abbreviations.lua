-- journal-abbreviations.lua: give each cited journal its NLM abbreviation
-- (MedlineTA) as the CSL container-title-short, which the AMA style prints.
-- Crossref, the source of Manubot's reference metadata, has no short title
-- for some journals and an incorrect one for others. The abbreviations were
-- looked up in the NLM Catalog on 2026-12-04 (by title, or by the ISSN that
-- Crossref gives for the cited DOI). Styles that print the full journal title,
-- such as build/assets/style.csl, are unaffected.
-- Runs after pandoc-manubot-cite has put the references in the metadata and
-- before citeproc formats them.

local NLM = {
  ["Biochemical and Biophysical Research Communications"] = "Biochem Biophys Res Commun",
  ["Cell Reports"] = "Cell Rep",
  ["European Journal of Neuroscience"] = "Eur J Neurosci",
  ["Genetic Epidemiology"] = "Genet Epidemiol",
  ["Genome Research"] = "Genome Res",
  ["Genomics, Proteomics & Bioinformatics"] = "Genomics Proteomics Bioinformatics",
  ["GigaScience"] = "Gigascience",
  ["Human Molecular Genetics"] = "Hum Mol Genet",
  ["International Journal of Molecular Sciences"] = "Int J Mol Sci",
  ["Journal of the Royal Statistical Society Series B: Statistical Methodology"] = "J R Stat Soc Series B Stat Methodol",
  ["Nucleic Acids Research"] = "Nucleic Acids Res",
  ["Nutrition, Metabolism and Cardiovascular Diseases"] = "Nutr Metab Cardiovasc Dis",
  ["Prenatal Diagnosis"] = "Prenat Diagn",
  ["The American Journal of Human Genetics"] = "Am J Hum Genet",
  ["Trends in Genetics"] = "Trends Genet",
}

function Meta(meta)
  if not meta.references then
    return nil
  end
  for _, ref in ipairs(meta.references) do
    if ref["container-title"] then
      local title = pandoc.utils.stringify(ref["container-title"]):gsub("&amp;", "&")
      if NLM[title] then
        ref["container-title-short"] = pandoc.MetaString(NLM[title])
      end
    end
  end
  return meta
end
