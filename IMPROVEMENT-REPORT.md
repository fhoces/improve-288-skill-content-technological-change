# Improvement report: the skill content of technological change, Table VII

| | |
|---|---|
| Study | The Skill Content of Recent Technological Change: An Empirical Exploration |
| Authors | David H. Autor, Frank Levy and Richard J. Murnane, 2003 |
| Version used | Quarterly Journal of Economics 118(4), November 2003, 1279-1334, https://doi.org/10.1162/003355303322552801 (copy on the first author's page) |
| Census score before | 4 of 7: licensed software, needs Stata; also no code for the typed college-share coefficients |
| Census score after | 6 of 7; marks "our translation", "our code", "inputs as printed (benchmark 3.81, 1980 reference share, occupation coefficients)" |
| Date | 22 December 2026 |
| Done by | Claude Opus 5.6 (claude-opus-5-6); plan by Claude Fable 5.2; second check the same day by another agent on Claude Opus 5.6; under the census project's improvement protocol |
| Cost | 4.14 dollars at API list prices: 1.82 for the code and its checks and 2.32 for the second check, both of 22 December |

## 1. Summary
The authors published their data and scripts, but the scripts need Stata, and one workbook holds coefficients typed in with no script. This
repository translates the three scripts and the workbook formulas behind the main result to R, and adds the two missing regressions. The
chain now runs in free software from the authors' processed files to 2.29, the numerator of the paper's 60 percent. The denominator,
3.81, is still taken as printed. So are the coefficients by occupation and the 1980 college share (section 6 lists every typed value).

## 2. What the authors published
The first author's data archive page at MIT lists 14 files for this paper: scripts, logs and processed data for Tables 2 to 6 and Figures 1
and 2, two Excel workbooks, crosswalks and instructions. They were downloaded again on 22 December 2026. Not published:

- the script and log of the college-share regression by industry (cell K2 of the workbook names the log);
- the regression by occupation. Cell L2 names the log of the Table 6 script as its source. The log in the package, of July 2008, builds the
  college share and drops it without a regression;
- the workbook of the benchmark demand shift updated to 1998, which the authors' file calls AKK-Tab1&2-1998.xls;
- the raw Census, CPS and occupation dictionary files, and the code that turns them into the processed files.

No new search was made for this improvement. In November 2026 the journal's page refused the census project's script, and OSF and openICPSR answered with
errors.

Part of the benchmark can be traced. The same archive page has the workbook of the 1998 paper behind it (Autor, Katz and Krueger, "Computing
Inequality"). The census project recalculated that workbook on 2 December 2026. Its Table II gives 4.65 for 1980 to 1990 (4.651252 before rounding), the
value typed in cell P29. The 1990 to 1998 value, 2.76 in cell R29, is an update with no published source. The two enter the 3.81 with weights
10 and 8.

## 3. What was improved
All of it is in `improved/`.

- **Three Stata scripts in R.** `fig1.R` builds the percentiles of the 1960 task distribution and places every industry cell on them.
  `table5.R` gives the effect of computer use on task change within industries (column 5). `table6.R` gives the one within occupations (column 6).
  `stata_helpers.R` holds the Stata rules they need, such as weighted percentiles and single precision.
- **The two missing regressions.** `shares.R` regresses the college-equivalent share on the five task measures, by industry (1980) and by
  occupation (1984), as the article describes. The specification was written down before the first run (`out/share-regressions-spec.md`), with the authors' typed
  coefficients already known.
- **An unexplained number.** The factor 0.1826617 in the workbook has no source there. It is the weighted mean change in
  computer use across occupations, times ten per year, from 1984 to 1997. The note to Table VI prints it as 0.183.
- **The workbook in R.** `panel_e.R` holds the formulas of the cells on the chain, read from the file.

## 4. How it was checked
Run by the implementing agent, twice. A second agent then ran it from a copy in an empty folder, with the same outputs. It also recomputed the
chain in Python with its own code: 140 industries, 470 occupations, the eight coefficients, the factor, both share regressions and 2.2911 agree.

| Check | Result |
|---|---|
| Workbook formulas on the authors' typed values, six cells, ten digits | passed |
| Figure 1: 99 cutoffs for each of six measures against the authors' file | passed, exact |
| Figure 1: 12 percentile variables on 18,909 rows against the authors' file | passed, exact |
| Table 5: row counts, 140 industries, mean computer use change, four coefficients against the log | passed, all printed digits |
| Table 6: 2,604 rows, smoothed points, 470 occupations, four coefficients against the log | passed, all printed digits |
| Panel B of the workbook, columns 5 and 6, eight cells, six digits | passed |
| Factor 0.1826617 | passed, first of six tries allowed |
| Industry share regression, five coefficients against the typed values | passed, all printed digits |
| **Occupation share regression**, five coefficients against the typed values | **fell short**: one of five is equal, the others differ in the third or fourth digit (0.0057457 against 0.0057433 for the first) |
| Main output, column 7 | passed: 2.2911 against 2.29. With 3.8102 as printed, the ratio is 0.601 against 0.60 |

**The industry regression** follows the note to Table VII and footnotes 25 and 26: 1980 CPS data, 140 industries, five task measures in centiles, a
constant, college graduates plus half of those with some college. The article does not name the weights of this regression. It says that all
analyses are weighted by full-time equivalent hours (page 1292). Without weights the coefficients differ (0.0048736 against 0.0072051 for the
first).

**The occupation regression**, in the order it was done:

1. The main specification averages the college share over men and women. The plan proposed to start there.
2. Three alternatives were listed with it before the run. One uses the file's overall college share, as a line left in the authors' Table 6
   script does.
3. All were run once, together. The main specification missed. The authors' line gave all five typed values.
4. The rule set in advance let only the main specification replace the typed values. So the main output keeps the authors' typed occupation
   coefficients.

The result does not depend on it: 2.2911 with the typed values, 2.2912 with the main specification. All eight regressions are in
`out/share-regressions.tsv`.

## 5. What it does not do
- It does not compute the 3.81. The 60 percent is confirmed only through its numerator.
- It does not start from raw data. The processed files are used as the authors made them.
- It does not cover columns 1 to 4 of Table VII, Tables II to IV or Figure 2, nor the education groups of Table V and the added controls of
  Table VI.
- It takes no view on whether the method measures what computers did to demand.

Four observations on Table VII and the authors' workbook, recorded and not changed. The first concerns the main result. The others concern
Panel C, the observed task changes, which the main result does not use.

- **Panel E, formula.** The table note and page 1321 describe the change in the log ratio of college to other employment. The workbook (row 50)
  computes 100 times ln(s + d) minus ln(s - d), with s the 1980 share and d the yearly change. With the note's formula, columns 5, 6 and 7
  are 1.01, 0.66 and 1.68 in place of 1.39, 0.91 and 2.29, and 1.68 is 44 percent of 3.81. This repository follows the workbook, which gives the
  printed values.
- **Panel C, column 6, coefficients.** The note says that the intensive margin uses the occupation coefficients (workbook column L). Cells H28
  and H29 use the industry ones (column K), and give the printed -0.36, 0.27 and -0.09. In Panel D, cells H36 and H37 use column L. With column L the
  Panel C total is 0.72.
- **Panel C, column 5, routine tasks.** Cell G29 multiplies by K12 and K13. The other columns of that row use K13 and K14. With K13 and K14 the column total
  is 2.47 in place of 2.49. With this and the previous point together, "Total task" in Panel E, column 7, is 2.00 in place of 1.51.
- **Panel C, column 7, rows.** The printed 0.83 and 0.87 do not add to the printed 2.40. Cells I28 and I29 multiply by 1000/14 where the other
  columns multiply by 100. The total, cell I30, adds columns 5 and 6.

Figures in `out/panel-c-note.txt` and `out/main_output.txt`.

## 6. Choices the paper does not state
Full list in `out/choices.tsv`. The ones that matter:

- **Weights of the share regressions:** full-time equivalent employment by industry; the average 1984 and 1997 weight by occupation, which the workbook names.
- **Which industries make 140:** the 1980 file has 142. Codes 122 and 301 are left out, as in the authors' figure 1 script.

Values on the chain that are typed, not computed:

| Value | Cells | Source |
|---|---|---|
| Benchmark demand shift, 4.6513 (1980 to 1990) and 2.7588 (1990 to 1998) | P29, R29 | authors' workbook; the first equals Table II of the 1998 paper |
| 1980 employment shares: college 0.20902, some college 0.21973, together 0.31888 | O36, O37 | authors' workbook |
| Occupation coefficients 0.0057433, 0.0008877, -0.0030954, 0.0004854 | L11 to L14 | authors' workbook |

Two computed values are rounded as the authors round them: the mean change in computer use by industry (0.1983768 to 0.198) and the factor for
occupations (to 0.1826617). Without the first rounding the result is 2.2937.

How three open points are treated:

- the level before stays at 4: recomputing the authors' workbook alone does not count as a re-run;
- the occupation coefficients stay as printed in the main output, although the authors' own line gives all five;
- the 44 percent that the note's formula for Panel E would give is reported above and does not enter the comparison.

## 7. How to get the data
- **Authors' files:** free, no sign-in, on https://economics.mit.edu/people/faculty/david-h-autor/data-archive. The 14 files are 31 MB. This repository
  holds no data; `out/pkg-sha256-before.txt` has the checksums.
- **Benchmark workbook, updated to 1998:** not published, not obtained. The 1998 paper's workbook is on the same page
  (`akk-computing_tab2.xls`).
- **Raw data:** Census and CPS microdata are public. The occupation dictionary files and crosswalks were supplied to the authors privately.

## 8. How to run it
R 4.4.0 with haven 2.5.4 and readxl 1.4.3. Put the authors' files in `package/materials/` and each zip unpacked in `package/work/<name>/`. From the folder `improved/`:

    bash run.sh package

It takes under a minute. `out/main_output.txt` holds the main result. The workbook's formulas were read once with Wolfram Engine, which is not needed
to run the code.

## 9. Files
- `improved/`: the R code, `run.sh`, and `dta_types.py`, which reads the storage types of the Stata files.
- `improved/out/`: results of each step, the regression specification, choices and checksums.
