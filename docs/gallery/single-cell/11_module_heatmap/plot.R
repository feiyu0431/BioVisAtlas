source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "11_module_heatmap"
d <- bva_read(folder, c("celltype","group","module","feature","z"))

d$population <- paste(d$celltype,d$group,sep=" / ")
d$population <- bva_levels(d$population); d$module <- bva_levels(d$module)
cl <- bva_div(style)
p <- ggplot(d,aes(feature,population,fill=z)) + geom_tile(colour="white",linewidth=.35) +
 facet_grid(.~module,scales="free_x",space="free_x") +
 scale_fill_gradient2(low=cl[1],mid=cl[2],high=cl[3],limits=c(-2,2),oob=scales::squish,na.value="#D9D9D9",name="Z-score") +
 bva_theme() + theme(axis.text.x=element_text(angle=45,hjust=1),axis.ticks=element_blank(),axis.line=element_blank()) + labs(x=NULL,y=NULL)

bva_save(p,folder,10,7)
