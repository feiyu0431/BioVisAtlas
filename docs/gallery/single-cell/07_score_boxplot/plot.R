source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "07_score_boxplot"
d <- bva_read(folder, c("sample","group","celltype","module","score"))

# Each point is a biological sample summary; do not treat cells as independent replicates.
stopifnot(!anyDuplicated(d[c("sample","celltype","module")]))
p <- ggplot(d,aes(group,score,fill=group)) + geom_boxplot(width=.55,outlier.shape=NA,alpha=.65) +
 geom_point(aes(colour=group),position=position_jitter(width=.08,seed=42),size=1.5) +
 facet_grid(module~celltype,scales="free_y") + scale_fill_manual(values=bva_groups(d,style)) +
 scale_colour_manual(values=bva_groups(d,style)) + bva_theme() +
 theme(legend.position="none",axis.text.x=element_text(angle=45,hjust=1)) + labs(x=NULL,y="Module score")

bva_save(p,folder,12,7)
