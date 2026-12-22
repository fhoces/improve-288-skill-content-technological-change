# The workbook's formulas on the chain of Table VII, Panel E, column 7 (cells as read from the workbook).
# Usage: Rscript panel_e.R <package folder> <output folder> <code folder>
a <- commandArgs(TRUE); PKG <- a[1]; OUT <- a[2]; source(file.path(a[3],"stata_helpers.R")); library(readxl)
x <- as.data.frame(suppressMessages(read_excel(file.path(PKG,"materials/Tab7-New-DemandShift.xls"),sheet="Demand-Shift-Centiles",col_names=FALSE,range="A1:S60",col_types="text")))
cell <- function(ref) as.numeric(x[as.integer(gsub("\\D","",ref)), match(gsub("\\d","",ref),LETTERS)]); cells <- function(col,r) sapply(paste0(col,r),cell,USE.NAMES=FALSE)
panel_e <- function(G,H,K,L,O36,O37,P29,R29){
  s <- O36+0.5*O37                                         # N50 = O38
  G38 <- 100*(G[3]*K[3]+G[4]*K[4]) + 100*(G[1]*K[1]+G[2]*K[2]); H38 <- 100*(H[3]*L[3]+H[4]*L[4]) + 100*(H[1]*L[1]+H[2]*L[2])
  sh <- function(z) 100*(log(s+z/1000)-log(s-z/1000)); I45 <- (P29*10+R29*8)/18
  c(G38=G38,H38=H38,G50=sh(G38),H50=sh(H38),I50=sh(G38)+sh(H38),I45=I45,ratio=(sh(G38)+sh(H38))/I45) }
K <- cells("K",11:14); L <- cells("L",11:14); fixed <- list(O36=cell("O36"),O37=cell("O37"),P29=cell("P29"),R29=cell("R29"))
run <- function(G,H,K,L) do.call(panel_e,c(list(G,H,K,L),fixed))
cat("1. Workbook arithmetic on the authors' typed values\n"); r0 <- run(cells("G",20:23),cells("H",20:23),K,L)
for(n in names(r0)[1:6]) check(n,r0[n],cell(n),10)
cat("\n2. Panel B from the translated regressions\n"); t5 <- readRDS(file.path(OUT,"table5-own.rds")); t6 <- readRDS(file.path(OUT,"table6.rds")); s <- readRDS(file.path(OUT,"shares.rds"))
fac <- if(is.na(s$factor)) 0.1826617 else round(s$factor,7)
G <- unname(t5$coef)*round(t5$mean,3); H <- unname(t6)*fac
for(i in 1:4){ check(paste0("G",19+i),G[i],cell(paste0("G",19+i)),6); check(paste0("H",19+i),H[i],cell(paste0("H",19+i)),6) }
cat("\n3. Main output\n"); K1 <- if(s$Kmatch) s$K else K; L1 <- if(s$Lmatch) s$L else L
cat("Industry share coefficients:", if(s$Kmatch) "our regression" else "as printed by the authors","\nOccupation share coefficients:", if(s$Lmatch) "our regression" else "as printed by the authors", "\n")
r1 <- run(G,H,K1,L1); print(signif(r1,8)); cat(sprintf("Numerator %.4f against 2.29 (%.2f percent off, inside 2.20 to 2.38: %s)\nDenominator %.4f as printed by the authors, against 3.81\nRatio %.4f against 0.60\n",r1["I50"],100*(r1["I50"]/2.29-1),r1["I50"]>=2.2&r1["I50"]<=2.38,r1["I45"],r1["ratio"]))
cat("\n4. The same with our own share coefficients (for information; not the main output)\n")
print(signif(rbind("our industry, our occupation"=run(G,H,s$K,s$L),"our industry, typed occupation"=run(G,H,s$K,L),"typed industry, our occupation"=run(G,H,K,s$L)),6))
cat("\n5. Columns 5, 6 and 7 with the table note's formula, change in ln(share/(1-share)), in place of the workbook's, and the ratio of column 7 to the denominator:", {z<-fixed$O36+.5*fixed$O37; e<-r1[c("G38","H38")]/1000; v<-100*(qlogis(z+e)-qlogis(z)); round(c(v,sum(v),sum(v)/r1["I45"]),4)}, "\n")
cat("\n6. Column 7 without rounding the mean change in computer use to three digits:", round(run(unname(t5$coef)*t5$mean,H,K1,L1)["I50"],4), "\n")
