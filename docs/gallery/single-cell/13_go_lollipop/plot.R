source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "13_go_lollipop"
d <- bva_read(folder, c("term","module","direction","FDR","count"))

stopifnot(all(d$direction %in% c("Up","Down")))
d$value <- bva_fdr(d$FDR,20)*ifelse(d$direction=="Up",1,-1)
d$term <- reorder(d$term,d$value)
cl <- bva_div(style)
p <- ggplot(d,aes(value,term,colour=direction)) +
 geom_segment(aes(x=0,xend=value,yend=term),linewidth=.7) +
 geom_point(aes(size=count)) + geom_vline(xintercept=0,colour="grey40") +
 facet_grid(module~.,scales="free_y",space="free_y") +
 scale_colour_manual(values=c(Down=cl[1],Up=cl[3])) +
 scale_x_continuous(labels=abs) + labs(x="Signed -log10(FDR)",y=NULL,size="Gene count",colour=NULL) + bva_theme()

bva_save(p,folder,7,6)
