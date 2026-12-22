# The two share regressions: specification written down before any run (Tue Dec 22 11:57:54 PST 2026)
Both: the college-equivalent share (college or more, plus half of some college) on the five task measures in centiles and a constant.
Main specification, industries (column K of the workbook): 1980 MORG (year 80), overall row of each industry, share = clp + 0.5 smc,
tasks mqmath mqdcp mqsts mqfinger mqehf, 140 industries (122 and 301 out, as in the figure 1 script; the file has 142 in 1980),
weighted by full-time equivalent employment (lswt): the paper says its analyses use these weights.
Main specification, occupations (column L): 1984 October CPS, overall row of 470 occupations, share = clp84gen + 0.5 smc84gen,
tasks of the 1977 DOT (year 77), weighted by wt8497gen (named in cell L2).
Fixed list of alternatives, each one change from the main specification, all run and all reported:
industries: (2) no weights; (3) 142 industries; (4) qX, the centile of the industry's mean task, in place of mqX, the mean centile.
occupations: (2) share from clp84 and smc84 as in the authors' leftover line; (3) weights wt84gen; (4) tasks of the 1991 DOT.
Factor 0.1826617: weighted mean of duse8497gen over overall rows with wt8497gen, wt84gen, wt97gen, then the same on the 470 regression rows.
Rule: only the main specification can replace the typed coefficients, and only if all five equal the printed digits. If it does not,
the typed values are kept as printed. No other specification is tried, and none is adopted because it fits.
