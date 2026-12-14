# Build .zenodo.json from metadata/project-metadata.xlsx
# Zenodo's GitHub integration reads this file when a GitHub release is published.
# It uses the Zenodo deposit format (upload_type, creators, license), not DataCite.
# Run from the repository root with Rscript metadata/helper-02-parse-metadata-as-json.R
library("readxl")
library("jsonlite")

file = "metadata/project-metadata.xlsx"
metadata = read_excel(file, sheet = "metadata")
authors = read_excel(file, sheet = "authors")
authors = authors[!is.na(authors$family_name), ]
funders = read_excel(file, sheet = "funders")
communities = read_excel(file, sheet = "communities")
funders = funders[!is.na(funders$funder_name), ]
communities = communities[!is.na(communities$community_id), ]

meta = setNames(as.list(metadata$value), metadata$key)

# --- 1. Checks
required = c("title", "version", "publisher", "description", "language",
             "resource_type", "license", "concept_doi", "url", "github_repo")
missing = setdiff(required, metadata$key)
if (length(missing) > 0) {
  stop("Missing metadata fields: ", paste(missing, collapse = ", "))
}

bad_orcid = !is.na(authors$orcid) & !grepl("^\\d{4}-\\d{4}-\\d{4}-\\d{3}[0-9X]$", authors$orcid)
if (any(bad_orcid)) {
  warning("Invalid ORCIDs left out: ", paste(authors$family_name[bad_orcid], collapse = ", "))
}

# --- 2. Creators
creators = lapply(seq_len(nrow(authors)), function(i) {
  row = authors[i, ]
  affil = unname(na.omit(unlist(row[, grepl("^affiliation_", names(row))])))
  creator = list(name = paste(row$family_name, row$given_name, sep = ", "))
  if (length(affil) > 0) creator$affiliation = paste(affil, collapse = "; ")
  if (!is.na(row$orcid) && !bad_orcid[i]) creator$orcid = row$orcid
  creator
})

# --- 3. Funding note (the acknowledgements text wins when the sheet has it)
funding = paste0(funders$funder_name, " (", funders$grant_title, ", ", funders$grant_number, ")")
notes = paste0("Funded by ", paste(funding, collapse = "; "), ".")
if (!is.null(meta$acknowledgements) && !is.na(meta$acknowledgements)) {
  notes = meta$acknowledgements
}

# --- 4. Assemble
description = gsub(" ", " ", meta$description)

zenodo = list(
  title = meta$title,
  upload_type = "publication",
  publication_type = meta$resource_type,
  version = meta$version,
  description = paste0("<p>", description, "</p>"),
  creators = creators,
  license = meta$license,
  access_right = "open",
  language = meta$language,
  keywords = strsplit(meta$subjects, ";\\s*")[[1]],
  imprint_publisher = meta$publisher,
  imprint_place = meta$publication_place,
  notes = notes,
  communities = lapply(communities$community_id, function(x) list(identifier = x)),
  related_identifiers = list(
    list(identifier = meta$url,
         relation = "isIdenticalTo",
         scheme = "url",
         resource_type = "publication-book"),
    list(identifier = meta$github_repo,
         relation = "isSupplementedBy",
         scheme = "url",
         resource_type = "software")
  )
)

# write as UTF-8 bytes, so accented names survive whatever the system locale
json = enc2utf8(as.character(toJSON(zenodo, pretty = TRUE, auto_unbox = TRUE)))
writeLines(json, ".zenodo.json", useBytes = TRUE)
