# Translation of quantdotmeans-cen60basis_fig1.do (the DOT-1977 part): 1960 task percentiles, then every
# industry-education-sex-year cell placed on them. Usage: Rscript fig1.R <package folder> <output folder> <code folder>
a <- commandArgs(TRUE); PKG <- a[1]; OUT <- a[2]; source(file.path(a[3],"stata_helpers.R"))
f1 <- function(f) file.path(PKG,"work/fig1",f)
V <- c("math","dcp","sts","finger","ehf","st_rt")
addst <- function(d){
  d$st_math<-fl(5+(d$math-3.608106)/1.095688); d$st_dcp<-fl(5+(d$dcp-2.396382)/1.861298)
  d$st_sts<-fl(5+(d$sts-4.530846)/2.157146); d$st_finger<-fl(5+(d$finger-3.783186)/.7664005)
  d$st_ehf<-fl(5+(d$ehf-1.367273)/.8146147)
  d$st_sum<-fl(d$st_dcp+d$st_math+d$st_finger+d$st_sts+d$st_ehf)
  d$st_rt<-fl(100*(d$st_finger+d$st_sts)/d$st_sum); d }
raw <- dta(f1("inddotmeans6098-gen-77.dta"))
# First block: cutoffs from the 1960 detailed cells
d <- addst(subset(raw, edcat!=0 & sex!=0 & !(ind6090 %in% c(122,301))))
b <- d[d$year==59,]; b$normwt <- fl(b$lswt/esum(b$lswt, rep(1,nrow(b))))
cut <- data.frame(centile=1:99); n <- c()
for(v in V){ p<-wpctile(b[[v]],b$normwt); s<-smooth_ties(p); n[v]<-sum(p!=s); cut[[paste0("cen",v)]]<-s }
cat("Smoothed points (log: 8 10 8 9 7 8):", n, "\n")
ship <- dta(f1("centiles-cen60basis.dta"))
cat("Cutoffs equal to the shipped file, of 99:\n"); print(sapply(names(cut)[-1], function(v) sum(cut[[v]]==ship[[v]])))
bad <- lapply(names(cut)[-1], function(v){k<-which(cut[[v]]!=ship[[v]]); if(length(k)) data.frame(v,centile=k,ours=cut[[v]][k],ship=ship[[v]][k])})
print(do.call(rbind,bad),digits=9)
# Second block: the full file on those cutoffs
quantilize <- function(cut){
  d <- addst(raw); det <- d$sex!=0 & d$edcat!=0
  for(v in V){
    q <- xtile_cut(d[[v]], cut[[paste0("cen",v)]]); m <- rep(NA_real_,nrow(d))
    for(g in 1:3){
      k <- list(d$edcat==0&d$sex==0, d$edcat==0&d$sex!=0, d$edcat!=0&d$sex==0)[[g]]
      by <- list(d$ind6090, d$year, if(g==1) rep(0,nrow(d)) else if(g==2) d$sex else d$edcat)
      tq <- esum(q*d$lswt*det, by[[1]],by[[2]],by[[3]]); tw <- esum(d$lswt*det, by[[1]],by[[2]],by[[3]])
      m[k] <- fl(tq/tw)[k] }
    m[det] <- q[det]; d[[paste0("q",v)]] <- q; d[[paste0("mq",v)]] <- m }
  d }
ours <- quantilize(cut)
sh <- dta(f1("inddot77means6098-centiles-cen60basis.dta"))
key <- function(d) paste(d$ind6090,d$year,d$edcat,d$sex)
stopifnot(!anyDuplicated(key(sh)), setequal(key(sh),key(ours))); sh <- sh[match(key(ours),key(sh)),]
cat("Rows:", nrow(ours), "\n")
res <- do.call(rbind,lapply(c(paste0("q",V),paste0("mq",V)),function(v){x<-ours[[v]];y<-sh[[v]]
  data.frame(variable=v,rows=length(x),same=sum(x==y,na.rm=TRUE)+sum(is.na(x)&is.na(y)),largest_difference=max(abs(x-y),na.rm=TRUE),
   largest_1980_98_overall=max(abs(x-y)[ours$year%in%c(80,98)&ours$sex==0&ours$edcat==0],na.rm=TRUE))}))
print(res); write.table(res,file.path(OUT,"fig1-check.tsv"),sep="\t",quote=FALSE,row.names=FALSE)
saveRDS(ours, file.path(OUT,"inddot77means6098-centiles-ours.rds")); write.csv(cut,file.path(OUT,"cutoffs-ours.csv"),row.names=FALSE)
