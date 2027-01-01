source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "15_communication_dotplot"
d <- bva_read(folder, c("group","source","interaction","weight","FDR"))

d$logFDR <- bva_fdr(d$FDR,5)
stopifnot(all(d$weight>=0))
cl <- bva_style(style,"sequential")
p <- ggplot(d,aes(source,interaction)) + geom_point(aes(fill=weight,size=logFDR),shape=21,colour="#404040",stroke=.35) +
 scale_fill_gradientn(colours=cl,name="Interaction weight") + scale_size_area(max_size=7,limits=c(0,5),name="-log10(FDR)") +
 facet_wrap(~group,nrow=1) + bva_theme() + labs(x=NULL,y=NULL) + theme(axis.text.x=element_text(angle=45,hjust=1))

bva_save(p,folder,8,5)
