# Batch 3: anova (continued), Diagnostics (continued), BIC/coefCI

## S3.4 — anova components vs oldcomponents vs newcomponents on interaction model

**Script:** [S3.4_anova_interaction_model.m](../scripts/batch3/S3.4_anova_interaction_model.m)
**Output:** [S3.4_anova_interaction_model_output.txt](../outputs/batch3/S3.4_anova_interaction_model_output.txt)

**Question:** Do these three types ever differ?

**Finding:** All three give **identical** output even on a model with interaction terms (`Weight:Horsepower`). SS values identical to 4+ decimal places.

**Architecture Action:** Implement one anova method. Accept all three strings as synonyms. No separate Type I vs Type III logic needed — default = marginal (Type III-style).

---

## S3.5 — anova on CompactLinearModel

**Script:** [S3.5_anova_compact.m](../scripts/batch3/S3.5_anova_compact.m)
**Output:** [S3.5_anova_compact_output.txt](../outputs/batch3/S3.5_anova_compact_output.txt)

**Question:** Does `anova(compact)` work? Same results?

**Finding:** `anova(compact)` succeeds. All numeric values match within 1e-10. `isequal` returns 0 only due to floating-point differences (max diff 1.4e-11), not a real difference.

**Architecture Action:** Implement `anova` method on `CompactLinearModel`. It must work correctly.

---

## S3.7 — anova 'summary' and Lack of Fit

**Script:** [S3.7_anova_summary.m](../scripts/batch3/S3.7_anova_summary.m)
**Output:** [S3.7_anova_summary_output.txt](../outputs/batch3/S3.7_anova_summary_output.txt)

**Question:** When do Lack of Fit rows appear?

**Finding:** Lack of fit rows appear ONLY when replicate observations exist (e.g. with categorical predictors creating duplicate X rows). For unique continuous X: no LOF rows (just Total/Model/Residual). Intercept-only model: Model F=Inf, pValue=NaN.

**Architecture Action:** Implement LOF detection in `'summary'` mode. Check for replicates before including LOF rows.

---

## S3.8 — ModelFitVsNullModel formula verification

**Script:** [S3.8_modelfitvsNull_formula.m](../scripts/batch3/S3.8_modelfitvsNull_formula.m)
**Output:** [S3.8_modelfitvsNull_formula_output.txt](../outputs/batch3/S3.8_modelfitvsNull_formula_output.txt)

**Question:** Exact formula for Fstat and Pvalue?

**Finding:** F = (SSR/(p-1)) / (SSE/(n-p)), where p-1 = df_model (excludes intercept), n-p = df_error. Match confirmed. pValue = 1-fcdf(F, p-1, n-p). Match confirmed.

**Architecture Action:** Use this formula in `get.ModelFitVsNullModel`.

---

## S4.5 — All Diagnostics computable without refitting

**Script:** [S4.5_diagnostics_storability.m](../scripts/batch3/S4.5_diagnostics_storability.m)
**Output:** [S4.5_diagnostics_storability_output.txt](../outputs/batch3/S4.5_diagnostics_storability_output.txt)

**Question:** Can all 7 columns be computed from stored X, y, beta without leave-one-out refitting?

**Finding:** Yes. Studentized = `raw/sqrt(S2_i*(1-h))` where S2_i is computed analytically from MSE, raw residuals, and leverage. Match confirmed (max diff 0).

**Architecture Action:** No n refitting loops needed. All diagnostics O(n) or O(np).

---

## S4.6 — plotResiduals valid types

**Script:** [S4.6_plotresiduals_types.m](../scripts/batch3/S4.6_plotresiduals_types.m)
**Output:** [S4.6_plotresiduals_types_output.txt](../outputs/batch3/S4.6_plotresiduals_types_output.txt)

**Question:** What type strings does plotResiduals accept?

**Finding:** All valid: `histogram, caseorder, fitted, lagged, probability, symmetry, fit`. Default (no arg) = histogram. `'ResidualType'` arg also accepted to specify which residual column to plot.

**Architecture Action:** Implement all 7 types in `plotResiduals.m`.

---

## S4.7 — plotDiagnostics valid criterion strings

**Script:** [S4.7_plotdiagnostics_types.m](../scripts/batch3/S4.7_plotdiagnostics_types.m)
**Output:** [S4.7_plotdiagnostics_types_output.txt](../outputs/batch3/S4.7_plotdiagnostics_types_output.txt)

**Question:** Which strings are valid? Case-sensitive?

**Finding:** Valid (lowercase): `cookd, leverage, dffits, s2_i, covratio, dfbetas`. `'CooksDistance'` → ERROR ("Bad diagnostics plot type"). `'Leverage'` (mixed case) → OK.

**Architecture Action:** Accept lowercase criterion strings. Default = cookd.

---

## S4.8 — Dfbetas matrix shape (detailed)

**Script:** [S4.8_dfbetas_matrix_shape.m](../scripts/batch3/S4.8_dfbetas_matrix_shape.m)
**Output:** [S4.8_dfbetas_matrix_shape_output.txt](../outputs/batch3/S4.8_dfbetas_matrix_shape_output.txt)

**Question:** Confirm n×p shape. What is one entry?

**Finding:** Confirmed n×p = [392, 9] for 9-coefficient model. [30, 2] for 2-coefficient model. Each row = per-coefficient influence for one observation. Earlier `diag.Dfbetas(1) = scalar` was linear indexing (1,1) element.

**Architecture Action:** Store Dfbetas as matrix column in Diagnostics table using `table` with matrix-valued column.

---

## S4.9 — CovRatio exact formula

**Script:** [S4.9_covratio_formula.m](../scripts/batch3/S4.9_covratio_formula.m)
**Output:** [S4.9_covratio_formula_output.txt](../outputs/batch3/S4.9_covratio_formula_output.txt)

**Question:** Which of four candidate formulas matches MATLAB?

**Finding:** Formula 3: `((DFE-1 + r_stud²)/DFE)^(-p) / (1-h)` matches to 2.22e-16 (machine precision) across all 392 observations. Formula 1 `(S2_i/MSE)^p/(1-h)` matches obs 1 by coincidence but fails globally (max diff 125).

**Architecture Action:** Implement `lm_covratio.m` using Formula 3 exactly.

---

## S8.1 — BIC and CAIC formulas

**Script:** [S8.1_bic_caic_formula.m](../scripts/batch3/S8.1_bic_caic_formula.m)
**Output:** [S8.1_bic_caic_formula_output.txt](../outputs/batch3/S8.1_bic_caic_formula_output.txt)

**Question:** Exact formulas?

**Finding:** `BIC = -2LL + p·log(n)` (confirmed, match=1). `CAIC = -2LL + p·(log(n)+1)` = `BIC + p` (confirmed, match=1).

**Architecture Action:** Implement both in `lm_model_criterion.m`.

---

## S8.2 — coefCI and coefTest

**Script:** [S8.2_coefci_coeftest.m](../scripts/batch3/S8.2_coefci_coeftest.m)
**Output:** [S8.2_coefci_coeftest_output.txt](../outputs/batch3/S8.2_coefci_coeftest_output.txt)

**Question:** Exact coefCI formula? Does coefTest joint test match anova?

**Finding:** coefCI = Nx2 matrix. Formula: `[beta ± tinv(1-alpha/2, DFE) × SE]`. Match confirmed to 1e-6. coefTest joint Origin test p-value = anova Origin p-value. Match confirmed.

**Architecture Action:** Implement both methods. coefTest F formula: `(Lβ)'(L·CovB·L')⁻¹(Lβ) / df`. CovB already contains MSE — do NOT divide by MSE again.

---

## S8.3 — addTerms/removeTerms full behavior

**Script:** [S8.3_addterms_removeterms.m](../scripts/batch3/S8.3_addterms_removeterms.m)
**Output:** [S8.3_addterms_removeterms_output.txt](../outputs/batch3/S8.3_addterms_removeterms_output.txt)

**Question:** Full verification.

**Finding:** addTerms string input works for main effects and interactions. removeTerms string works. DFE adjusts correctly (+1 per removed continuous predictor). Return class = LinearModel. CategoricalVars preserved.

**Architecture Action:** Confirmed implementation approach.

---
