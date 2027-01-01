source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "14_communication_network"
d <- bva_read(folder, c("group","source","target","weight"))

stopifnot(all(is.finite(d$weight)&d$weight>=0))
ct <- unique(c(d$source,d$target)); a <- seq(0,2*pi,length.out=length(ct)+1)[-length(ct)-1]
nodes <- data.frame(celltype=ct,x=sin(a),y=cos(a))
d$x <- nodes$x[match(d$source,ct)]; d$y <- nodes$y[match(d$source,ct)]
d$xend <- nodes$x[match(d$target,ct)]; d$yend <- nodes$y[match(d$target,ct)]
# Self-loops are excluded from this network geometry.
d <- d[d$source!=d$target & d$weight>0,]
p <- ggplot() + geom_curve(data=d,aes(x,y,xend=xend,yend=yend,colour=source,linewidth=weight),
 curvature=.18,alpha=.55,arrow=grid::arrow(length=grid::unit(2,"mm"),type="closed"),lineend="round") +
 geom_point(data=nodes,aes(x,y,fill=celltype),shape=21,size=5,colour="white") +
 geom_text(data=nodes,aes(x*1.25,y*1.25,label=celltype),size=3) +
 scale_colour_manual(values=bva_cats(ct,style),guide="none") +
 scale_fill_manual(values=bva_cats(ct,style),guide="none") +
 scale_linewidth_continuous(range=c(.2,2.5),limits=c(0,max(c(d$weight,1e-8))),name="Interaction weight") +
 facet_wrap(~group) + coord_equal(xlim=c(-1.55,1.55),ylim=c(-1.45,1.45),clip="off") + theme_void() +
 theme(strip.text=element_text(face="bold"),legend.position="bottom")

bva_save(p,folder,10,5)
