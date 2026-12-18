# Installs the core R packages (r_core.txt) and the GitHub packages (r_github.txt) with pak.
# Usage: Rscript install.R            (from the repository folder)
# Private GitHub repos need a GITHUB_PAT in the environment.
# On Linux, use a binary repository (e.g. https://p3m.dev/cran/__linux__/<codename>/latest) – much faster.

read_list <- function(f) { x <- trimws(readLines(f)); x[nzchar(x) & !startsWith(x, "#")] }

if (!requireNamespace("pak", quietly = TRUE)) install.packages("pak")
pak::pkg_install(read_list("r_core.txt"), upgrade = FALSE, ask = FALSE)

# catboost is not on CRAN: install the release binary (Linux x86_64; see github.com/catboost/catboost/releases)
if (!requireNamespace("catboost", quietly = TRUE) && Sys.info()[["sysname"]] == "Linux") {
  install.packages("https://github.com/catboost/catboost/releases/download/v1.2.10/catboost-R-linux-x86_64-1.2.10.tgz",
                   repos = NULL, type = "source", INSTALL_opts = c("--no-multiarch", "--no-test-load"))
}

for (ref in read_list("r_github.txt")) tryCatch(pak::pkg_install(ref, upgrade = FALSE, ask = FALSE),
                                                error = function(e) message("skipped ", ref, ": ", conditionMessage(e)))

# GPU (optional): torch with bundled CUDA 12.8 libraries
#   options(timeout = 600)
#   install.packages("torch", repos = sprintf("https://torch-cdn.mlverse.org/packages/cu128/%s/",
#                    available.packages()["torch", "Version"]))
