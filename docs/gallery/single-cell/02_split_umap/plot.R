source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "02_split_umap"
d <- bva_read(folder, c("UMAP1","UMAP2","celltype","group"))

d$celltype <- bva_levels(d$celltype)
pal <- bva_cats(d$celltype,style)
xr <- range(d$UMAP1); yr <- range(d$UMAP2)
x0 <- xr[1] - diff(xr)*0.09; y0 <- yr[1] - diff(yr)*0.09
a <- min(diff(xr),diff(yr))*0.12
p <- ggplot(d,aes(UMAP1,UMAP2,colour=celltype)) +
  geom_point(size=0.9,alpha=.9) +
  scale_colour_manual(values=pal,drop=FALSE) +
  annotate("segment",x=x0,y=y0,xend=x0+a,yend=y0,arrow=grid::arrow(length=grid::unit(1.8,"mm"))) +
  annotate("segment",x=x0,y=y0,xend=x0,yend=y0+a,arrow=grid::arrow(length=grid::unit(1.8,"mm"))) +
  annotate("text",x=x0+a/2,y=y0-a*.3,label="UMAP1",size=3) +
  annotate("text",x=x0-a*.3,y=y0+a/2,label="UMAP2",angle=90,size=3) +
  coord_equal(clip="off") + theme_void(base_size=11) +
  theme(plot.margin=margin(10,10,16,16),legend.title=element_blank()) +
  guides(colour=guide_legend(override.aes=list(size=3,alpha=1)))

p <- p + facet_wrap(~group,nrow=1) + theme(legend.position="none",strip.text=element_text(face="bold"))

bva_save(p,folder,10,5)
