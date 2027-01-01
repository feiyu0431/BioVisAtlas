source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "04_pie"
d <- bva_read(folder, c("group","celltype","count"))

d <- bva_prop(d)
d$celltype <- bva_levels(d$celltype)
p <- ggplot(d,aes(x=1,y=percent,fill=celltype)) + geom_col(width=1,colour="white",linewidth=.35) +
 geom_text(aes(label=ifelse(percent>=8,paste0(round(percent,1),"%"),"")),position=position_stack(vjust=.5),size=3) +
 coord_polar(theta="y") + facet_wrap(~group,nrow=1) + scale_fill_manual(values=bva_cats(d$celltype,style)) +
 theme_void() + theme(strip.text=element_text(face="bold"),legend.title=element_blank())

bva_save(p,folder,8,4)
