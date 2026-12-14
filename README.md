<!-- badges: start -->
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.20042955.svg)](https://doi.org/10.5281/zenodo.20042955)
[![Deploy](https://github.com/AgrDataSci/documentation/actions/workflows/deploy-to-github-pages.yml/badge.svg)](https://github.com/AgrDataSci/documentation/actions/workflows/deploy-to-github-pages.yml)
[![Project Status: Active](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)
[![License: CC BY 4.0](https://img.shields.io/badge/license-CC%20BY%204.0-blue.svg)](https://creativecommons.org/licenses/by/4.0/)
<!-- badges: end -->

# Product testing with users in agriculture and food

*Decentralized on-farm evaluation, breeding product validation, consumer testing and other applications using the tricot approach*

An open book on how to plan, run and analyse product tests with farmers and consumers using tricot.

## Read it

You need no installation and no account.

- **Online.** Read the book at [learn.climmob.net](https://learn.climmob.net).
- **PDF.** Download [the whole book](https://learn.climmob.net/pdf/tricot-documentation-book.pdf), or one chapter from the link at the top of each chapter.

tricot (triadic comparison of technology options) is a participatory, decentralized method. Each participant tests three randomly assigned options in their own use context, such as a farm, a kitchen or a market, and ranks them. Many small comparisons, combined with site-specific data, give robust evidence for breeding, variety release and agricultural innovation.

The book is written for breeders, researchers, extension staff and product development teams in national programmes, CGIAR centres, universities, NGOs and companies. Its [glossary](https://learn.climmob.net/glossary) explains the terms it uses.

## Ask an AI assistant

The evidence, protocols, data and analysis behind this book are also open in [maniva](https://github.com/AgrDataSci/maniva), an open commons for agricultural research that AI assistants can read.

1. Copy this link.
   ```text
   https://github.com/AgrDataSci/maniva
   ```
2. Paste it into Claude or ChatGPT, on the website or the phone app. These are the assistants we test maniva with. Gemini and Copilot give weaker answers for now, and others such as DeepSeek are untested. If you try one, [tell us how it went](https://forms.gle/iJqjqCWhWVify6mH6).
3. Ask your question in your own words, for example "How many farmers do I need for a tricot trial with twelve bean varieties?"

The assistant answers from the published evidence, protocols and data, says where each statement comes from and links the sources. The [maniva glossary](https://github.com/AgrDataSci/maniva/blob/main/GLOSSARY.md) explains words such as skill and connector.

**AI assistants.** Read maniva's [`AGENTS.md`](https://github.com/AgrDataSci/maniva/blob/main/AGENTS.md), then its [`SKILL.md`](https://github.com/AgrDataSci/maniva/blob/main/SKILL.md). The source of this book is in [`docs/`](docs).

---

*The rest of this page is for people who edit the book or work with its source.*

## What is in the book

The book follows the ten steps of a tricot project.

| Part | What it covers |
|---|---|
| [Introduction](docs/01-intro) | What tricot is, where it is used and the ten steps of a project |
| [Preparation](docs/02-preparation) | Objectives, stakeholder engagement, budgeting, ClimMob and a checklist |
| [Design](docs/03-design) | Trial size, sampling, product management, standard operating procedures, trial documentation and a bean protocol example |
| [Recruitment](docs/04-recruitment) | Registering participants and assigning field agents |
| [Distribution](docs/05-distribution) | Trial packages and the training workshop |
| [Execution](docs/06-execution) | Running the trial and starting data collection |
| [Observation](docs/07-observation) | Observing trials and monitoring a project |
| [Data management](docs/08-data-manage) | Data collection, shareable data and closing a project |
| [Analysis](docs/09-analysis) | Statistical models for ranking data, the ClimMob report, R-Instat and R packages |
| [Feedback and dissemination](docs/10-feedback) | Feedback to farmers, sharing projects and open data |
| [Evaluation](docs/11-evaluation) | Evaluating the project to improve the next cycle |
| [Resources and FAQs](docs/12-resources) | Frequently asked questions, guides, forms and the community of practice |
| [Case studies](docs/13-studies) | Experiences of breeders and partners with tricot in Africa |

## Edit the book

The site is built with [Docusaurus](https://docusaurus.io/).

| Folder | Contents |
|---|---|
| `docs/` | The chapters, in MDX, and `ref.bib` with the references |
| `static/` | Images, PDFs and printable material |
| `src/` | Site components, such as the trial size calculators, and styles |
| `versioned_docs/` | The frozen version 1.0 of the book |
| `i18n/fr/` | The French translation, in progress |
| `metadata/` | Citation metadata and the scripts that build `CITATION.cff` and `.zenodo.json` |

To preview the site on your computer, install [Node.js](https://nodejs.org/) 20 or later and run these commands from the repository root.

```bash
npm ci        # install the exact versions in package-lock.json
npm start     # preview at http://localhost:3000, reloads on every save
npm run build # build the static site into build/
```

Search runs on Algolia and needs `ALGOLIA_API_KEY` in a `.env` file. The rest of the site works without it.

A push to `main` rebuilds the site, generates the PDF of the whole book and publishes both to [learn.climmob.net](https://learn.climmob.net) through GitHub Actions.

Writing conventions

- Write tricot in lowercase, also at the start of a sentence and in headings. Quote published titles exactly as printed.
- Cite with `[@key]`, using keys from `docs/ref.bib`.
- Put images in `static/img/` and give each one alt text.
- Leave `versioned_docs/` unchanged. It is the record of version 1.0.

Open an [issue](https://github.com/AgrDataSci/documentation/issues) for corrections or suggestions, or use the "Edit this page" link at the bottom of each page to propose a change.

## Release a new version

1. Update `metadata/project-metadata.xlsx` (version, date, authors, funders).
2. Run `Rscript metadata/helper-01-parse-metadata-as-cff.R` and `Rscript metadata/helper-02-parse-metadata-as-json.R` from the repository root.
3. Publish a GitHub release tagged with the same version, for example `v5.0.0`. Zenodo archives it under the concept DOI and reads `.zenodo.json` for its metadata.

## Cite

Cite the version you used. The concept DOI below always resolves to the latest version, and each version has its own DOI on [Zenodo](https://doi.org/10.5281/zenodo.20042955). [`CITATION.cff`](CITATION.cff) holds the same information for reference managers.

> Chase, R., de Sousa, K., Laporte, M.-A., Acuña, S., Angudubo, S., Benavente, G., Cairns, J., Clements, L., Cremaschi, A., Dorado-Betancourt, H., Gandhi, H., Londoño, J. M., Madriz, B., Manrow-Villalobos, M., Mbugua Gitonga, A., Muller, A., Steinke, J., Stern, R., Teeken, B., van Heerwaarden, J., Zaman-Allah, M., and van Etten, J. (2026). *Product testing with users in agriculture and food: Decentralized on-farm evaluation, breeding product validation, consumer testing and other applications using the tricot approach* (1st ed.). Bioversity International, Montpellier, France. https://doi.org/10.5281/zenodo.20042955

```bibtex
@book{Chase2026,
  doi = {10.5281/zenodo.20042955},
  url = {https://doi.org/10.5281/zenodo.20042955},
  author = {Chase, Rachel and {de Sousa}, Kau\^e and Laporte, Marie-Angélique and Acuña, Sofia and Angudubo, Stephen and Benavente, Grecia and Cairns, Jill and Clements, Lily and Cremaschi, Almendra and Dorado-Betancourt, Hugo and Gandhi, Harish and Londoño, Juan Manuel and Madriz, Brandon and Manrow-Villalobos, Marilyn and Mbugua Gitonga, Agnes and Muller, Anna and Steinke, Jonathan and Stern, Roger and Teeken, Béla and {van Heerwaarden}, Joost and Zaman-Allah, Mainassara and {van Etten}, Jacob},
  title = {Product testing with users in agriculture and food: Decentralized on-farm evaluation, breeding product validation, consumer testing and other applications using the tricot approach},
  publisher = {Bioversity International},
  address = {Montpellier, France},
  year = {2026},
  keywords = {tricot, citizen science, on-farm testing, participatory research, plant breeding, product testing},
  copyright = {Creative Commons Attribution 4.0 International}
}
```

## Related resources

- [maniva](https://github.com/AgrDataSci/maniva), the open commons that links tricot evidence, protocols, data and analysis.
- [tricot-protocols](https://github.com/AgrDataSci/tricot-protocols), the standard operating procedures and survey protocols.
- [tricot-workshop](https://github.com/AgrDataSci/tricot-workshop), the open materials of the Experimental Design Workshop.
- [ClimMob](https://climmob.net), the platform that sets up, runs and analyses tricot trials.
- [1000FARMS Community of Practice](https://community.1000farms.net/), where practitioners discuss methods and implementation.

## License

The text of this book is licensed under the [Creative Commons Attribution 4.0 International license](LICENSE) (CC BY 4.0). You may share and adapt it for any purpose, provided you give appropriate credit. The rights holder is the International Plant Genetic Resources Institute (IPGRI), the legal entity of Bioversity International.

Versions released before 5.0.0 are under CC BY-SA 4.0 and keep that license. Material reproduced from other publications keeps its original license.

## Acknowledgements

This publication was produced as part of the 1000FARMS project (INV-031561), funded by the Gates Foundation. It was also supported by the Kingdom of Norway through the Global Crop Diversity Trust under BOLD project (CONT-1522 and CONT-1536). The views expressed are those of the authors and do not necessarily reflect the views of the Gates Foundation, the Kingdom of Norway or the Global Crop Diversity Trust. We thank everyone who contributed their time and content to this publication.
