# Translation of TabWithinOccChanges-7791-centiles-gen-8497_table6.do, regressions "*1" of panels A to D (column 6).
# Usage: Rscript table6.R <package folder> <output folder> <code folder>
a <- commandArgs(TRUE); PKG <- a[1]; OUT <- a[2]; source(file.path(a[3],"stata_helpers.R"))
g <- function(f) dta(file.path(PKG,"work/table6",f)); V <- c("math","dcp","sts","finger","ehf")
one <- function(f,year,gen){ d<-g(f); data.frame(occ8090=d$occ8090, year=year, sex=if(gen) 1+d$female else 0, d[,V]) }
d <- rbind(one("dot77-8090-gen.dta",77,TRUE),one("dot91-8090-gen.dta",91,TRUE),one("dot77-8090.dta",77,FALSE),one("dot91-8090.dta",91,FALSE))
d <- merge(d, g("oct8497means-gen.dta"), by=c("occ8090","sex")); d <- d[order(d$occ8090,d$sex,d$year),]
cat("Rows after the merge (log 2604):", nrow(d), "\n")
u <- d$year==77 & d$sex!=0; det <- d$sex!=0; n <- c()
for(v in V){
  p <- wpctile(d[[v]][u], d$wt84[u]); s <- smooth_ties(p); n[v] <- sum(p!=s); q <- xtile_cut(d[[v]], s)
  m <- fl(esum(q*d$wt84*det,d$occ8090,d$year)/esum(d$wt84*det,d$occ8090,d$year)); m[det] <- q[det]
  stopifnot(!anyNA(m)); d[[paste0("q",v)]]<-q; d[[paste0("mq",v)]] <- m
  l <- c(NA,m[-length(m)]); l[!duplicated(paste(d$occ8090,d$sex))] <- NA; d[[paste0("d",v)]] <- fl(10*fl(m-l)/14) }
cat("Smoothed points (log 13 12 12 10 11):", n, "\n")
for(y in c("84","97")){ w <- d[[paste0("wt",y)]]; wg <- esum(w*det,d$occ8090); wg[det] <- fl(w)[det]
  for(x in c("fem","clp","smc","hsg","hsd","ed","use")){ z<-d[[paste0(x,y)]]; zz<-esum(z*w*det,d$occ8090)
    zz[det]<-z[det]; zz[!det]<-fl(zz/wg)[!det]; d[[paste0(x,y,"gen")]]<-zz }
  d[[paste0("wt",y,"gen")]] <- wg }
for(x in c("wt84","wt97","wt84gen","wt97gen")){ z<-d[[x]]/esum(d[[x]],d$sex,d$year); d[[x]] <- if(grepl("gen",x)) fl(z) else z }
d$wt8497 <- fl((d$wt84+d$wt97)/2); d$wt8497gen <- fl((d$wt84gen+d$wt97gen)/2)
d$duse8497 <- fl((d$use97-d$use84)*10/13); d$duse8497gen <- fl((d$use97gen-d$use84gen)*10/13)
want <- c(math=2.941241, dcp=5.702478, sts=-18.18261, finger=1.73628); k <- d$sex==0 & d$year==91
co <- sapply(names(want), function(v) unname(coef(lm(d[[paste0("d",v)]]~d$duse8497gen,weights=d$wt8497gen,subset=k))[2]))
cat("Observations (log 470):", sum(k & !is.na(d$dmath)), "\n"); for(v in names(want)) check(paste("Table 6 coefficient,",v), co[v], want[v])
saveRDS(co,file.path(OUT,"table6.rds")); saveRDS(d,file.path(OUT,"table6-data.rds"))
