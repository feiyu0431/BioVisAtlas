source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "12_gsea_dotplot"
d <- bva_read(folder, c("celltype","module","pathway","NES","FDR"))

# Missing tests remain missing (not nonsignificant zero values).
d$logFDR <- NA_real_; ok <- !is.na(d$FDR); d$logFDR[ok] <- bva_fdr(d$FDR[ok],10)
d$significance <- ifelse(d$FDR<.05,"FDR < 0.05","NS")
d$celltype <- bva_levels(d$celltype); d$module <- bva_levels(d$module)
cl <- bva_div(style)
p <- ggplot(d,aes(celltype,pathway)) +
 geom_point(data=d[ok,],aes(fill=NES,size=logFDR,alpha=significance),shape=21,colour="#404040",stroke=.35) +
 geom_point(data=d[!ok,],shape=4,colour="grey60",size=2) +
 facet_grid(module~.,scales="free_y",space="free_y") +
 scale_fill_gradient2(low=cl[1],mid=cl[2],high=cl[3],limits=c(-3,3),oob=scales::squish,name="NES") +
 scale_size_area(max_size=9,limits=c(0,10),name="-log10(FDR)") +
 scale_alpha_manual(values=c("FDR < 0.05"=1,"NS"=.35),name=NULL) + bva_theme() +
 theme(axis.text.x=element_text(angle=45,hjust=1)) + labs(x=NULL,y=NULL)

bva_save(p,folder,8,7)
