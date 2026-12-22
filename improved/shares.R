# The two regressions the package lacks, written from the article (equation 17, footnotes 25 and 26, note to Table VII),
# and the factor 0.1826617. Specification: out/share-regressions-spec.md, written before the first run.
# Usage: Rscript shares.R <package folder> <output folder> <code folder>   (after fig1.R and table6.R)
a <- commandArgs(TRUE); PKG <- a[1]; OUT <- a[2]; source(file.path(a[3],"stata_helpers.R")); library(readxl)
x <- as.data.frame(suppressMessages(read_excel(file.path(PKG,"materials/Tab7-New-DemandShift.xls"),sheet="Demand-Shift-Centiles",col_names=FALSE,range="A1:S60",col_types="text")))
K <- as.numeric(x[11:15,11]); L <- as.numeric(x[11:15,12]); V <- c("math","dcp","sts","finger","ehf")
d <- readRDS(file.path(OUT,"inddot77means6098-centiles-ours.rds")); d <- d[d$year==80&d$sex==0&d$edcat==0,]; d$eq <- d$clp+.5*d$smc
o <- readRDS(file.path(OUT,"table6-data.rds")); o <- o[o$sex==0,]; o$eq <- o$clp84gen+.5*o$smc84gen; o$eq0 <- o$clp84+.5*o$smc84
fit <- function(d,y,p,w){ m<-lm(d[[y]]~.,data=d[,paste0(p,V)],weights=w); c(unname(coef(m)[-1]),n=nobs(m),r2=summary(m)$r.squared) }
i <- !(d$ind6090 %in% c(122,301)); d1<-d[i,]; o7<-o[o$year==77,]; o9<-o[o$year==91,]
r <- rbind(fit(d1,"eq","mq",d1$lswt), fit(d1,"eq","mq",rep(1,nrow(d1))), fit(d,"eq","mq",d$lswt), fit(d1,"eq","q",d1$lswt),
           fit(o7,"eq","mq",o7$wt8497gen), fit(o7,"eq0","mq",o7$wt8497gen), fit(o7,"eq","mq",o7$wt84gen), fit(o9,"eq","mq",o9$wt8497gen))
colnames(r) <- c(V,"n","r2")
t <- data.frame(regression=rep(c("industry","occupation"),each=4), specification=c("main","no weights","142 industries","qX for mqX","main","clp84 smc84","weights wt84gen","1991 tasks"), r)
t <- rbind(t, data.frame(regression=c("industry","occupation"),specification="typed by the authors",rbind(setNames(K,V),setNames(L,V)),n=c(140,470),r2=NA))
t$all_five_equal <- sapply(seq_len(nrow(t)),function(j) all(round(unlist(t[j,V]),7)==round(if(t$regression[j]=="industry") K else L,7)))
print(format(t,digits=5,scientific=FALSE)); write.table(t,file.path(OUT,"share-regressions.tsv"),sep="\t",quote=FALSE,row.names=FALSE)
g <- function(w,k) weighted.mean(o$duse8497gen[k],o[[w]][k]); k0 <- rep(TRUE,nrow(o)); k1 <- o$year==91; found <- NA
for(k in 1:6){ w<-c("wt8497gen","wt84gen","wt97gen")[(k-1)%%3+1]; v<-g(w,if(k<=3) k0 else k1); cat("factor try",k,w,format(v,digits=10),"\n")
  if(round(v,7)==0.1826617){ cat("equals 0.1826617 at 7 decimals\n"); found<-v; break } }
saveRDS(list(K=unname(r[1,1:5]),L=unname(r[5,1:5]),Kmatch=t$all_five_equal[1],Lmatch=t$all_five_equal[5],factor=found),file.path(OUT,"shares.rds"))
