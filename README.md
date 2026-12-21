# sgb-figures

This repository contains code and data for creating plots used in the [Stadt.Geschichte.Basel](https://stadtgeschichtebasel.ch) research project. The data in this repository is openly available to everyone and is intended to support reproducible research.

[![GitHub issues](https://img.shields.io/github/issues/Stadt-Geschichte-Basel/sgb-figures.svg)](https://github.com/Stadt-Geschichte-Basel/sgb-figures/issues)
[![GitHub forks](https://img.shields.io/github/forks/Stadt-Geschichte-Basel/sgb-figures.svg)](https://github.com/Stadt-Geschichte-Basel/sgb-figures/network)
[![GitHub stars](https://img.shields.io/github/stars/Stadt-Geschichte-Basel/sgb-figures.svg)](https://github.com/Stadt-Geschichte-Basel/sgb-figures/stargazers)
[![Code license](https://img.shields.io/badge/Code-AGPL--3.0-orange)](LICENSE-AGPL.md)
[![DOI](https://zenodo.org/badge/949870855.svg)](https://doi.org/10.5281/zenodo.24754082)
[![SWH](https://archive.softwareheritage.org/badge/origin/https://github.com/Stadt-Geschichte-Basel/sgb-figures/)](https://archive.softwareheritage.org/browse/origin/?origin_url=https://github.com/Stadt-Geschichte-Basel/sgb-figures)
[![Latest release](https://img.shields.io/github/v/release/Stadt-Geschichte-Basel/sgb-figures?include_prereleases)](https://github.com/Stadt-Geschichte-Basel/sgb-figures/releases)

## Repository Structure

The structure of this repository is based on our [Open Research Data Template](https://maehr.github.io/open-research-data-template/), follows the Advanced Structure for Data Analysis from [_The Turing Way_](https://book.the-turing-way.org/) and is organized as follows:

- `build/`: scripts and notebooks used to build the data
- `data/`: data files
- `docs/`: documentation for the data and the repository
- `output/`: generated PDF files
- `src/`: source code for the data (e.g., scripts used to collect or process the data)

## Data Description

This repository stores data and R code used by the [Team for Research Data Management and Public History](https://dokumentation.stadtgeschichtebasel.ch/team.html) of the Stadt.Geschichte.Basel research project to create figures published in the [nine-volume book series](https://stadtgeschichtebasel.ch/baende).

One task of the Stadt.Geschichte.Basel RDM team is to provide visualisations for data used by the individual authors to support their arguments. Using raw data provided by the researchers, the RDM team created maps, diagrams, and other types of visualisations for publication in the [print](https://www.merianverlag.ch/buecher/stadt.geschichte.basel.html) and [online (OA)](https://emono.unibas.ch/stadtgeschichtebasel) versions of Stadt.Geschichte.Basel.

In support of open research with FAIR data, the RDM team developed a [research data platform](https://forschung.stadtgeschichtebasel.ch) to ensure open, long-term access to sources and research data regarding the history of Basel. The platform facilitates access to the data behind the publication, with metadata annotation following the [Manual for Creating Non-Discriminatory Metadata for Historical Sources and Research Data](https://maehr.github.io/diskriminierungsfreie-metadaten/) developed by Stadt.Geschichte.Basel. Long-term preservation is realised in cooperation with [DaSCH](https://ark.dasch.swiss/ark:/72163/1/0856/).

### Plots

This GitHub repository provides the source code used to create [all plots](/docs/plots.qmd) used in the project. In addition to the data already made available on the research data platform and via DaSCH, the source code published here makes the figures even more customisable.

Following the steps below, users can build plots from the book series by themselves. The [workflow](/docs/workflow/index.qmd) produces the plots, as published, as `pdf` files in `CMYK` colour mode using the dimensions from the printed volumes. For technical reasons, plots and legends are written to separate PDF files. The plots are not shipped with the project's signature font family, but are generated with a generic system font. Users can easily customize the plots' dimensions, colours, labels, etc. by changing the parameters in the corresponding source code.

The (mostly numerical) data behind the plots, available in interactive tables on the research data platform, is additionally stored in this repository in `csv` format. An integral part of the visualization workflow, a `json` file is generated for each plot, using the Stadt.Geschichte.Basel data model to provide metadata according to the [W3C standard for tabular data and metadata on the web](https://w3c.github.io/csvw/syntax/).

## Installation

Install Node.js, Quarto and R. The workflow has been tested with Node.js 24.15.0, Quarto 1.8.25, and R 4.4.3. Run the following commands in the root directory of the repository to set up dependencies:

```bash
npm install
```

Set up the R environment using `renv`:

```bash
npm run setup
```

## Build

Print a list of all plots that can be built from this repository:

```bash
npm run list
```

Build an individual plot as PDF — saving the plot to `output/`, the annotated data to `data/clean/`, and a summary Quarto file to `docs/plots/` — by running the following command:

```bash
npm run plot
```

Specify the ID of the plot when prompted, e.g.:

```bash
Bitte ID des Plots eingeben (z.B. 39017 für abb39017): 39017
```

You can also specify the plot directly:

```bash
npm run plot 39017
```

Build all plots from a specific volume, e.g., volume 7:

```bash
npm run vol 7
```

Build all plots that are available in this repository:

```bash
npm run all
```

Format all R scripts using `styler` and `lintr`:

```bash
npm run format:r
```

Format all other files using `prettier`:

```bash
npm run format
```

## Usage

These data are openly available to everyone and can be used for any research or educational purpose. If you want to work with the generated plots and data in your own research but do not have to adapt the codebase of this repository, we recommend using the [production-ready data archived at DaSCH](https://ark.dasch.swiss/ark:/72163/1/0856) including full metadata directly. If you use the code and data stored in this repository in your research, please cite as specified in [CITATION.cff](CITATION.cff). The following citation formats are also available through _Zenodo:_

```bash
# BibTeX
curl -LH "Accept: application/x-bibtex" https://doi.org/10.5281/zenodo.24754082

# CSL JSON
curl -LH "Accept: application/vnd.citationstyles.csl+json" https://doi.org/10.5281/zenodo.24754082

# DataCite XML
curl -LH "Accept: application/vnd.datacite.datacite+xml" https://doi.org/10.5281/zenodo.24754082
```

Zenodo provides an [API (REST & OAI-PMH)](https://developers.zenodo.org/) to access the data. For example, the following command will return the metadata for the most recent version of the data

```bash
curl -iL https://zenodo.org/api/records/24754082
```

## Support

This project is maintained by [@Stadt-Geschichte-Basel](https://github.com/stadt-geschichte-basel). The project ended on 31 December 2026. The repository receives no further support or updates after that date. Refer to [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md).

| Type                                  | Platforms                                                                               |
| ------------------------------------- | --------------------------------------------------------------------------------------- |
| 🚨 **Bug Reports**                    | [GitHub Issue Tracker](https://github.com/stadt-geschichte-basel/sgb-figures/issues)    |
| 📊 **Report bad data**                | [GitHub Issue Tracker](https://github.com/stadt-geschichte-basel/sgb-figures/issues)    |
| 📚 **Docs Issue**                     | [GitHub Issue Tracker](https://github.com/stadt-geschichte-basel/sgb-figures/issues)    |
| 🎁 **Feature Requests**               | [GitHub Issue Tracker](https://github.com/stadt-geschichte-basel/sgb-figures/issues)    |
| 🛡 **Report a security vulnerability** | See [SECURITY.md](SECURITY.md)                                                          |
| 💬 **General Questions**              | [GitHub Discussions](https://github.com/stadt-geschichte-basel/sgb-figures/discussions) |

## Roadmap

No changes are planned. The project ended on 31 December 2026.

## Contributing

The project ended on 31 December 2026. The repository receives no further support or updates after that date. Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## Versioning

We use [SemVer](http://semver.org/) for versioning. The available versions are listed in the [tags on this repository](https://github.com/stadt-geschichte-basel/sgb-figures/tags).

## Authors and Acknowledgments

- **Moritz Twente** – _Initial work_ – [mtwente](https://github.com/mtwente) – [ORCID](https://orcid.org/0009-0005-7187-9774)

See also the list of [contributors](https://github.com/stadt-geschichte-basel/sgb-figures/graphs/contributors) who contributed to this project.

## License

This codebase is released under the GNU Affero General Public License v3.0. See the [LICENSE-AGPL](LICENSE-AGPL.md) file for details. By using this code, you agree to make any modifications available under the same license.

The tabular data in this repository, specifically in `data/`, is released according to the individual licensing as stated in the respective metadata files.

Note: These licenses do not include the generated plot files that are the output of the code in this repository. Refer to the metadata available on [forschung.stadtgeschichtebasel.ch](https://forschung.stadtgeschichtebasel.ch) and/or at [DaSCH](https://ark.dasch.swiss/ark:/72163/1/0856) for individual licensing information. If you want to work with the generated plots and data in your own research but do not have to adapt the codebase of this repository, we recommend using the [production-ready data archived at DaSCH](https://ark.dasch.swiss/ark:/72163/1/0856) including full metadata directly.
