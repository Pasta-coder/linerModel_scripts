# Batch 4: fitlm Inputs, stepwiselm, addTerms/step, disp

## S5.1 — fitlm with numeric matrix input

**Script:** [S5.1_fitlm_numeric_matrix.m](../scripts/batch4/S5.1_fitlm_numeric_matrix.m)
**Output:** [S5.1_fitlm_numeric_matrix_output.txt](../outputs/batch4/S5.1_fitlm_numeric_matrix_output.txt)

**Question:** Auto-generated variable names? Formula format?

**Finding:** Auto-names: `x1, x2, x3` (lowercase x). Formula: `'y ~ 1 + x1 + x2 + x3'`. VarNames replaces all variables including response.

**Architecture Action:** Use `sprintf('x%d', i)` for auto-naming numeric inputs.

---

## S5.2 — fitlm modelspec shorthand strings

**Script:** [S5.2_fitlm_modelspec_shorthands.m](../scripts/batch4/S5.2_fitlm_modelspec_shorthands.m)
**Output:** [S5.2_fitlm_modelspec_shorthands_output.txt](../outputs/batch4/S5.2_fitlm_modelspec_shorthands_output.txt)

**Question:** What does each shorthand expand to?

**Finding:** `constant` → `'y ~ 1'`. `linear` → `'y ~ 1 + x1 + x2'`. `interactions` → `'y ~ 1 + x1*x2'` (uses `*` not individual `:` terms). `quadratic` → `interactions + x1^2 + x2^2`. `purequadratic` → `linear + x1^2 + x2^2` (no cross-terms).

**Architecture Action:** Implement `lm_shorthand_to_formula.m` to expand all five strings to full Wilkinson formulas before calling parseWilkinsonFormula.

---

## S5.3 — Exclude argument

**Script:** [S5.3_fitlm_exclude.m](../scripts/batch4/S5.3_fitlm_exclude.m)
**Output:** [S5.3_fitlm_exclude_output.txt](../outputs/batch4/S5.3_fitlm_exclude_output.txt)

**Question:** Logical vector or index vector — both work?

**Finding:** Both produce identical results. `Excluded` column in ObservationInfo reflects the exclusions.

**Architecture Action:** Accept both forms. Convert index to logical mask internally.

---

## S5.4 — Weights (WLS MSE formula)

**Script:** [S5.4_fitlm_weights_wls.m](../scripts/batch4/S5.4_fitlm_weights_wls.m)
**Output:** [S5.4_fitlm_weights_wls_output.txt](../outputs/batch4/S5.4_fitlm_weights_wls_output.txt)

**Question:** What is the WLS MSE formula?

**Finding:** `MSE = sum(w .* r.²) / DFE`. Confirmed match.

**Architecture Action:** Use element-wise WLS: `Xw = X .* sqrt(w)`, `yw = y .* sqrt(w)`. MSE formula confirmed.

---

## S5.5 — Rank deficiency

**Script:** [S5.5_fitlm_rank_deficiency.m](../scripts/batch4/S5.5_fitlm_rank_deficiency.m)
**Output:** [S5.5_fitlm_rank_deficiency_output.txt](../outputs/batch4/S5.5_fitlm_rank_deficiency_output.txt)

**Question:** Error or warning? What do dropped coefficient rows look like?

**Finding:** Warning (not error): `'Regression design matrix is rank deficient to within machine precision.'` Dropped coefficient row: `Estimate=0, SE=0, tStat=NaN, pValue=NaN`. SE is **0** (not NaN). `NumEstimatedCoefficients = rank(X)`.

**Architecture Action:** Fix V3 proposal. SE=0 for rank-dropped terms (not NaN as claimed).

---

## S5.6 — fitlm formula string with numeric input

**Script:** [S5.6_formula_numeric_input.m](../scripts/batch4/S5.6_formula_numeric_input.m)
**Output:** [S5.6_formula_numeric_input_output.txt](../outputs/batch4/S5.6_formula_numeric_input_output.txt)

**Question:** Can you pass a formula string when X is numeric matrix?

**Finding:** Yes. `fitlm(X, y, 'y ~ x1 + x2')` works (only uses x1,x2, ignores x3). VarNames arg works. Shorthand works.

**Architecture Action:** Confirmed. Formula string valid for numeric input.

---

## S5.8 — Char/cellstr/categorical detection

**Script:** [S5.8_char_categorical_detection.m](../scripts/batch4/S5.8_char_categorical_detection.m)
**Output:** [S5.8_char_categorical_detection_output.txt](../outputs/batch4/S5.8_char_categorical_detection_output.txt)

**Question:** How does fitlm detect categorical variables?

**Finding:** char matrix → auto-detected, IsCategorical=1. cellstr → auto-detected. Numeric → treated as continuous; needs CategoricalVars to force categorical treatment. Reference for numeric CategoricalVars = first value numerically (g_2, g_3 → g_1 is reference).

**Architecture Action:** Octave: parseWilkinsonFormula auto-detects cellstr. For char input: convert to cellstr. For numeric: convert to cellstr (e.g. `cellstr(num2str(g_col))`).

---

## S5.9 — No-intercept model

**Script:** [S5.9_no_intercept.m](../scripts/batch4/S5.9_no_intercept.m)
**Output:** [S5.9_no_intercept_output.txt](../outputs/batch4/S5.9_no_intercept_output.txt)

**Question:** How to suppress intercept? What formulas work?

**Finding:** `Intercept=false` parameter: works. `'y ~ -1 + x1'` formula: works. `'y ~ 0 + x1'` formula: **INVALID** (error). No-intercept formula display: `'y ~ x1 + x2'` (no `'0'` or `'-1'`).

**Architecture Action:** Support `Intercept` param and `-1` formula notation. Do not support `0 +` notation.

---

## S6.1 — stepwiselm defaults

**Script:** [S6.1_stepwiselm_defaults.m](../scripts/batch4/S6.1_stepwiselm_defaults.m)
**Output:** [S6.1_stepwiselm_defaults_output.txt](../outputs/batch4/S6.1_stepwiselm_defaults_output.txt)

**Question:** What are the defaults? Does default Upper include interactions?

**Finding:** Default `Upper` includes interactions (visible: `Weight:Horsepower` added in step 3). Default `Criterion='SSE'` (p-value mode). Default `PEnter=0.05`, `PRemove=0.10`. Verbose=1 shows per-step FStat and pValue.

**Architecture Action:** Set `Upper='interactions'` as default, not `'linear'` as V3 claimed.

---

## S6.2 — stepwiselm valid parameters

**Script:** [S6.2_stepwiselm_valid_params.m](../scripts/batch4/S6.2_stepwiselm_valid_params.m)
**Output:** [S6.2_stepwiselm_valid_params_output.txt](../outputs/batch4/S6.2_stepwiselm_valid_params_output.txt)

**Question:** Which parameter names are valid?

**Finding:** VALID: `Criterion, PEnter, PRemove, NSteps, Verbose, Upper, Lower, CategoricalVars, Weights, Intercept, ResponseVar`. INVALID: `Direction` (raises "Invalid parameter name"). PEnter must be < PRemove in SSE mode.

**Architecture Action:** Remove `Direction` from stepwiselm spec entirely. It does not exist in MATLAB.

---

## S6.3 — stepwiselm direction control

**Script:** [S6.3_stepwiselm_direction.m](../scripts/batch4/S6.3_stepwiselm_direction.m)
**Output:** [S6.3_stepwiselm_direction_output.txt](../outputs/batch4/S6.3_stepwiselm_direction_output.txt)

**Question:** How is directionality controlled without a Direction parameter?

**Finding:** Forward-only: start from `'constant'`, `Lower='constant'` prevents removal. Backward-only: start from `'linear'`, terms removed until Lower bound. Bidirectional: start from `'constant'`, `Lower='constant'`, `Upper='linear'`. AIC ignores PEnter/PRemove confirmed.

**Architecture Action:** Implement via ModelSpec + Lower + Upper, no Direction flag.

---

## S6.4 — stepwiselm block F-test with categorical

**Script:** [S6.4_stepwiselm_categorical.m](../scripts/batch4/S6.4_stepwiselm_categorical.m)
**Output:** [S6.4_stepwiselm_categorical_output.txt](../outputs/batch4/S6.4_stepwiselm_categorical_output.txt)

**Question:** Does categorical group enter as single step? What df is used?

**Finding:** 3-level categorical `grp` (df=L-1=2) enters as ONE step with a single FStat. CoefficientNames after: `grp_B, grp_C` (reference = grp_A, first alphabetically).

**Architecture Action:** Block F-test treats entire categorical group as atomic unit. Reference = first in categories() order.

---

## S6.5 — NSteps behavior

**Script:** [S6.5_stepwiselm_nsteps.m](../scripts/batch4/S6.5_stepwiselm_nsteps.m)
**Output:** [S6.5_stepwiselm_nsteps_output.txt](../outputs/batch4/S6.5_stepwiselm_nsteps_output.txt)

**Question:** Does NSteps=N mean exactly N add/remove actions?

**Finding:** `NSteps=1`: 1 term added. `NSteps=2`: 2 terms added. Each step = one addition OR one removal.

**Architecture Action:** Implement step counter in loop.

---

## S6.6 — stepwiselm loop structure

**Script:** [S6.6_stepwiselm_loop_structure.m](../scripts/batch4/S6.6_stepwiselm_loop_structure.m)
**Output:** [S6.6_stepwiselm_loop_structure_output.txt](../outputs/batch4/S6.6_stepwiselm_loop_structure_output.txt)

**Question:** Is it truly forward+backward simultaneously or alternating?

**Finding:** Alternating (not simultaneous). Steps 1-3: only "pValue for adding X" shown. After final forward step: "No candidate terms to add", THEN "pValue for removing X" checked. So: forward phase first, then backward phase in each iteration.

**Architecture Action:** Two-phase loop per iteration: (1) try to add best candidate, (2) try to remove worst candidate. If neither changes model → converged.

---

## S6.7 — stepwiselm Weights and Intercept

**Script:** [S6.7_stepwiselm_weights_intercept.m](../scripts/batch4/S6.7_stepwiselm_weights_intercept.m)
**Output:** [S6.7_stepwiselm_weights_intercept_output.txt](../outputs/batch4/S6.7_stepwiselm_weights_intercept_output.txt)

**Question:** Do Weights and Intercept work in stepwiselm?

**Finding:** `Weights=w`: valid, produces different formula. `Intercept=false` with categorical data (carbig): appears ignored (HasIntercept=1). `Intercept=false` with numeric-only data (S11.2): works correctly.

**Architecture Action:** Implement Weights. Intercept=false works for numeric data; behavior with categorical data to investigate post-GSoC.

---

## S7.1 — addTerms and removeTerms

**Script:** [S7.1_addterms_removeterms.m](../scripts/batch4/S7.1_addterms_removeterms.m)
**Output:** [S7.1_addterms_removeterms_output.txt](../outputs/batch4/S7.1_addterms_removeterms_output.txt)

**Question:** Input format? Return type? DFE changes?

**Finding:** `addTerms(mdl, 'Horsepower')` → string input works. `addTerms(mdl, 'Weight:Horsepower')` → interaction string works. Returns `LinearModel`. DFE increases by 1 after `removeTerms('Horsepower')` (383→384). CategoricalVars preserved through addTerms.

**Architecture Action:** Accept string input. Return LinearModel. Internally call fitlm on modified formula.

---

## S7.2 — step method

**Script:** [S7.2_step_method.m](../scripts/batch4/S7.2_step_method.m)
**Output:** [S7.2_step_method_output.txt](../outputs/batch4/S7.2_step_method_output.txt)

**Question:** What does step() do? Same parameters as stepwiselm?

**Finding:** `step()`: adds one term (Horsepower to Weight-only model). Returns `LinearModel`. `NSteps=1` works. `Criterion='aic'` works (shows "AIC = value" in verbose). `Upper='linear'` works.

**Architecture Action:** `step.m` is a single-step version of stepwiselm loop with same parameter names.

---

## S9.1 — disp output format

**Script:** [S9.1_disp_format.m](../scripts/batch4/S9.1_disp_format.m)
**Output:** [S9.1_disp_format_output.txt](../outputs/batch4/S9.1_disp_format_output.txt)

**Question:** Exact string format for LinearModel and CompactLinearModel?

**Finding:** LinearModel: `"Linear regression model:\n    formula\n\nEstimated Coefficients:\n ...\n\nNumber of observations: N, Error degrees of freedom: DFE\nRoot Mean Squared Error: X.XX\nR-squared: X.XXX,  Adjusted R-Squared: X.XXX\nF-statistic vs. constant model: XXX, p-value = X.XXe-XXX"`. CompactLinearModel: IDENTICAL except first line = `"Compact linear regression model:"`.

**Architecture Action:** Implement `disp.m` to match exactly. 4-line footer for intercept models.

---
