source("single-cell/_common.R")

# ===== Editable parameters =====
style <- "atlas" # atlas / shanshui / macaron / dopamine
folder <- "05_radar"
d <- bva_read(folder, c("group","celltype","count"))

d <- bva_prop(d)
ct <- unique(d$celltype); gs <- unique(d$group); n <- length(ct)
stopifnot(n>=3)
rmax <- ceiling(max(d$percent)/5)*5
a <- data.frame(celltype=ct,theta=2*pi*(seq_along(ct)-1)/n)
d$theta <- a$theta[match(d$celltype,ct)]
d$x <- d$percent*sin(d$theta); d$y <- d$percent*cos(d$theta)
d <- d[order(d$group,d$theta),]
grid <- expand.grid(r=seq(0,rmax,by=5),theta=seq(0,2*pi,length.out=181))
grid$x <- grid$r*sin(grid$theta); grid$y <- grid$r*cos(grid$theta)
a$x <- rmax*sin(a$theta); a$y <- rmax*cos(a$theta)
arc <- do.call(rbind,lapply(seq_len(n),function(i) {
 th <- a$theta[i]+seq(-pi/n+.04,pi/n-.04,length.out=70)
 data.frame(celltype=ct[i],x=rmax*1.08*sin(th),y=rmax*1.08*cos(th))
}))
ticks <- data.frame(r=seq(5,rmax,by=5))
gp <- bva_groups(d,style); cp <- bva_cats(ct,style)
p <- ggplot() + geom_path(data=grid,aes(x,y,group=r),colour="#D0D0D0",linewidth=.35) +
 geom_segment(data=a,aes(x=0,y=0,xend=x,yend=y),colour="#D0D0D0",linewidth=.35) +
 geom_polygon(data=d,aes(x,y,group=group,fill=group,linetype=group),alpha=.12,colour="#505050",linewidth=.65) +
 geom_point(data=d,aes(x,y,fill=group),shape=21,size=2,colour="#444444") +
 geom_path(data=arc,aes(x,y,colour=celltype,group=celltype),linewidth=3,show.legend=FALSE) +
 geom_text(data=a,aes(1.32*x,1.32*y,label=celltype),size=3) +
 geom_text(data=ticks,aes(x=0,y=r,label=paste0(r,"%")),size=2.4,colour="#606060",nudge_x=rmax*.07) +
 scale_fill_manual(values=gp) + scale_colour_manual(values=cp) +
 coord_equal(xlim=c(-1.6,1.6)*rmax,ylim=c(-1.45,1.45)*rmax,clip="off") +
 theme_void() + theme(legend.position="bottom",legend.title=element_blank())

bva_save(p,folder,7,6)
