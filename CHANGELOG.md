# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-21

### Bug Fixes

- Improve source metadata for 77089
- Fix 77089 source value
- Use margin() function explicitly
- Use annotation function instead of fake point layer
- Fix DaSCH project ARK

### Documentation

- Add concept DOI to CITATION.cff
- Add Zenodo badge with concept DOI to Readme
- Add Zenodo record ID to metadata URLs
- Fix broken link
- Add version number v1.0.0
- Add software heritage badge to Readme
- Update links to Zenodo metadata exports
- Fix license badge
- Implement review feedback
- Remove email addresses
- Describe archival state
- Update README (DaSCH content and archival notes)
- Add ark and iiif to mermaid data model documentation
- Clarify license usage
- Update data model to reflect recent changes
- Update licensing information
- Use ARK to refer to DaSCH project
- Update Readme
- Rephrase DaSCH reference wording

### Features

- Add external repository links to overview page and templates
- Add DaSCH ark parent items to metadata generation process
- Add media items DaSCH ark to metadata generation process
- Regenerate plot 11589 with new DaSCH metadata setup
- Regenerate a few plots with ark references
- Add ark references to 77089
- Switching more plots to ark identifiers
- Update all remaining plots to point to DaSCH resources
- Add ARK ID separately to metadata json
- Rebuild all plot documentation with ARK info

### Miscellaneous Tasks

- Remove unused static files
- Update dependencies

### Styling

- Formatting
- Run R linter

## [1.0.0-rc.1] - 2026-11-30

### Bug Fixes

- Add fallback to npm script
- Fix npm setup script
- Fix metadata fields
- Fix plot 18046 legend
- Fix license badges and text
- Adjust plot dimensions
- Right-justify y-axis labels across plots
- Right-justify y-axis labels across plots
- Fix typo
- Update license URLs
- Update licensing URL across plots
- Fix 17308 legend arrangement
- Fix 90886 author metadata
- Fix typo
- Add missing package call
- Fix legend orientation
- Fix axis label justification
- Fix typo
- Fix small formatting issues in metadata values
- Add missing title
- Fix source
- Replace superseded coord_flip()
- Update rights statement
- Use dc:coverage
- Clarify license wording
- Add missing license URL
- Reorder if-clauses for better string matching
- Use correct "CC BY" url
- Update coverage values to reflect Omeka data model
- Improve source field values
- Fix suffix for subplots
- Fix suffix for plot filenames
- Fix source values
- Fix suffix for 39492
- Fix data sources
- Fix typo in description
- Replace deprecated ggplot functions
- Update build scripts to handle new plot names
- Fix duplicated coverage values
- Fix typos in metadata
- Remove csv_suffix vectors
- Add source()
- Fix 39050_1 and 39050_4 plot objects and metadata
- Fix typos in description fields
- Fix 41404 plot ID
- Add R and renv to workflow
- Remove excess lines from code
- Fix 39050 stacking order
- Fix 39050 suffix order
- Fix 39050 coverage
- Fix typo in metadata for 17308 and 20418
- Do not escape characters in metadata table
- Move installation of system dependencies for R packages to an earlier step
- Fix typo in 80380 metadata
- Remove non-functional arguments
- Fix source for 41183
- Manipulate data with case_when instead of hardcoded changes
- Move expression back into glue() again
- Update variable name after linting
- Remove comment that was rendered by quarto
- Remove explicit returns
- Manipulate data with case_when instead of hardcoded changes
- Fix typo in 80238 metadata
- Fix typo in 77089 metadata
- Move geom_blank to y=1 because of log scale
- Load ggpubr explicitly to 39492
- Remove trailing comma
- Remove unused guides() settings
- Fix 77089 plot title
- Fix ISO 8601 notation for date_modified
- Fix css for colour of selected text
- Remove trailing commas
- Update metadata field name
- Use vector instead of list for relation
- Remove trailing commas
- Fix dataset id in mermaid chart
- Rename abb92792 to abb76999
- Use project-relative file paths
- Explicitly load package
- Fix 77089 column description
- Fix metadata copy-paste artefact
- Replace superseded number_format with label_number
- Fix workflow to use git-cliff v4
- Fix site-url
- Update write_info_page (wip)
- Fix dc:modified value
- Fix metadata structure in preview generator
- Fix field values and variable names
- Add datatypes manually in function call
- Fix datatype description
- Fix typo in 39050
- Fix 41404 coverage (#14)
- Fix 24528 coverage (#14)
- Add legend justification to affected plots #4
- Add legend justification to plot 26375 #4
- Use tidy functions for abb17308 data processing #14
- Use margin() instead of unit() in basic theming
- Increase buffer in patchwork plots
- Fix 22331 units in column description #14
- Increase 22331 legend width
- Use updated metadata json structure to extract plot titles
- Remove duplicate css rule
- Fix 22331 metadata (100'000 -> 1000)
- Fix 76999 creator metadata
- Fix typo
- Change identifier from 41404 to 42596
- Change identifier from 21892 to 77023

### Documentation

- Remove unused files
- Reformat README
- Add alt-texts to roadmap
- Update README to enhance data model description and improve clarity
- Add R linting to Readme
- Add workflow and data model descriptions
- Expand workflow description
- Add minor language tweaks
- Add more proper package references
- Update CFF file
- Remove file path from .bib file
- Update file path
- Update data model mermaid #19
- Add ORCID
- Update patchworked plots metadata
- Reformat README
- Remove subject field from data model
- Prepare roadmap for archiving

### Features

- Add R scripts
- Add sample data
- Re-initialise renv
- Add abb34278
- Add abb39492
- Init
- Update page structure
- Update gitignore configuration
- Add plot 18046
- Add 18046 data csv
- Add vol4 plots
- Add plot 41404
- Add plot 41183
- Update metadata with author ORCID
- Add plot 39543
- Add plot 77089
- Add npm list script
- Add SGB styling
- Update page title
- Change icon to sgb logo
- Update page structure
- Add plot 77733
- Add plot 39050abcd
- Add vol8 plots
- Add plots for 80238
- Add plot 81757
- Add plot 82338
- Add plot 84380
- Add plot 85061
- Add plot 86088
- Add plot 88415
- Add plot 88300
- Add plot 88454
- Add plot 92792
- Enhance metadata description of plot 77089
- Update metadata for plot 34278
- Choose license URL based on value of metadata$rights
- Add plot 90340
- Add plot 90383
- Add plot 90886
- Add plot 90894
- Add plot 90940
- Add plot 91203
- Add npm script to build all plots
- Add plot 91310
- Add plot 92209
- Add plot 91407
- Add plot 92237
- Add plot 92492
- Add plot 11589
- Add plot 15429
- Add plot 26896
- Add plot 21433
- Add plot 21535
- Add plot 21892
- Add plot 21912
- Add plot 22331
- Add plot 22355
- Add plot 26060
- Add plot 26375
- Improve npm script for listing plots
- Add InC to annotation function
- Update rights statements
- Update rights statement
- Add npm script to build specific volumes
- Add csv_suffix to annotation function
- Add manual suffix to annotations
- Improve bibliographic reference
- Update mediaID suffix
- Include mediaID suffix in PDF export function
- Export plot and legend with mediaID suffix
- Improve functions for subplot ID handling
- Update all metadata json files with suffix
- Add plot metadata overview page
- Restructure page navigation
- Add section on software
- Add preview page for 14158, 11589, 77089
- Updates to site content and layout
- Restructure plot overview page
- Improve Write_InfoPage.R
- Construct json file path within function
- Create plot and data summary pages
- Update function for subplots
- Create info page for 80238
- Create info page for 88300
- Try creating info page for 39050
- Update listing settings
- Improve function structure
- Handle multiple datasets for one plot
- Create hyperlink to object on FDP
- Add creators, contributors, license and rights to table
- Include clickable links to dataset and metadata files
- Improve overview table for plots with multiple tables
- Update preview description page content
- Build all preview pages
- Swap dataset link and source rows in output table
- Improve variable names
- Add column description metadata from json
- Add datatable for csv datasets
- Add a descriptive sentence
- Add datatables to plot pages
- Add devcontainer configuration and installation scripts for Quarto computing dependencies
- Add utility functions for exporting CSVs, plots, and metadata, and create Quarto info pages
- Decrease margins of col-description callout
- Update code comments
- Restore lockfile if packages not found in function
- Use base pipe instead of margrittr pipe
- Add linting packages to renv
- Write ISO 8601 to json
- Make limits failsafe by removing potential NAs
- Use dplyr for data transformation
- Simplify data transformation
- Use German also for this message
- Build all info pages
- Add repository links to margin
- Add page number to data source
- Add design concept description (translation)
- Bring plot files up to date
- Remove subgraph elements from mermaid charts
- Move mermaid nodes around
- Add better metadata json generator script
- Add new metadata sample for 92492
- Unlist string values
- Reorder elements in annotation script
- Update m92492_3 metadata
- Use simple string for dc:title
- Format datetime string
- Add citation to json generator
- Update 92492 metadata
- Implement new json metadata structure
- Specify more precise column datatypes
- Remove csvwr package
- Add unit description to columns metadata
- Add Oliver Wetter ORCID
- Add Claudia Moddelmog ORCID
- Add Susanna Burghartz ORCID
- Expand abbreviations into full party names (#14)
- Add ORCID logo to contributor strings
- Add cell borders to datatable
- Update all plot metadata and previews
- Use sgb-theme Quarto extension #15
- Add additional styling for datatables etc.
- Rebuild plot info pages with sgb-theme settings

### Miscellaneous Tasks

- Remove obsolete file
- Update dependencies
- Rename file to align with other build scripts
- Update dependencies
- Refactor file structure: Move utility functions to 'Utils' directory
- Remove package-lock.json and update pnpm-lock.yaml
- Remove pnpm-lock.yaml and add package-lock.json
- Add plotly to renv
- Upgrade to ggplot 4.0.1 to fix #4
- Update dependencies
- Upgrade renv (1.0.11 -> 1.2.3)
- Upgrade packages in renv lockfile
- Update dependencies
- Update dependencies
- Update renv lockfile with later package
- Update renv lockfile for readxl package
- Update dependencies

### Refactor

- Remove obsolete character vector
- Update library calls

### Styling

- Align with other scripts
- Simplify data transformation
- Add line break
- Align subheading formatting across plots
- Update language
- Improve use of whitespace
- Delete outdated lines
- Add whitespace
- Whitespace in lists
- Update code comments
- Linting
- Update variable names
- Prettify
- Type the full string
- Remove unused style definitions
- Move code comment
- Remove trailing comma
- Improve code readability
- Use snake_case variable names
- Prettify
- Prettify
- Prettify

### Ci

- Update workflow for R
- Update lockfile for renv
- Update dependencies

<!-- generated by git-cliff -->
