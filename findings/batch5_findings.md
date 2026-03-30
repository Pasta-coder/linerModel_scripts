# Batch 5: Late Fixes, Steps History, No-Intercept, coefTest

## S9.2 — coefTest with c argument

**Script:** [S9.2_coeftest_c_argument.m](../scripts/batch5/S9.2_coeftest_c_argument.m)
**Output:** [S9.2_coeftest_c_argument_output.txt](../outputs/batch5/S9.2_coeftest_c_argument_output.txt)

**Question:** Does coefTest accept a second argument c (nonzero null)?

**Finding:** `coefTest(mdl, L, c=-0.005)` works. Returns scalar double. `coefTest(mdl, L)` = default c=0.

**Architecture Action:** Implement both forms.

---

## S10.6 — Steps.History with Remove action

**Script:** [S10.6_steps_history_remove.m](../scripts/batch5/S10.6_steps_history_remove.m)
**Output:** [S10.6_steps_history_remove_output.txt](../outputs/batch5/S10.6_steps_history_remove_output.txt)

**Question:** What does a Remove entry look like in History?

**Finding:** `Action='Remove'`, `delDF=-1` (negative), FStat and pValue for the removed term. Terms column stores the updated Terms matrix after removal. TermName = name of removed term (char).

**Architecture Action:** Confirmed History format for both Add and Remove actions.

---

## S11.1 — No-intercept model disp format

**Script:** [S11.1_no_intercept_disp.m](../scripts/batch5/S11.1_no_intercept_disp.m)
**Output:** [S11.1_no_intercept_disp_output.txt](../outputs/batch5/S11.1_no_intercept_disp_output.txt)

**Question:** How does disp differ for no-intercept models?

**Finding:** Formula displays as `'MPG ~ Weight + Horsepower + Origin'` (no `'1 +'`). No `(Intercept)` row in Coefficients. Footer has ONLY 2 lines: `"Number of observations: N, Error degrees of freedom: DFE"` and `"Root Mean Squared Error: X.XX"`. R-squared line and F-statistic line are **ABSENT**. However, `mdl.Rsquared` and `mdl.SST` properties still exist on the object.

**Architecture Action:** Implement conditional footer in `disp.m`. If `HasIntercept=false`: omit R-squared and F-statistic lines.

---

## S11.2 — stepwiselm Intercept=false (numeric data)

**Script:** [S11.2_stepwiselm_intercept_numeric.m](../scripts/batch5/S11.2_stepwiselm_intercept_numeric.m)
**Output:** [S11.2_stepwiselm_intercept_numeric_output.txt](../outputs/batch5/S11.2_stepwiselm_intercept_numeric_output.txt)

**Question:** Does stepwiselm Intercept=false work?

**Finding:** With numeric-only data: works. `HasIntercept=0`, formula = `'y ~ x'`. `'y ~ x - 1'` as starting model also works. stepwiselm S6.7 failure (ignored) was specific to carbig categorical data.

**Architecture Action:** Support `Intercept=false` in stepwiselm. Edge case with categorical data noted for post-GSoC investigation.

---
