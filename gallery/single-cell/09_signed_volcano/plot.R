source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "09_signed_volcano"
d <- bva_read(folder, c("gene","log2FC","diff_pct","FDR","celltype"))

stopifnot(all(is.finite(d$log2FC)),all(is.finite(d$diff_pct)))
cap <- 100; fc_cut <- .25; fdr_cut <- .05
d$logP <- bva_fdr(d$FDR,cap)
d$signed_logP <- sign(d$log2FC)*d$logP
d$signed_diff_pct <- sign(d$log2FC)*abs(d$diff_pct)
sig <- d[d$FDR<fdr_cut & abs(d$log2FC)>=fc_cut,]
sig <- sig[order(sig$FDR,-abs(sig$log2FC)),]
labels <- do.call(rbind,lapply(split(sig,sign(sig$log2FC)),head,8))
cl <- bva_div(style)
p <- ggplot(d,aes(signed_diff_pct,signed_logP,colour=log2FC)) +
 geom_hline(yintercept=0,colour="grey50") + geom_vline(xintercept=0,linetype=2,colour="grey55") +
 geom_point(alpha=.85,size=1.5) +
 scale_colour_gradient2(low=cl[1],mid=cl[2],high=cl[3],limits=c(-1,1),oob=scales::squish) +
 labs(x="Signed absolute detection-rate difference",y="Signed -log10(FDR)") + bva_theme()
if(nrow(sig)>0) p <- p + ggrepel::geom_text_repel(data=labels,aes(label=gene),colour="grey20",size=3,seed=42,max.overlaps=Inf)

bva_save(p,folder,7,6)
