source("single-cell/_common.R")
library(circlize)
style <- "atlas"
folder <- "17_communication_chord"
d <- bva_read(folder,c("group","source","target","weight"))
stopifnot(all(is.finite(d$weight)&d$weight>=0))
ct <- unique(c(d$source,d$target))
pal <- bva_cats(ct,style)
gs <- unique(d$group)
# Sum duplicate edges. Shared sector limits permit meaningful between-group comparison.
d <- aggregate(weight~group+source+target,d,sum)
sector_max <- setNames(vapply(ct,function(cell) {
 max(vapply(gs,function(g) sum(d$weight[d$group==g & d$source==cell])+
 sum(d$weight[d$group==g & d$target==cell]),numeric(1)),1e-6)
},numeric(1)),ct)
draw <- function(){
 old <- par(mfrow=c(1,length(gs)),mar=c(1,1,3,1))
 on.exit({circos.clear();par(old)},add=TRUE)
 for(g in gs){
  circos.clear()
  z <- d[d$group==g & d$weight>0,c("source","target","weight")]
  if(!nrow(z)) {plot.new();title(g);text(.5,.5,"No positive interactions");next}
  active <- ct[ct %in% c(z$source,z$target)]
  chordDiagram(z,order=active,grid.col=pal[active],xmax=sector_max[active],
   transparency=.45,directional=1,direction.type="arrows",link.arr.type="big.arrow",
   annotationTrack=c("name","grid"))
  title(g)
 }
}
args <- commandArgs(trailingOnly=TRUE)
out <- if(length(args)>1) args[2] else file.path("single-cell",folder,"output")
dir.create(out,recursive=TRUE,showWarnings=FALSE)
pdf(file.path(out,"plot.pdf"),width=10,height=5);draw();dev.off()
png(file.path(out,"preview.png"),width=3000,height=1500,res=300,bg="white");draw();dev.off()
