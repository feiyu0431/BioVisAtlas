source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "08_mirror_density"
d <- bva_read(folder, c("group","score"))

gs <- unique(d$group); stopifnot(length(gs)==2,all(table(d$group)>1))
xx <- range(d$score); bw <- stats::bw.nrd0(d$score); stopifnot(bw>0)
dd <- do.call(rbind,lapply(seq_along(gs),function(i){
 z <- density(d$score[d$group==gs[i]],bw=bw,from=xx[1]-3*bw,to=xx[2]+3*bw)
 data.frame(group=gs[i],score=z$x,density=z$y*c(1,-1)[i])
}))
p <- ggplot(dd,aes(score,density,fill=group)) + geom_area(alpha=.65,position="identity") +
 geom_hline(yintercept=0,colour="grey40") + scale_fill_manual(values=bva_groups(d,style)) +
 scale_y_continuous(labels=abs) + labs(x="Module score",y="Density (mirrored)",fill=NULL) + bva_theme()

bva_save(p,folder,7,5)
