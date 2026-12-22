# Improvement of "The Skill Content of Recent Technological Change: An Empirical Exploration" (Autor, Levy and Murnane)

Quarterly Journal of Economics 118(4), November 2003, 1279-1334.

**What was improved, and how it was checked: see the report, [IMPROVEMENT-REPORT.md](IMPROVEMENT-REPORT.md).**

This repository holds one improvement made by the census of quantitative analyses of AI and the US economy: R code that recomputes
the main result of the paper (Table VII, Panel E, column 7: 2.29, which is 60 percent of the printed 3.81) from the processed files
the authors published. The authors' scripts need Stata, and the coefficients of the two share regressions were typed into a workbook
with no script. The code here translates the scripts and adds the missing regressions. Everything is in `improved/`. It holds none of
the authors' materials and no input data.

## Where to get the original materials

- **The paper**: https://doi.org/10.1162/003355303322552801 (a copy is on the first author's page).
- **The authors' files** (free, no sign-in): the 14 downloads of the paper's entry on
  https://economics.mit.edu/people/faculty/david-h-autor/data-archive. They are scripts, logs and processed data for Tables 2 to 6 and
  Figures 1 and 2, two Excel workbooks (the code reads `Tab7-New-DemandShift.xls`), crosswalks and instructions, 31 MB in all.
  `improved/out/pkg-sha256-before.txt` lists the checksum of each file as posted and as unpacked.
- **Not published by the authors**: the script of the college-share regressions, the workbook of the benchmark demand shift updated to
  1998, and the raw Census, CPS and occupation dictionary files. The benchmark 3.81, the 1980 reference share and the coefficients by
  occupation are taken as printed. Section 6 of the report lists them.
- **Stata**: not needed.

## Running

R 4.4.0 with `haven` and `readxl`. Put the authors' files in `improved/package/materials/` and each zip unpacked in
`improved/package/work/<name>/`. From `improved/`:

    bash run.sh package

It takes under a minute. The main result is in `improved/out/main_output.txt`. `dta_types.py` (Python 3) only lists the storage types
of the Stata files and is not needed for the run.
