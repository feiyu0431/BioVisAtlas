pkgs <- c("ggplot2","scales","ggrepel","circlize")
missing <- setdiff(pkgs,rownames(installed.packages()))
if(length(missing)) install.packages(missing,repos="https://cloud.r-project.org")
