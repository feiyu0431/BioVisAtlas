# Run from repository root: Rscript tests/render_all.R
# Execute each example in a fresh R session, fail if any output is missing.
source("palettes/palettes.R")
stopifnot(all(vapply(bva_palettes,function(x) all(grepl("^#[A-Fa-f0-9]{6}$",x)),logical(1))))
stopifnot(identical(unname(bva_named_colors("demo_cell","T cell")),bva_palettes$atlas[5]))
dirs <- list.dirs("single-cell",recursive=FALSE,full.names=TRUE)
for (d in dirs) {
 if (!file.exists(file.path(d,"plot.R"))) next
 message("Rendering ",d)
 result <- system2(file.path(R.home("bin"),"Rscript"),c(shQuote(file.path(d,"plot.R"))))
 if(result!=0 || !all(file.exists(file.path(d,"output",c("preview.png","plot.pdf"))))) stop("Render failed: ",d)
}
message("All templates rendered.")
