# INSTALL_PKGs

Package lists for the R/RStudio research servers and for setting up a new machine.

Updated December 2026. The earlier `install.R` (one long list from 2024) is in the git history.

## Approach

The server image only contains packages that are actually used. The selection comes from a scan of all
R/Rmd/qmd/Python files on the servers (`library()`, `require()`, `p_load()`, `pkg::`, `import`):
a package is in the core list if it is used in at least three projects or in at least one project since 2025.
That reduced 1,602 installed packages to about 160 (around 460 including dependencies).

Everything else is installed by the users themselves when they need it (`install.packages()`); on the server it
goes into a shared library that survives image rebuilds.

| Layer | What | File |
|---|---|---|
| Base | R, RStudio Server, Shiny Server, TeX, Quarto | rocker/verse:4.6.2 (Ubuntu 26.04) |
| GPU / ML | torch (CUDA 12.8 build), tensorflow + keras via Python venv, xgboost, lightgbm, catboost | `python-requirements.txt`, server Dockerfile |
| Core | 158 packages by topic | `r_core.txt` |
| Own packages | GitHub | `r_github.txt` |
| Rest | installed on demand | – |

## Files

- `r_core.txt` – core CRAN packages, grouped by topic
- `r_github.txt` – own packages on GitHub (pak syntax)
- `python-requirements.txt` – Python packages for the reticulate venv
- `usage_summary.csv` – how often each CRAN package appears in code (number of projects, last year used,
  projects since 2025, whether it is listed in `r_core.txt`; packages like dplyr come in via tidyverse)
- `install.R` – installs the core and GitHub packages on any machine
- `install_linux.txt` – system libraries (from 2024, Ubuntu 22.04; partly outdated)

## Adding a package

If several people need a package, add it to `r_core.txt` (right section) and rebuild the server image.
