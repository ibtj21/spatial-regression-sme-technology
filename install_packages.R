# Install the R packages used in analysis/
pkgs <- c("readxl", "spdep", "spatialreg", "sf", "sp", "ggplot2", "dplyr",
          "lmtest", "corrplot", "viridis", "gridExtra", "tidyr", "stringr",
          "rmarkdown")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
