# Off the main result: Panel C of the workbook (observed task changes) with the coefficients its cells use, and with
# those the note to Table VII describes. Usage: Rscript panel_c_note.R <package folder> <output folder> <code folder>
a <- commandArgs(TRUE); suppressMessages(library(readxl))
x <- as.data.frame(suppressMessages(read_excel(file.path(a[1],"materials/Tab7-New-DemandShift.xls"),sheet="Demand-Shift-Centiles",col_names=FALSE,range="A1:S60",col_types="text")))
col <- function(l,r) as.numeric(x[r,match(l,LETTERS)]); K<-col("K",11:14); L<-col("L",11:14); G<-col("G",11:14); H<-col("H",11:14); s<-col("O",36)+.5*col("O",37)
f <- function(z) 100*(log(s+z/1000)-log(s-z/1000))
cells <- c(100*(G[1]*K[1]+G[2]*K[2]+G[3]*K[2]+G[4]*K[3]), 100*sum(H*K)); note <- c(100*sum(G*K), 100*sum(H*L))
r <- rbind("as the cells compute it"=c(cells,sum(cells),f(cells),sum(f(cells))),"values saved in cells G30 H30 I30 G49 H49 I49"=c(col("G",30),col("H",30),col("I",30),col("G",49),col("H",49),col("I",49)),
 "as the table note describes it"=c(note,sum(note),f(note),sum(f(note))))
colnames(r) <- c("C col5","C col6","C col7","E col5","E col6","E col7"); print(round(r,4))
cat("\nPanel C, column 7, by row (nonroutine, routine): columns 5 + 6:", round(c(col("G",28)+col("H",28),col("G",29)+col("H",29)),4),
 " cells I28 and I29:", round(c(col("I",28),col("I",29)),4), " (their formulas multiply by 1000/14, not 100)\n")
