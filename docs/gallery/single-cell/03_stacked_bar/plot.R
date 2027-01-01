source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "03_stacked_bar"
d <- bva_read(folder, c("group","celltype","count"))

d <- bva_prop(d)
d$celltype <- bva_levels(d$celltype)
p <- ggplot(d,aes(group,percent,fill=celltype)) + geom_col(width=.7,colour="white",linewidth=.25) +
 scale_fill_manual(values=bva_cats(d$celltype,style)) + scale_y_continuous(expand=c(0,0),labels=function(x) paste0(x,"%")) +
 labs(x=NULL,y="Cell proportion",fill=NULL) + bva_theme()

bva_save(p,folder,5.5,5)
