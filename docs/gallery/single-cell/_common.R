library(ggplot2)
source("palettes/palettes.R")
# Every plot receives an ordinary CSV, not a private Seurat object.
bva_read <- function(folder, required) {
  args <- commandArgs(trailingOnly=TRUE)
  path <- if(length(args)) args[1] else file.path("single-cell",folder,"example.csv")
  d <- read.csv(path, check.names=FALSE, stringsAsFactors=FALSE)
  missing <- setdiff(required,names(d))
  if(length(missing)) stop("Missing columns: ",paste(missing,collapse=", "))
  if(!nrow(d)) stop("Input is empty")
  d
}
bva_save <- function(p,folder,w=7,h=5) {
  args <- commandArgs(trailingOnly=TRUE)
  out <- if(length(args)>1) args[2] else file.path("single-cell",folder,"output")
  dir.create(out,recursive=TRUE,showWarnings=FALSE)
  ggsave(file.path(out,"preview.png"),p,width=w,height=h,dpi=300,bg="white")
  ggsave(file.path(out,"plot.pdf"),p,width=w,height=h,device="pdf",bg="white")
}
bva_theme <- function(size=11) theme_classic(base_size=size) +
  theme(axis.text=element_text(colour="#333333"),axis.title=element_text(colour="#333333"),
        plot.title=element_text(face="bold",hjust=0),legend.title=element_text(size=size-1),
        legend.key=element_blank(),strip.background=element_rect(fill="#ECE8F3",colour=NA),
        strip.text=element_text(face="bold"),panel.grid=element_blank())
bva_levels <- function(x) factor(x,levels=unique(x))
bva_fdr <- function(x,cap=100) {
  if(any(!is.finite(x)|x<0|x>1)) stop("FDR must be finite and between 0 and 1")
  pmin(-log10(pmax(x,10^(-cap))),cap)
}
bva_groups <- function(d, style="atlas") {
  labels <- unique(as.character(d$group))
  lev <- getOption("bva.group_levels", if(all(labels %in% c("Control","Treatment"))) c("Control","Treatment") else labels)
  if(!all(labels %in% lev)) stop("A group is missing from the configured levels")
  bva_style(style,"group",lev)[labels]
}
bva_cats <- function(x,style="atlas") {
  labels <- unique(as.character(x))
  if(style=="atlas") {
    for (nm in c("demo_cell","broad_cell","myeloid","endothelial","neutrophil")) {
      if(all(labels %in% names(bva_named[[nm]]))) return(bva_named_colors(nm,labels))
    }
  }
  lev <- getOption("bva.cell_levels",if(all(labels %in% names(bva_named$demo_cell))) names(bva_named$demo_cell) else labels)
  if(!all(labels %in% lev)) stop("A cell type is missing from the configured levels")
  bva_style(style,"category",lev)[labels]
}
bva_div <- function(style="atlas") bva_style(style,"diverging")
bva_prop <- function(d) {
  if(any(!is.finite(d$count)|d$count<0) || anyDuplicated(d[c("group","celltype")])) stop("Counts must be non-negative, one row per group/celltype")
  gs <- unique(d$group); ct <- unique(d$celltype)
  d <- merge(expand.grid(group=gs,celltype=ct,stringsAsFactors=FALSE),d,all.x=TRUE,sort=FALSE)
  d <- d[order(match(d$group,gs),match(d$celltype,ct)),]
  d$count[is.na(d$count)] <- 0
  total <- ave(d$count,d$group,FUN=sum)
  if(any(total==0)) stop("A group has zero cells")
  d$percent <- 100*d$count/total
  d
}
