source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "06_marker_dotplot"
d <- bva_read(folder, c("celltype","gene","module","expression_z","pct_expr"))

d$celltype <- bva_levels(d$celltype); d$gene <- bva_levels(d$gene); d$module <- bva_levels(d$module)
stopifnot(all(d$pct_expr>=0 & d$pct_expr<=100))
cl <- if(style=="atlas") bva_colors("expression_z") else bva_div(style)
p <- ggplot(d,aes(gene,celltype)) + geom_point(aes(size=pct_expr,colour=expression_z)) +
 scale_colour_gradient2(low=cl[1],mid=cl[2],high=cl[3],limits=c(-2,2),oob=scales::squish,name="Expression Z-score") +
 scale_size_area(max_size=8,limits=c(0,100),name="% expressing") +
 facet_grid(.~module,scales="free_x",space="free_x") + bva_theme() +
 theme(axis.text.x=element_text(angle=60,hjust=1),panel.spacing.x=grid::unit(.3,"lines")) + labs(x=NULL,y=NULL)

bva_save(p,folder,10,5)
