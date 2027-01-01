source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "16_qc_violin"
d <- bva_read(folder, c("sample","group","metric","value"))

p <- ggplot(d,aes(group,value,fill=group)) + geom_violin(trim=TRUE,alpha=.7,linewidth=.3) +
 geom_boxplot(width=.15,outlier.shape=NA,fill="white",linewidth=.3) +
 facet_wrap(~metric,scales="free_y") + scale_fill_manual(values=bva_groups(d,style)) +
 bva_theme() + theme(legend.position="none") + labs(x=NULL,y=NULL)

bva_save(p,folder,8,4)
