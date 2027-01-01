source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "10_de_count"
d <- bva_read(folder, c("gene","log2FC","diff_pct","FDR","celltype"))

bva_fdr(d$FDR)
ct <- unique(d$celltype); stopifnot(!anyDuplicated(d[c("celltype","gene")]))
d$direction <- ifelse(d$FDR<.05 & d$log2FC>=.25,"Up",ifelse(d$FDR<.05 & d$log2FC<=-.25,"Down","NS"))
z <- as.data.frame(table(celltype=factor(d$celltype,levels=ct),direction=factor(d$direction,levels=c("Down","Up"))))
z$signed <- ifelse(z$direction=="Down",-z$Freq,z$Freq)
cl <- bva_div(style)
p <- ggplot(z,aes(celltype,signed,fill=direction)) + geom_col(width=.65) +
 geom_hline(yintercept=0,colour="grey40") + geom_text(aes(label=Freq),vjust=ifelse(z$signed<0,1.1,-.2),size=3) +
 scale_fill_manual(values=c(Down=cl[1],Up=cl[3])) + scale_y_continuous(labels=abs,expand=expansion(mult=c(.12,.12))) +
 labs(x=NULL,y="Number of DE genes",fill=NULL) + bva_theme() + theme(axis.text.x=element_text(angle=40,hjust=1))

bva_save(p,folder,7,5)
