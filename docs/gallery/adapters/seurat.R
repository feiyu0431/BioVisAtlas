# Optional helpers; no private Seurat object is included.
# Usage: source("adapters/seurat.R"); write.csv(..., row.names=FALSE)
bva_seurat_umap <- function(object,reduction="umap",celltype_col="celltype",group_col="group") {
 if(!requireNamespace("SeuratObject",quietly=TRUE)) stop("Install SeuratObject")
 x <- SeuratObject::Embeddings(object,reduction=reduction)
 m <- object[[]][rownames(x),,drop=FALSE]
 stopifnot(ncol(x)>=2,all(c(celltype_col,group_col)%in%names(m)))
 data.frame(UMAP1=x[,1],UMAP2=x[,2],celltype=m[[celltype_col]],group=m[[group_col]],row.names=NULL)
}
bva_seurat_counts <- function(object,celltype_col="celltype",group_col="group") {
 m <- object[[]]
 stopifnot(all(c(celltype_col,group_col)%in%names(m)))
 z <- as.data.frame(table(group=m[[group_col]],celltype=m[[celltype_col]]),stringsAsFactors=FALSE)
 names(z)[3] <- "count"; z
}
bva_seurat_de <- function(markers,celltype="All") {
 # Accept a Seurat FindMarkers / compatible SCOP results data.frame.
 markers <- as.data.frame(markers)
 stopifnot(all(c("avg_log2FC","pct.1","pct.2","p_val_adj") %in% names(markers)))
 genes <- if("gene" %in% names(markers)) markers$gene else rownames(markers)
 data.frame(gene=genes,log2FC=markers$avg_log2FC,diff_pct=markers$pct.1-markers$pct.2,
 FDR=markers$p_val_adj,celltype=celltype)
}
