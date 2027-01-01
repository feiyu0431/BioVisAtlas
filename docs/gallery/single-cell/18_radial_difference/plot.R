source("single-cell/_common.R")
style <- "atlas"
folder <- "18_radial_difference"
d <- bva_prop(bva_read(folder,c("group","celltype","count")))
gs <- unique(d$group); stopifnot(length(gs)==2)
ct <- unique(d$celltype)
# Set explicit comparison direction if the order of groups in the input changes.
ref <- gs[1]; test <- gs[2]
z <- data.frame(celltype=ct,delta=d$percent[match(paste(test,ct),paste(d$group,d$celltype))]-
  d$percent[match(paste(ref,ct),paste(d$group,d$celltype))])
z$celltype <- bva_levels(z$celltype)
z$direction <- ifelse(z$delta>=0,"Increase","Decrease")
r <- max(abs(z$delta),1)
cl <- bva_div(style)
p <- ggplot(z,aes(celltype,delta,fill=direction)) +
 geom_col(width=.8,colour="white",linewidth=.3) +
 geom_hline(yintercept=0,colour="grey45") +
 scale_fill_manual(values=c(Decrease=cl[1],Increase=cl[3])) +
 scale_y_continuous(limits=c(-1.2*r,1.2*r),expand=c(0,0)) +
 coord_polar(start=0) + bva_theme() +
 labs(title=paste(test,"minus",ref),x=NULL,y="Difference (percentage points)",fill=NULL) +
 theme(axis.line=element_blank(),axis.ticks=element_blank(),panel.grid.major.y=element_line(colour="#E0E0E0"),
 legend.position="bottom")
bva_save(p,folder,7,6)
