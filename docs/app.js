"use strict";
const DATA=window.BVA_DATA, PALETTES=window.BVA_PALETTES;
const themes={
atlas:{name:"经典低饱和",cat:["#9284BB","#D7AA83","#83B7A4","#769CBD","#AEBB82","#A8AED1","#CD8EB4","#BB9BCB","#D18C85","#BC7889","#7884AF"],group:["#7195C3","#B66C9F"],div:["#41649B","#F5F3F5","#A04F91"],seq:["#F5F3F5","#D9C6E3","#AA7DBD","#78266F"]},
shanshui:{name:"中国山水",cat:["#52777A","#A7B6A1","#789285","#B7A18A","#49646D","#D0C4AB","#887C91","#A27E72"],group:["#52777A","#A27E72"],div:["#49646D","#F5F2EB","#A27E72"],seq:["#F5F2EB","#B7C5B5","#789285","#365C5C"]},
macaron:{name:"马卡龙",cat:["#A89DBB","#87ADA2","#E8B8C5","#E9D0A0","#A3B8D9","#C6B1DA","#BBD2A5","#D9A896"],group:["#A89DBB","#87ADA2"],div:["#638F94","#F8F4F5","#A56C9F"],seq:["#F8F4F5","#D9C6E3","#AA7DBD","#78266F"]},
dopamine:{name:"多巴胺",cat:["#EE7E65","#6B9FE5","#F2C34F","#37A98A","#C879BB","#8366CC","#E7A160","#69BCCB"],group:["#37A98A","#C879BB"],div:["#208D86","#F8F5F0","#C05B8C"],seq:["#FFF5DC","#F2C34F","#E7A160","#B96836"]}
};
const $=s=>document.querySelector(s), all=s=>[...document.querySelectorAll(s)], uniq=(rs,k)=>[...new Set(rs.map(x=>x[k]))], clamp=(x,a,b)=>Math.max(a,Math.min(b,x)), lerp=(a,b,t)=>a+(b-a)*t;
const colors=()=>themes[state.theme], state={theme:"atlas",category:"全部",query:"",page:"gallery",selected:null,tab:"code"};
const demoCells=["Myeloid","Neutrophil","Fibroblast","Endothelial","T cell","B cell"];
const catColor=x=>colors().cat[(demoCells.indexOf(x)+colors().cat.length)%colors().cat.length], groupColor=x=>colors().group[x==="Treatment"?1:0];
const interp=(a,b,t)=>{let v=h=>[1,3,5].map(i=>parseInt(h.slice(i,i+2),16));return "rgb("+v(a).map((x,i)=>Math.round(lerp(x,v(b)[i],clamp(t,0,1)))).join(",")+")"};
const div=(v,max=2)=>v<0?interp(colors().div[1],colors().div[0],-v/max):interp(colors().div[1],colors().div[2],v/max);
const seq=(v,max=1)=>interp(colors().seq[0],colors().seq.at(-1),v/max);
function context(canvas){
 const rect=canvas.getBoundingClientRect(),w=Math.max(100,rect.width),h=Math.max(80,rect.height),dpr=Math.min(2,devicePixelRatio||1);
 canvas.width=w*dpr;canvas.height=h*dpr;const c=canvas.getContext("2d");c.scale(dpr,dpr);c.clearRect(0,0,w,h);c.lineCap="round";c.lineJoin="round";
 return {c,w,h};
}
function draw(canvas,t,hero=false){
 const {c,w,h}=context(canvas),rs=t.rows,id=Number(t.id.slice(0,2)),C=colors(), ink="#41544d",muted="#718079";
 const pad={l:43,r:18,t:16,b:32},X=pad.l,Y=pad.t,W=w-pad.l-pad.r,H=h-pad.t-pad.b;
 const txt=(s,x,y,fs=10,color=ink,align="center")=>{c.fillStyle=color;c.font=fs+"px system-ui, sans-serif";c.textAlign=align;c.textBaseline="middle";c.fillText(String(s),x,y)};
 const line=(x1,y1,x2,y2,col="#d8e2dc",lw=1)=>{c.strokeStyle=col;c.lineWidth=lw;c.beginPath();c.moveTo(x1,y1);c.lineTo(x2,y2);c.stroke()};
 const dot=(x,y,r,col,stroke=null)=>{c.beginPath();c.arc(x,y,Math.max(.3,r),0,Math.PI*2);c.fillStyle=col;c.fill();if(stroke){c.strokeStyle=stroke;c.lineWidth=.55;c.stroke()}};
 const rect=(x,y,ww,hh,col)=>{c.fillStyle=col;c.fillRect(x,y,ww,hh)};
 const polygon=(points,fill,stroke,lw=1)=>{c.beginPath();points.forEach(([x,y],i)=>i?c.lineTo(x,y):c.moveTo(x,y));c.closePath();if(fill){c.fillStyle=fill;c.fill()}if(stroke){c.strokeStyle=stroke;c.lineWidth=lw;c.stroke()}};
 const scale=(v,min,max,len)=>len*(v-min)/Math.max(1e-9,max-min);
 const axis=(xmin,xmax,ymin,ymax,xlabel="",ylabel="")=>{line(X,Y,X,Y+H,ink,.75);line(X,Y+H,X+W,Y+H,ink,.75);for(let i=0;i<=4;i++){let yy=Y+H-i*H/4;line(X,yy,X+W,yy,"#e7eeea",.6);txt((ymin+i*(ymax-ymin)/4).toFixed(ymax-ymin<2?1:0),X-5,yy,9,muted,"right")}for(let i=0;i<=4;i++){let xx=X+i*W/4;txt((xmin+i*(xmax-xmin)/4).toFixed(xmax-xmin<3?1:0),xx,Y+H+11,9,muted)}if(xlabel)txt(xlabel,X+W/2,h-5,9);if(ylabel){c.save();c.translate(10,Y+H/2);c.rotate(-Math.PI/2);txt(ylabel,0,0,9);c.restore()}};
 const simpleAxis=(labels,max,label)=>{line(X,Y,X,Y+H,ink,.75);line(X,Y+H,X+W,Y+H,ink,.75);for(let i=0;i<=4;i++){const yy=Y+H-i*H/4;line(X,yy,X+W,yy,"#e7eeea",.7);txt((max*i/4).toFixed(max<2?1:0),X-5,yy,9,muted,"right")}labels.forEach((g,i)=>txt(g.length>11?g.slice(0,9)+"…":g,X+(i+.5)*W/labels.length,Y+H+10,9));if(label)txt(label,X+W/2,h-5,9)};
 const groupLabels=(names,cc)=>{let xx=10;names.forEach((g,i)=>{dot(xx+4,h-7,3,cc[i]);txt(g,xx+11,h-7,9,ink,"left");xx+=Math.min(110,g.length*5+20)})}
 if(id===1||id===2||hero){let groups=id===2&&!hero?uniq(rs,"group"):["All"],sx=w/groups.length;const xmin=Math.min(...rs.map(r=>r.UMAP1)),xmax=Math.max(...rs.map(r=>r.UMAP1)),ymin=Math.min(...rs.map(r=>r.UMAP2)),ymax=Math.max(...rs.map(r=>r.UMAP2));
 groups.forEach((g,j)=>{const pp=rs.filter(r=>g==="All"||r.group===g);if(g!=="All")txt(g,sx*(j+.5),10,10);
 let left=hero?sx*.23:14+j*sx, top=hero?12:20, ww=hero?sx*.72:sx-45, hh=h-(hero?45:42);c.globalAlpha=hero?.72:.82;
 pp.forEach(r=>dot(left+scale(r.UMAP1,xmin,xmax,ww),top+hh-scale(r.UMAP2,ymin,ymax,hh),hero?1.8:1.45,catColor(r.celltype)));c.globalAlpha=1;
 if(!hero){let ax=12+j*sx,ay=h-12;line(ax,ay,ax+19,ay,ink);line(ax,ay,ax,ay-19,ink);line(ax+19,ay,ax+15,ay-3,ink);line(ax,ay-19,ax-3,ay-15,ink);txt("UMAP1",ax+26,ay+4,7,ink,"left");}
 });return;}
 if([3,4,5,18].includes(id)){
 const gs=uniq(rs,"group"),ct=uniq(rs,"celltype"),total=g=>rs.filter(r=>r.group===g).reduce((a,r)=>a+r.count,0),pct=(g,k)=>100*(rs.find(r=>r.group===g&&r.celltype===k)?.count||0)/total(g);
 if(id===3){simpleAxis(gs,100,"Cell proportion (%)");gs.forEach((g,j)=>{let y=Y+H;ct.forEach(k=>{let bh=H*pct(g,k)/100;rect(X+(j+.25)*W/gs.length,y-bh,W/gs.length*.5,bh-.4,catColor(k));y-=bh})});return;}
 if(id===4){let r=Math.min(w/gs.length*.35,h*.32);gs.forEach((g,j)=>{let cx=(j+.5)*w/gs.length,cy=h*.45,a=-Math.PI/2;ct.forEach(k=>{let ang=pct(g,k)*Math.PI/50;c.beginPath();c.moveTo(cx,cy);c.arc(cx,cy,r,a,a+ang);c.closePath();c.fillStyle=catColor(k);c.fill();c.strokeStyle="#fff";c.lineWidth=1;c.stroke();if(ang>.55)txt(pct(g,k).toFixed(0)+"%",cx+Math.cos(a+ang/2)*r*.63,cy+Math.sin(a+ang/2)*r*.63,9);a+=ang});txt(g,cx,cy+r+14,10)});return;}
 const cx=w/2,cy=h*.49,rad=Math.min(w*.32,h*.33),angles=ct.map((_,i)=>-Math.PI/2+i*Math.PI*2/ct.length),pos=(a,r)=>[cx+Math.cos(a)*r,cy+Math.sin(a)*r];
 const max=id===5?Math.ceil(Math.max(...rs.map(r=>pct(r.group,r.celltype)))/5)*5:Math.max(1,...ct.map(k=>Math.abs(pct(gs[1],k)-pct(gs[0],k))));
 for(let j=1;j<=4;j++){c.beginPath();c.arc(cx,cy,rad*j/4,0,Math.PI*2);c.strokeStyle="#dde6e1";c.lineWidth=.7;c.stroke()}
 angles.forEach((a,i)=>{const [xx,yy]=pos(a,rad);line(cx,cy,xx,yy,"#d7e0da",.6);c.beginPath();c.arc(cx,cy,rad*1.06,a-.42,a+.42);c.strokeStyle=catColor(ct[i]);c.lineWidth=4;c.stroke();let [lx,ly]=pos(a,rad*1.30);txt(ct[i].slice(0,11),lx,ly,8)});
 if(id===5){gs.forEach(g=>{const pts=ct.map((k,i)=>pos(angles[i],rad*pct(g,k)/max));c.globalAlpha=.15;polygon(pts,groupColor(g),null);c.globalAlpha=1;polygon(pts,null,groupColor(g),1.7);pts.forEach(([x,y])=>dot(x,y,2.1,groupColor(g)))});groupLabels(gs,gs.map(groupColor))}
 else{c.beginPath();c.arc(cx,cy,rad*.5,0,Math.PI*2);c.strokeStyle=ink;c.lineWidth=1;c.stroke();ct.forEach((k,i)=>{const d=pct(gs[1],k)-pct(gs[0],k),a=angles[i],r0=rad*.5,r1=r0+rad*.47*d/max;polygon([pos(a-.35,r0),pos(a-.35,r1),pos(a+.35,r1),pos(a+.35,r0)],d>0?C.div[2]:C.div[0],null)});txt("Δ percentage points",cx,h-7,9)}return;
 }
 if(id===6||id===12||id===15){
 const xkey=id===6?"gene":id===12?"celltype":"source",ykey=id===6?"celltype":id===12?"pathway":"interaction",xs=uniq(rs,xkey),ys=uniq(rs,ykey),gs=id===15?uniq(rs,"group"):["All"],left=51,top=12,bottom=27,ww=(w-left-10)/gs.length,hh=h-top-bottom;
 ys.forEach((v,i)=>txt(v.length>11?v.slice(0,10):v,left-5,top+(i+.5)*hh/ys.length,8,muted,"right"));
 gs.forEach((g,j)=>{const sub=rs.filter(r=>g==="All"||r.group===g);if(g!=="All")txt(g,left+ww*(j+.5),6,8);xs.forEach((v,i)=>{let xx=left+j*ww+(i+.5)*ww/xs.length; c.save();c.translate(xx,h-12);c.rotate(-.65);txt(v.slice(0,10),0,0,8,muted);c.restore()});
 sub.forEach(r=>{let x=left+j*ww+(xs.indexOf(r[xkey])+.5)*ww/xs.length,y=top+(ys.indexOf(r[ykey])+.5)*hh/ys.length,m=id===6?r.pct_expr/100:clamp(-Math.log10(Math.max(1e-10,r.FDR))/(id===12?10:5),.02,1),col=id===6?div(r.expression_z):id===12?div(r.NES,3):seq(r.weight);
 c.globalAlpha=id===12&&r.FDR>=.05?.38:1;dot(x,y,Math.sqrt(m)*Math.min(8,hh/ys.length*.43,ww/xs.length*.42),col,"#8b8d8b");c.globalAlpha=1});});return;
 }
 if(id===7||id===16){
 const key=id===7?"module":"metric",mods=uniq(rs,key),gs=uniq(rs,"group"),part=(w-20)/mods.length;
 function quant(v,q){return v[Math.floor((v.length-1)*q)]}
 mods.forEach((m,i)=>{let sub=rs.filter(r=>r[key]===m),val=r=>id===7?r.score:r.value,lo=Math.min(...sub.map(val)),hi=Math.max(...sub.map(val)),l=12+i*part,top=22,hh=h-48;txt(m,l+part/2,10,8);
 gs.forEach((g,j)=>{let vv=sub.filter(r=>r.group===g).map(val).sort((a,b)=>a-b),cx=l+part*(j+.5)/gs.length,yy=v=>top+hh-scale(v,lo,hi,hh),q1=quant(vv,.25),q3=quant(vv,.75),med=quant(vv,.5);
 if(id===16){let bins=Array.from({length:26},()=>0);vv.forEach(v=>bins[clamp(Math.floor((v-lo)/(hi-lo)*25),0,25)]++);let max=Math.max(...bins),points=bins.map((n,k)=>[cx-part*.22*n/max,yy(lo+(hi-lo)*k/25)]).concat(bins.map((n,k)=>[cx+part*.22*n/max,yy(lo+(hi-lo)*k/25)]).reverse());c.globalAlpha=.65;polygon(points,groupColor(g),null);c.globalAlpha=1}
 line(cx,yy(vv[0]),cx,yy(vv.at(-1)),ink,.8);rect(cx-7,yy(q3),14,Math.max(1,yy(q1)-yy(q3)),groupColor(g));line(cx-7,yy(med),cx+7,yy(med),ink,1);
 if(id===7)vv.forEach((v,k)=>{c.globalAlpha=.6;dot(cx+Math.sin(k*2.4)*5,yy(v),1.7,groupColor(g));c.globalAlpha=1});txt(g==="Treatment"?"Treat.":"Ctrl",cx,h-12,8)
 })});return}
 if(id===8){
 const gs=uniq(rs,"group"),lo=Math.min(...rs.map(r=>r.score)),hi=Math.max(...rs.map(r=>r.score)),by=rs.reduce((a,r)=>{(a[r.group]??=[]).push(r.score);return a},{}),bw=.025;
 let series=gs.map(g=>Array.from({length:90},(_,i)=>{let x=lerp(lo,hi,i/89);return[x,by[g].reduce((a,v)=>a+Math.exp(-.5*((x-v)/bw)**2),0)/by[g].length]})),max=Math.max(...series.flat().map(x=>x[1])),base=h/2;
 line(X,base,X+W,base,ink,.8);
 series.forEach((pts,j)=>{const points=[[X,base],...pts.map(([x,v])=>[X+scale(x,lo,hi,W),base+(j?1:-1)*v/max*(h*.38)]),[X+W,base]];c.globalAlpha=.7;polygon(points,C.group[j],null);c.globalAlpha=1});txt("Module score",w/2,h-10,10);groupLabels(gs,gs.map(groupColor));return;
 }
 if(id===9){axis(-.4,.4,-100,100,"Signed |detection difference|","Signed -log10(FDR)");line(X,Y+H/2,X+W,Y+H/2,ink,.9);line(X+W/2,Y,X+W/2,Y+H,ink,.7);
 rs.forEach(r=>{let a=Math.sign(r.log2FC),x=a*Math.abs(r.diff_pct),y=a*clamp(-Math.log10(Math.max(1e-100,r.FDR)),0,100);dot(X+scale(x,-.4,.4,W),Y+H-scale(y,-100,100,H),1.8,div(r.log2FC,1))});return;}
 if(id===10){
 const ct=uniq(rs,"celltype"),counts=ct.map(k=>[-1,1].map(sign=>rs.filter(r=>r.celltype===k&&r.FDR<.05&&Math.sign(r.log2FC)===sign&&Math.abs(r.log2FC)>=.25).length)),max=Math.max(...counts.flat()),base=Y+H/2;
 line(X,base,X+W,base,ink);counts.forEach((d,i)=>{let x=X+(i+.5)*W/ct.length,bw=W/ct.length*.55;rect(x-bw/2,base-d[1]/max*H*.42,bw,d[1]/max*H*.42,C.div[2]);rect(x-bw/2,base,bw,d[0]/max*H*.42,C.div[0]);txt(ct[i].slice(0,5),x,h-17,8)});txt("DE genes",11,Y+H/2,8);return;}
 if(id===11){
 const xs=uniq(rs,"module").flatMap(m=>uniq(rs.filter(r=>r.module===m),"feature").map(f=>[m,f])),ys=uniq(rs,"celltype").flatMap(k=>uniq(rs,"group").map(g=>[k,g])),l=60,top=14,ww=w-l-12,hh=h-top-15;
 ys.forEach(([k,g],i)=>txt(k.slice(0,7)+" "+(g==="Control"?"C":"T"),l-4,top+(i+.5)*hh/ys.length,7,muted,"right"));xs.forEach(([m,f],i)=>{if(i%4===0)txt(m,l+(i+2)*ww/xs.length,6,8);ys.forEach(([k,g],j)=>{let r=rs.find(v=>v.module===m&&v.feature===f&&v.celltype===k&&v.group===g);rect(l+i*ww/xs.length,top+j*hh/ys.length,ww/xs.length-.6,hh/ys.length-.6,r?div(r.z):"#ddd")})});return;
 }
 if(id===13){let l=67,base=l+(w-l-20)/2,hh=h-28;line(base,10,base,h-18,ink,.8);rs.forEach((r,i)=>{let v=-Math.log10(r.FDR)*(r.direction==="Down"?-1:1),x=base+v/5*(base-l),y=8+(i+.5)*hh/rs.length,col=v<0?C.div[0]:C.div[2];line(base,y,x,y,col,1);dot(x,y,2+Math.sqrt(r.count)*.4,col);txt(r.term,l-5,y,8,muted,"right")});txt("Signed -log10(FDR)",base,h-7,9);return;}
 if(id===14||id===17){const gs=uniq(rs,"group"),ct=[...new Set(rs.flatMap(r=>[r.source,r.target]))],R=Math.min(w/gs.length*.32,h*.34),max=Math.max(...rs.map(r=>r.weight));gs.forEach((g,j)=>{const cx=w*(j+.5)/gs.length,cy=h*.49,point=k=>[cx+Math.cos(ct.indexOf(k)*2*Math.PI/ct.length-Math.PI/2)*R,cy+Math.sin(ct.indexOf(k)*2*Math.PI/ct.length-Math.PI/2)*R];txt(g,cx,8,10);rs.filter(r=>r.group===g).forEach(r=>{let [x,y]=point(r.source),[xx,yy]=point(r.target);c.beginPath();c.moveTo(x,y);c.quadraticCurveTo(cx,cy,xx,yy);c.strokeStyle=catColor(r.source);c.lineWidth=.5+r.weight/max*(id===17?7:2.3);c.globalAlpha=id===17?.42:.6;c.stroke();c.globalAlpha=1;if(id===14){const dx=xx-cx,dy=yy-cy,a=Math.atan2(dy,dx);polygon([[xx,yy],[xx-5*Math.cos(a-.5),yy-5*Math.sin(a-.5)],[xx-5*Math.cos(a+.5),yy-5*Math.sin(a+.5)]],catColor(r.source),null)}});ct.forEach(k=>{let [x,y]=point(k);if(id===17){let a=ct.indexOf(k)*2*Math.PI/ct.length-Math.PI/2;c.beginPath();c.arc(cx,cy,R+4,a-.30,a+.30);c.strokeStyle=catColor(k);c.lineWidth=6;c.stroke()}else dot(x,y,5,catColor(k),"#fff");let a=Math.atan2(y-cy,x-cx);txt(k.slice(0,9),cx+Math.cos(a)*(R+15),cy+Math.sin(a)*(R+15),7)});});return;}
}
function toast(s){const t=$("#toast");t.textContent=s;t.classList.add("show");clearTimeout(toast.timer);toast.timer=setTimeout(()=>t.classList.remove("show"),1800)}
async function copy(s){try{await navigator.clipboard.writeText(s);toast("已复制到剪贴板")}catch(e){const area=document.createElement("textarea");area.value=s;document.body.append(area);area.select();try{if(document.execCommand("copy"))toast("已复制到剪贴板");else toast("复制未成功，请手动复制")}catch{toast("复制未成功，请手动复制")}area.remove()}}
function el(tag,cls,text){let e=document.createElement(tag);if(cls)e.className=cls;if(text!==undefined)e.textContent=text;return e}
function renderThemes(){const out=$("#themes");out.replaceChildren();Object.entries(themes).forEach(([k,v])=>{const b=el("button","theme"+(k===state.theme?" on":""));b.setAttribute("aria-pressed",k===state.theme);const mini=el("span","mini");v.cat.slice(0,4).forEach(c=>{let i=el("i");i.style.background=c;mini.append(i)});b.append(mini,document.createTextNode(v.name));b.onclick=()=>{state.theme=k;renderThemes();renderGallery();renderPalettes();draw($("#heroPlot"),DATA[0],true);if(state.selected)draw($("#detailCanvas"),state.selected)};out.append(b)})}
function renderFilters(){const out=$("#filters");out.replaceChildren();["全部",...new Set(DATA.map(x=>x.category))].forEach(name=>{const b=el("button","filter"+(name===state.category?" on":""),name);b.setAttribute("aria-pressed",name===state.category);b.onclick=()=>{state.category=name;renderFilters();renderGallery()};out.append(b)})}
function renderGallery(){const grid=$("#grid");grid.replaceChildren();let q=state.query.trim().toLowerCase(),items=DATA.filter(d=>(state.category==="全部"||d.category===state.category)&&(!q||[d.title,d.id,d.category,d.summary].join(" ").toLowerCase().includes(q)));$("#count").textContent=items.length+" / "+DATA.length;$("#empty").hidden=items.length!==0;
 items.forEach(t=>{const b=el("button","plot-card"),fig=el("div","plot-canvas"),canvas=el("canvas");canvas.setAttribute("role","img");canvas.setAttribute("aria-label",t.title+"浏览器示例预览");fig.append(canvas);const body=el("div","card-body"),foot=el("div","card-foot");foot.append(el("span","","R · CSV"),el("b","","查看模板"));body.append(el("span","category",t.category),el("h3","",t.title),el("p","",t.summary),foot);b.append(fig,body);b.onclick=()=>openDetail(t);grid.append(b);if(state.page==="gallery")requestAnimationFrame(()=>{if(canvas.isConnected)draw(canvas,t)})})}
function paletteBox(title,description,cs){const box=el("article","pal-card"),sw=el("div","swatches"),hex=el("div","hexes");cs.forEach(c=>{const b=el("button","swatch");b.style.background=c;b.title="复制 "+c;b.setAttribute("aria-label","复制 "+c);b.onclick=()=>copy(c);sw.append(b);hex.append(el("span","",c))});box.append(el("h3","",title),el("p","",description),sw,hex);return box}
const palNames={atlas:"经典低饱和",myeloid:"单核 / 巨噬细胞",endothelial:"内皮细胞",neutrophil:"中性粒细胞",shanshui:"中国山水",macaron:"马卡龙",dopamine:"多巴胺",ink:"水墨",group_classic:"经典实验分组",group_jade:"青玉实验分组",diverging:"蓝白紫发散",diverging_deep:"深色发散",expression:"紫色表达",expression_z:"表达 Z-score",modules:"功能模块"};
const roleNames={categorical:"分类色板",group:"分组色板",diverging:"发散色阶",sequential:"连续色阶"};
function renderPalettes(){let role=$("#roles"),pg=$("#palGrid"),C=colors();role.replaceChildren();pg.replaceChildren();[["分类色","细胞类型、组织、功能模块",C.cat],["实验分组","对照组 / 处理组",C.group],["发散色阶","log2FC · NES · Z-score",C.div],["连续色阶","表达量 · 通讯强度",C.seq]].forEach(x=>role.append(paletteBox(...x)));Object.entries(PALETTES).forEach(([key,p])=>pg.append(paletteBox(palNames[key]||key,roleNames[p.role]||p.role,p.colors)));$("#paletteCount").textContent=Object.keys(PALETTES).length+" 套"}
function openDetail(t){state.selected=t;state.tab="code";$("#detailCategory").textContent=t.category;$("#detailTitle").textContent=t.title;$("#detailSummary").textContent=t.summary;$("#detailTheme").textContent="当前预览配色： "+colors().name+" · 浏览器示例";
 const root="gallery/single-cell/"+t.id;$("#downloadCSV").href=root+"/example.csv";$("#code").textContent=t.script.replace('style <- "atlas"','style <- "'+state.theme+'"'); if(openDetail.blob)URL.revokeObjectURL(openDetail.blob);openDetail.blob=URL.createObjectURL(new Blob([$("#code").textContent],{type:"text/plain;charset=utf-8"}));$("#downloadR").href=openDetail.blob;$("#downloadR").download="plot.R";
 $("#copyR").onclick=()=>copy($("#code").textContent);$("#copyCmd").onclick=()=>copy("Rscript single-cell/"+t.id+"/plot.R");
 const table=el("table"),head=el("thead"),tr=el("tr");t.columns.forEach(k=>tr.append(el("th","",k)));head.append(tr);table.append(head);const body=el("tbody");t.rows.slice(0,20).forEach(r=>{let tr=el("tr");t.columns.forEach(k=>tr.append(el("td","",r[k])));body.append(tr)});table.append(body);$("#dataTable").replaceChildren(table,el("p","hint","显示前 20 行 / "+t.rows.length+" 行"));setTab("code");$("#detail").showModal();requestAnimationFrame(()=>draw($("#detailCanvas"),t));
}
function setTab(tab){state.tab=tab;all(".code-tab").forEach(b=>b.classList.toggle("on",b.dataset.tab===tab));$("#code").hidden=tab!=="code";$("#dataTable").hidden=tab!=="data"}
function setPage(page){state.page=page;all(".nav").forEach(b=>{b.classList.toggle("on",b.dataset.page===page);b.setAttribute("aria-current",b.dataset.page===page?"page":"false")});$("#galleryPage").hidden=page!=="gallery";$("#palettesPage").hidden=page!=="palettes";if(page==="gallery")renderGallery();else renderPalettes()}
all(".nav").forEach(b=>b.onclick=()=>setPage(b.dataset.page));all(".code-tab").forEach(b=>b.onclick=()=>setTab(b.dataset.tab));$("#close").onclick=()=>$("#detail").close();$("#detail").addEventListener("close",()=>state.selected=null);$("#detail").addEventListener("click",e=>{if(e.target===$("#detail"))$("#detail").close()});$("#search").oninput=e=>{state.query=e.target.value;renderGallery()};
renderThemes();renderFilters();renderGallery();renderPalettes();requestAnimationFrame(()=>draw($("#heroPlot"),DATA[0],true));
let timer;window.addEventListener("resize",()=>{clearTimeout(timer);timer=setTimeout(()=>{if(state.page==="gallery")renderGallery();draw($("#heroPlot"),DATA[0],true);if(state.selected)draw($("#detailCanvas"),state.selected)},100)})
