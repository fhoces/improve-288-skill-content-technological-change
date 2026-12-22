# The Skill Content of Recent Technological Change: the last table in R

R code that recomputes the main result of Autor, Levy and Murnane (2003), Table VII, Panel E, column 7: computerization predicts a
demand shift toward college-educated labor of 2.29 a year (100 times log change), 60 percent of the 3.81 estimated for 1980 to 1998.
The code starts from the processed files the authors published. The 3.81 is taken as the authors print it.

Read [../IMPROVEMENT-REPORT.md](../IMPROVEMENT-REPORT.md) for what was added, the checks and the limits.

## Run it
1. Install R (4.4.0 was used) with `haven` (2.5.4) and `readxl` (1.4.3).
2. Download the 14 files of the paper's entry on https://economics.mit.edu/people/faculty/david-h-autor/data-archive into
   `package/materials/` (inside this folder). Unpack each zip into its own folder: `package/work/table5/`, `package/work/fig1/` and so on.
3. From this folder: `bash run.sh package`

It takes under a minute. Results go to `out/`, the main one to `out/main_output.txt`.
