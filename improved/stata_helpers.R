# R versions of the Stata commands the authors' scripts use.
suppressMessages(library(haven))
# Stata keeps new variables in single precision by default: fl() rounds a number the same way.
fl <- function(x){ x <- as.double(x); y <- readBin(writeBin(x, raw(), size=4), "double", n=length(x), size=4); y[is.na(x)] <- NA; y }
dta <- function(f) as.data.frame(zap_formats(zap_labels(zap_label(read_dta(f)))))
# egen X = sum(e), by(g): missing counts as zero, result in single precision
esum <- function(e, ...){ e[is.na(e)] <- 0; fl(ave(e, ..., FUN=sum)) }
# pctile p = x [aw=w], n(100): with W the total weight and P = W*k/100, the first value whose cumulative weight
# passes P; when the cumulative weight equals P exactly, the mean of that value and the next.
wpctile <- function(x, w, n=100){
  k <- !is.na(x) & !is.na(w) & w>0; x <- x[k]; w <- w[k]; o <- order(x); x <- x[o]
  cw <- cumsum(w[o]); cw <- cw/cw[length(cw)]
  fl(sapply(seq_len(n-1)/n, function(p){
    e <- which(abs(cw-p) < 1e-12); if(length(e)) return((x[e[1]]+x[e[1]+1])/2)
    x[which(cw>p)[1]] }))
}
# The authors' smoothing loop: within a run of equal cutoffs, interpolate between the last value of the run and
# the value before the run, going from the highest centile down. The first centile is never changed.
smooth_ties <- function(p){
  n <- length(p); q <- integer(n)
  for(i in seq_len(n)[-1]) if(i<n && p[i]==p[i+1]) q[i] <- q[i-1]+1L
  s <- p
  for(i in n:1) if(q[i]>0) s[i] <- fl(s[i+1]-(s[i+1]-s[i-q[i]])/(q[i]+1))
  s
}
# xtile q = x, cutpoints(c): 1 + the number of cutoffs strictly below x (upper bound of each class is closed)
xtile_cut <- function(x, cut){ cut <- sort(cut); r <- findInterval(x, cut, left.open=TRUE)+1L; r[is.na(x)] <- NA; r }
sig <- function(x, k=7) formatC(x, digits=k, format="g", flag="#")
check <- function(label, got, want, digits=7){
  ok <- signif(got,digits)==signif(want,digits)
  cat(sprintf("%-46s ours %-16s authors %-16s %s\n", label, formatC(got,digits=10,format="g"), formatC(want,digits=10,format="g"), ifelse(ok,"SAME","DIFFERENT")), sep="")
  invisible(ok)
}
