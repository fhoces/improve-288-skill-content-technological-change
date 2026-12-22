# Translation of dot77-use8098-centiles-cen60basis_table5.do with parameters 0 0 (column 5, extensive margin).
# Usage: Rscript table5.R <package folder> <output folder> <code folder> [percentile file made by fig1.R]
a <- commandArgs(TRUE); PKG <- a[1]; OUT <- a[2]; source(file.path(a[3],"stata_helpers.R")); own <- length(a)>3
d <- if(own) readRDS(a[4]) else dta(file.path(PKG,"work/table5/inddot77means6098-centiles-cen60basis.dta"))
cat("Percentile file:", if(own) "made by fig1.R" else "shipped", "\nRows read:", nrow(d), "\n")
d <- d[d$ind6090!=332,]
d$lswt <- esum(d$lswt*(d$edcat!=0)*(d$sex!=0), d$ind6090, d$year)
n<-nrow(d); d <- d[d$sex==0,]; cat("Dropped, sex (log 12555):", n-nrow(d), "\n")
n<-nrow(d); d <- d[d$edcat==0,]; cat("Dropped, education (log 5079):", n-nrow(d), "\n")
n<-nrow(d); d <- d[d$year %in% c(80,98),]; cat("Dropped, years (log 991):", n-nrow(d), "\n")
n<-nrow(d); d <- d[complete.cases(d[,c("use84","use89","use93","use97")]),]; cat("Dropped, computer use missing (log 4):", n-nrow(d), "\n")
d <- d[ave(d$ind6090,d$ind6090,FUN=length)==2,]
d$duse <- fl(10*(d$use97-d$use84)/13); d <- d[order(d$ind6090,d$year),]
mean98 <- weighted.mean(d$duse[d$year==98], d$lswt[d$year==98]); check("Mean change in computer use, 1998 weights", mean98, .1983768)
A <- d[d$year==80,]; B <- d[d$year==98,]; stopifnot(all(A$ind6090==B$ind6090))
wA <- fl(A$lswt/fl(sum(A$lswt))); wB <- fl(B$lswt/fl(sum(B$lswt))); w <- fl((wA+wB)/2)
want <- c(mqmath=12.94974, mqdcp=15.97392, mqsts=-15.83795, mqfinger=-14.31845)
co <- sapply(names(want), function(v){ y <- fl(10*fl(B[[v]]-A[[v]])/18); unname(coef(lm(y~B$duse,weights=w))[2]) })
cat("Observations (log 140):", nrow(B), "\n"); for(v in names(want)) check(paste("Table 5 coefficient,",v), co[v], want[v])
saveRDS(list(coef=co,mean=mean98),file.path(OUT,if(own)"table5-own.rds" else "table5-shipped.rds"))
