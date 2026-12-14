# Build CITATION.cff from metadata/project-metadata.xlsx
# Run from the repository root with Rscript metadata/helper-01-parse-metadata-as-cff.R
library("readxl")

file = "metadata/project-metadata.xlsx"
metadata = read_excel(file, sheet = "metadata")
authors = read_excel(file, sheet = "authors")
authors = authors[!is.na(authors$family_name), ]

meta = setNames(as.list(metadata$value), metadata$key)

# quote a value for YAML
q = function(x) paste0("\"", gsub("\"", "\\\\\"", x), "\"")

# wrap long text into an indented folded block
fold = function(x, indent = "  ") {
  x = gsub(" ", " ", x)
  paste0(indent, strwrap(x, width = 76))
}

author_lines = function(indent = "  ") {
  out = character()
  for (i in seq_len(nrow(authors))) {
    row = authors[i, ]
    affil = unname(na.omit(unlist(row[, grepl("^affiliation_", names(row))])))
    out = c(out,
            paste0(indent, "- family-names: ", q(row$family_name)),
            paste0(indent, "  given-names: ", q(row$given_name)))
    if (!is.na(row$orcid)) {
      out = c(out, paste0(indent, "  orcid: https://orcid.org/", row$orcid))
    }
    if (length(affil) > 0) {
      out = c(out, paste0(indent, "  affiliation: ", q(paste(affil, collapse = "; "))))
    }
  }
  out
}

version = sub("^v", "", meta$version)
year = substr(meta$publication_date, 1, 4)
keywords = strsplit(meta$subjects, ";\\s*")[[1]]
place = strsplit(meta$publication_place, ",\\s*")[[1]]

cff = c(
  "cff-version: 1.2.0",
  paste0("message: ", q("If you use this book, please cite it as below. The DOI always resolves to the latest version. To cite one version exactly, use its own DOI on Zenodo.")),
  paste0("title: ", q(meta$title)),
  "abstract: >-",
  fold(meta$description),
  "authors:",
  author_lines(),
  paste0("version: ", q(version)),
  paste0("doi: ", meta$concept_doi),
  paste0("date-released: ", meta$publication_date),
  paste0("url: ", q(meta$url)),
  paste0("repository-code: ", q(meta$github_repo)),
  paste0("license: ", toupper(meta$license)),
  "keywords:",
  paste0("  - ", q(keywords)),
  "preferred-citation:",
  "  type: book",
  paste0("  title: ", q(meta$title)),
  "  authors:",
  author_lines(indent = "    "),
  paste0("  doi: ", meta$concept_doi),
  paste0("  url: ", q(meta$url)),
  paste0("  year: ", year),
  "  publisher:",
  paste0("    name: ", q(meta$publisher)),
  paste0("    city: ", q(place[1])),
  paste0("  license: ", toupper(meta$license))
)

writeLines(cff, "CITATION.cff", useBytes = TRUE)
