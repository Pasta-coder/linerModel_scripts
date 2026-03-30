# Batch 2: predict, anova, Diagnostics

## S2.1 — predict signature and valid arguments

**Script:** [S2.1_predict_arguments.m](../scripts/batch2/S2.1_predict_arguments.m)
**Output:** [S2.1_predict_arguments_output.txt](../outputs/batch2/S2.1_predict_arguments_output.txt)

**Question:** What Name-Value args does predict accept? Does Weights work?

**Finding:** Valid args: `'Prediction'` ('curve'/'observation'), `'Simultaneous'` (true/false), `'Alpha'` (default 0.05). Default = curve, non-simultaneous, alpha=0.05. `'Weights'` is **INVALID** — raises "Invalid parameter name: Weights."

**Architecture Action:** Remove `w_new` from all four predict paths. `var_obs = MSE + var_curve` (not `MSE/w_new + var_curve`).

---

## S2.2 — predict from CompactLinearModel

**Script:** [S2.2_predict_compact.m](../scripts/batch2/S2.2_predict_compact.m)
**Output:** [S2.2_predict_compact_output.txt](../outputs/batch2/S2.2_predict_compact_output.txt)

**Question:** Does compact predict give identical results?

**Finding:** `ypred identical: 1`, `CI identical: 1`, `Max diff: 0`. Exact match.

**Architecture Action:** Implement `predict` on `CompactLinearModel` (not just LinearModel).

---

## S2.3 — predict with unseen/undefined category

**Script:** [S2.3_predict_unseen_category.m](../scripts/batch2/S2.3_predict_unseen_category.m)
**Output:** [S2.3_predict_unseen_category_output.txt](../outputs/batch2/S2.3_predict_unseen_category_output.txt)

**Question:** Error or NaN for unseen levels?

**Finding:** `<undefined>` categorical → ypred=NaN, CI=[NaN,NaN]. No error. Cellstr 'Australia' → ypred=NaN. No error. Reference level (USA) → valid prediction.

**Architecture Action:** Remove all "unseen levels → hard error" language from proposal. `lm_validate_categories` returns a NaN mask, not `error()`. NaN passthrough is the correct behavior.

---

## S2.4 — predict with Weights argument

**Script:** [S2.4_predict_weights.m](../scripts/batch2/S2.4_predict_weights.m)
**Output:** [S2.4_predict_weights_output.txt](../outputs/batch2/S2.4_predict_weights_output.txt)

**Question:** Does predict accept a Weights argument for new-point weights?

**Finding:** `'Weights'` raises "Invalid parameter name: Weights." predict does NOT accept per-new-point weights.

**Architecture Action:** Confirmed. `var_obs = MSE + var_curve`. No weight scaling in predict.

---

## S2.5 — predict output dimensions

**Script:** [S2.5_predict_output_format.m](../scripts/batch2/S2.5_predict_output_format.m)
**Output:** [S2.5_predict_output_format_output.txt](../outputs/batch2/S2.5_predict_output_format_output.txt)

**Question:** Is ypred Nx1? Is CI Nx2?

**Finding:** `ypred = [N×1]`, `CI = [N×2]`, `CI(:,1) < CI(:,2)` always.

**Architecture Action:** Confirmed output format.

---

## S2.6 — predict with NaN in Xnew

**Script:** [S2.6_predict_nan_input.m](../scripts/batch2/S2.6_predict_nan_input.m)
**Output:** [S2.6_predict_nan_input_output.txt](../outputs/batch2/S2.6_predict_nan_input_output.txt)

**Question:** Error, skip, or NaN for NaN input rows?

**Finding:** NaN in predictor → ypred=NaN for that row, CI=[NaN,NaN]. No error, no skip.

**Architecture Action:** Implement NaN passthrough. Let matrix multiplication propagate NaN naturally.

---

## S3.1 — anova table format

**Script:** [S3.1_anova_table_format.m](../scripts/batch2/S3.1_anova_table_format.m)
**Output:** [S3.1_anova_table_format_output.txt](../outputs/batch2/S3.1_anova_table_format_output.txt)

**Question:** Column names, row names, how does categorical Origin appear?

**Finding:** Columns: `SumSq, DF, MeanSq, F, pValue`. Row names: term names + `'Error'` (not 'Residual'). Origin appears as ONE row with `DF=6` (L-1=7-1), not expanded to individual levels.

**Architecture Action:** Last row must be named `'Error'`. Categorical terms produce one row per term, not per level.

---

## S3.2 — anova valid type strings

**Script:** [S3.2_anova_type_strings.m](../scripts/batch2/S3.2_anova_type_strings.m)
**Output:** [S3.2_anova_type_strings_output.txt](../outputs/batch2/S3.2_anova_type_strings_output.txt)

**Question:** What strings are valid? What does each produce?

**Finding:** `'summary'` = completely different table (Total/Model/Residual/Lack of fit). `'components'` = per-term SS (default). `'oldcomponents'` = identical to `'components'`. `'newcomponents'` = identical to `'components'`. `'marginal'` = **INVALID** (error). `'component'` (singular) = **INVALID**.

**Architecture Action:** Rename anova type. Default type = `'components'`. Implement `'summary'` separately. Raise error for `'marginal'` with message listing valid options.

---

## S3.3 — anova F-statistic formula

**Script:** [S3.3_anova_f_formula.m](../scripts/batch2/S3.3_anova_f_formula.m)
**Output:** [S3.3_anova_f_formula_output.txt](../outputs/batch2/S3.3_anova_f_formula_output.txt)

**Question:** Is F = SumSq/(DF×MSE)? Verify for each term.

**Finding:** F = SumSq/(DF×MSE) confirmed for all terms. Error SS = `mdl.SSE` exactly.

**Architecture Action:** Use `F = SS / (df * MSE)` per term. Type III F via coefTest hypothesis matrix also gives same result (both approaches valid).

---

## S4.1 — Residuals table column definitions

**Script:** [S4.1_residuals_columns.m](../scripts/batch2/S4.1_residuals_columns.m)
**Output:** [S4.1_residuals_columns_output.txt](../outputs/batch2/S4.1_residuals_columns_output.txt)

**Question:** What are Raw, Pearson, Standardized, Studentized?

**Finding:** `Raw = y - X*beta`. `Pearson = raw/sqrt(MSE)`. `Standardized = raw/sqrt(MSE*(1-h))`. `Studentized = raw/sqrt(S2_i*(1-h))` where S2_i is the leave-one-out MSE — this is **externally** studentized (exact), not an approximation.

**Architecture Action:** Remove all "approximation" language from DFFITS and Studentized residuals. Both are exact using S2_i.

---

## S4.2 — Diagnostics table: all 7 columns

**Script:** [S4.2_diagnostics_columns.m](../scripts/batch2/S4.2_diagnostics_columns.m)
**Output:** [S4.2_diagnostics_columns_output.txt](../outputs/batch2/S4.2_diagnostics_columns_output.txt)

**Question:** How many columns? Formulas?

**Finding:** 7 columns: `Leverage, CooksDistance, Dffits, S2_i, CovRatio, Dfbetas, HatMatrix`. Cook's D formula `r²·h/(p·MSE·(1-h)²)` confirmed (max diff 1.4e-17). DFFITS = Studentized × sqrt(h/(1-h)) confirmed (max diff 0).

**Architecture Action:** Implement all 7 columns. Previous proposal only had 3.

---

## S4.3 — Compact model diagnostic errors

**Script:** [S4.3_compact_errors.m](../scripts/batch2/S4.3_compact_errors.m)
**Output:** [S4.3_compact_errors_output.txt](../outputs/batch2/S4.3_compact_errors_output.txt)

**Question:** What happens when you call diagnostic methods on compact model?

**Finding:** `plotDiagnostics(cmpct)` → `MATLAB:UndefinedFunction`. `cmpct.Diagnostics/Residuals/Fitted` → `MATLAB:noSuchMethodOrField`.

**Architecture Action:** These properties/methods do not exist on CompactLinearModel — confirmed.

---

## S4.4 — Dfbetas matrix shape and HatMatrix

**Script:** [S4.4_dfbetas_structure.m](../scripts/batch2/S4.4_dfbetas_structure.m)
**Output:** [S4.4_dfbetas_structure_output.txt](../outputs/batch2/S4.4_dfbetas_structure_output.txt)

**Question:** Is Dfbetas a vector (one per obs) or matrix (one per obs per coef)? What is HatMatrix?

**Finding:** `size(diag.Dfbetas) = [392, 9]` — it is an **n×p matrix**, one value per (observation, coefficient) pair. `diag{1,'Dfbetas'}` = 1×9 row vector. `HatMatrix` column = just `Leverage` (scalar per row), NOT the full hat matrix row.

**Architecture Action:** Implement Dfbetas as n×p matrix in Diagnostics table. HatMatrix = copy of Leverage. Earlier confusion (`diag.Dfbetas(1)=scalar`) was linear indexing on matrix.

---
