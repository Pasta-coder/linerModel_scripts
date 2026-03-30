# MATLAB Compatibility Research — LinearModel GSoC 2026

This repository contains **60+ behavioral scripts** that document the exact
behavior of MATLAB's `fitlm`, `stepwiselm`, `LinearModel`, and
`CompactLinearModel` APIs. Each script tests one specific question about
MATLAB's implementation, and the corresponding output proves the finding.

These scripts and findings directly inform the architecture of the Octave
`fitlm`/`LinearModel` implementation proposed for GSoC 2026.

## Quick Links

- [Master Findings Table](findings/master_findings_table.md) — every finding in one table
- [Batch 1 Findings](findings/batch1_findings.md) — class properties and structure
- [Batch 2 Findings](findings/batch2_findings.md) — predict, anova, diagnostics
- [Batch 3 Findings](findings/batch3_findings.md) — anova/diagnostics continued, BIC/coefCI
- [Batch 4 Findings](findings/batch4_findings.md) — fitlm inputs, stepwiselm, disp
- [Batch 5 Findings](findings/batch5_findings.md) — late fixes and additional tests
- [Octave Findings](findings/octave_findings.md) — Octave-specific behavior

## Environment

- **MATLAB scripts:** MATLAB R2024b, Statistics and Machine Learning Toolbox 24.1
- **Octave scripts:** GNU Octave with `statistics` and `datatypes` packages
- **Dataset:** `carbig` (built-in MATLAB dataset) used throughout unless noted

## Repository Structure

```
LinearModel_scripts/
├── README.md
├── scripts/
│   ├── batch1/   ← Class properties and structure (S1.x)
│   ├── batch2/   ← predict, anova, diagnostics (S2.x–S4.4)
│   ├── batch3/   ← anova/diagnostics continued, BIC (S3.4+, S4.5+, S8.x)
│   ├── batch4/   ← fitlm inputs, stepwiselm, disp (S5.x–S9.1)
│   ├── batch5/   ← late tests (S9.2, S10.6, S11.x)
│   └── octave/   ← Octave-specific scripts
├── outputs/
│   ├── batch1/ – batch5/ + octave/
│   └── (one .txt per script with raw terminal output)
└── findings/
    ├── batch[1-5]_findings.md
    ├── octave_findings.md
    └── master_findings_table.md
```

## Master Table

| Script | What it tests | Key finding | Output | Status |
|--------|--------------|-------------|--------|--------|
| [S1.1](scripts/batch1/S1.1_property_inventory.m) | LinearModel property inventory | 30 properties total. 8 were missing from the V3 proposal: `ModelFitVsNullModel` (struct), `Robust` (double, always empty), `Steps` (empty... | [Output](outputs/batch1/S1.1_property_inventory_output.txt) | ✅ |
| [S1.2](scripts/batch1/S1.2_coefficients_format.m) | Coefficients table format | Columns are `Estimate, SE, tStat, pValue`. Intercept row name is `'(Intercept)'` with parentheses. Categorical dummy naming format: `'Var... | [Output](outputs/batch1/S1.2_coefficients_format_output.txt) | ✅ |
| [S1.3](scripts/batch1/S1.3_rsquared.m) | Rsquared format | Plain struct with exactly two fields: `Ordinary` and `Adjusted`. Nothing else. | [Output](outputs/batch1/S1.3_rsquared_output.txt) | ✅ |
| [S1.4](scripts/batch1/S1.4_loglikelihood_formula.m) | LogLikelihood formula | Uses SSE/n (MLE estimator). Diff from MLE formula: 2.956e-12 (match). Diff from MSE formula: 4.552 (no match). AIC = -2LL + 2p (k=p, NOT ... | [Output](outputs/batch1/S1.4_loglikelihood_formula_output.txt) | ✅ |
| [S1.5](scripts/batch1/S1.5_variableinfo.m) | VariableInfo table | Columns are `Class, Range, InModel, IsCategorical`. GroupSize is **NOT** a public column. `InModel` was missing from V3 proposal. No `Gro... | [Output](outputs/batch1/S1.5_variableinfo_output.txt) | ✅ |
| [S1.6](scripts/batch1/S1.6_observationinfo.m) | ObservationInfo table | Columns are `Weights, Excluded, Missing, Subset`. Size = original_n × 4 (includes NaN rows). `Subset=true` = row was used in fit (not exc... | [Output](outputs/batch1/S1.6_observationinfo_output.txt) | ✅ |
| [S1.7](scripts/batch1/S1.7_formula_object.m) | Formula object | Class is `classreg.regr.LinearFormula`. Display format: `'MPG ~ 1 + Weight + Horsepower + Origin'` (uses `1` for intercept). Properties i... | [Output](outputs/batch1/S1.7_formula_object_output.txt) | ✅ |
| [S1.8](scripts/batch1/S1.8_compact_vs_full_props.m) | CompactLinearModel vs LinearModel properties | Absent from compact: `Diagnostics, Fitted, ModelFitVsNullModel, ObservationInfo, ObservationNames, Residuals, Steps, Variables`. SST/SSR/... | [Output](outputs/batch1/S1.8_compact_vs_full_props_output.txt) | ✅ |
| [S1.9](scripts/batch1/S1.9_fixed_reference_group.m) | Reference group rule | (1) `categorical` array: first in `categories()` order (alphabetical by default). (2) `cellstr`/`cell`: first alphabetically. (3) `char` ... | [Output](outputs/batch1/S1.9_fixed_reference_group_output.txt) | ✅ |
| [S1.10](scripts/batch1/S1.10_modelfitvsNull.m) | ModelFitVsNullModel | Struct with three fields: `Fstat`, `Pvalue`, `NullModel='constant'`. Formula: F = (SSR/(p-1)) / (SSE/(n-p)) where p-1=df_model, n-p=df_er... | [Output](outputs/batch1/S1.10_modelfitvsNull_output.txt) | ✅ |
| [S1.11](scripts/batch1/S1.11_steps_property.m) | Steps property | `fitlm`: Steps = `[]` (empty double). `stepwiselm`: Steps = struct with `{Start, Lower, Upper, Criterion='SSE', PEnter=0.05, PRemove=0.10... | [Output](outputs/batch1/S1.11_steps_property_output.txt) | ✅ |
| [S1.12](scripts/batch1/S1.12_robust_property.m) | Robust property | `Robust = []` (empty double) on both LinearModel and CompactLinearModel. No special structure. | [Output](outputs/batch1/S1.12_robust_property_output.txt) | ✅ |
| [S1.13](scripts/batch1/S1.13_numvariables.m) | NumVariables vs NumPredictors | `NumVariables = numel(VariableNames)` = total columns in original table including response = `NumPredictors + 1`. `NumPredictors` = predi... | [Output](outputs/batch1/S1.13_numvariables_output.txt) | ✅ |
| [S1.14](scripts/batch1/S1.14_observationnames.m) | ObservationNames | `0×0 cell` when table has no row names. Cell array of strings when table has `Properties.RowNames` set. | [Output](outputs/batch1/S1.14_observationnames_output.txt) | ✅ |
| [S1.15](scripts/batch1/S1.15_steps_history.m) | Steps.History columns and Remove action | Columns confirmed: `Action, TermName, Terms, DF, delDF, FStat, pValue`. Remove action: `delDF = -1` (negative), same FStat/pValue format.... | [Output](outputs/batch1/S1.15_steps_history_output.txt) | ✅ |
| [S1.16](scripts/batch1/S1.16_variablenames_predictornames.m) | VariableNames and PredictorNames | `VariableNames`: cell array, all variable names including response. `PredictorNames`: cell array, predictor names only (no response). `Re... | [Output](outputs/batch1/S1.16_variablenames_predictornames_output.txt) | ✅ |
| [S2.1](scripts/batch2/S2.1_predict_arguments.m) | predict signature and valid arguments | Valid args: `'Prediction'` ('curve'/'observation'), `'Simultaneous'` (true/false), `'Alpha'` (default 0.05). Default = curve, non-simulta... | [Output](outputs/batch2/S2.1_predict_arguments_output.txt) | ✅ |
| [S2.2](scripts/batch2/S2.2_predict_compact.m) | predict from CompactLinearModel | `ypred identical: 1`, `CI identical: 1`, `Max diff: 0`. Exact match. | [Output](outputs/batch2/S2.2_predict_compact_output.txt) | ✅ |
| [S2.3](scripts/batch2/S2.3_predict_unseen_category.m) | predict with unseen/undefined category | `<undefined>` categorical → ypred=NaN, CI=[NaN,NaN]. No error. Cellstr 'Australia' → ypred=NaN. No error. Reference level (USA) → valid p... | [Output](outputs/batch2/S2.3_predict_unseen_category_output.txt) | ✅ |
| [S2.4](scripts/batch2/S2.4_predict_weights.m) | predict with Weights argument | `'Weights'` raises "Invalid parameter name: Weights." predict does NOT accept per-new-point weights. | [Output](outputs/batch2/S2.4_predict_weights_output.txt) | ✅ |
| [S2.5](scripts/batch2/S2.5_predict_output_format.m) | predict output dimensions | `ypred = [N×1]`, `CI = [N×2]`, `CI(:,1) < CI(:,2)` always. | [Output](outputs/batch2/S2.5_predict_output_format_output.txt) | ✅ |
| [S2.6](scripts/batch2/S2.6_predict_nan_input.m) | predict with NaN in Xnew | NaN in predictor → ypred=NaN for that row, CI=[NaN,NaN]. No error, no skip. | [Output](outputs/batch2/S2.6_predict_nan_input_output.txt) | ✅ |
| [S3.1](scripts/batch2/S3.1_anova_table_format.m) | anova table format | Columns: `SumSq, DF, MeanSq, F, pValue`. Row names: term names + `'Error'` (not 'Residual'). Origin appears as ONE row with `DF=6` (L-1=7... | [Output](outputs/batch2/S3.1_anova_table_format_output.txt) | ✅ |
| [S3.2](scripts/batch2/S3.2_anova_type_strings.m) | anova valid type strings | `'summary'` = completely different table (Total/Model/Residual/Lack of fit). `'components'` = per-term SS (default). `'oldcomponents'` = ... | [Output](outputs/batch2/S3.2_anova_type_strings_output.txt) | ✅ |
| [S3.3](scripts/batch2/S3.3_anova_f_formula.m) | anova F-statistic formula | F = SumSq/(DF×MSE) confirmed for all terms. Error SS = `mdl.SSE` exactly. | [Output](outputs/batch2/S3.3_anova_f_formula_output.txt) | ✅ |
| [S3.4](scripts/batch3/S3.4_anova_interaction_model.m) | anova components vs oldcomponents vs newcomponents on interaction model | All three give **identical** output even on a model with interaction terms (`Weight:Horsepower`). SS values identical to 4+ decimal places. | [Output](outputs/batch3/S3.4_anova_interaction_model_output.txt) | ✅ |
| [S3.5](scripts/batch3/S3.5_anova_compact.m) | anova on CompactLinearModel | `anova(compact)` succeeds. All numeric values match within 1e-10. `isequal` returns 0 only due to floating-point differences (max diff 1.... | [Output](outputs/batch3/S3.5_anova_compact_output.txt) | ✅ |
| [S3.7](scripts/batch3/S3.7_anova_summary.m) | anova 'summary' and Lack of Fit | Lack of fit rows appear ONLY when replicate observations exist (e.g. with categorical predictors creating duplicate X rows). For unique c... | [Output](outputs/batch3/S3.7_anova_summary_output.txt) | ✅ |
| [S3.8](scripts/batch3/S3.8_modelfitvsNull_formula.m) | ModelFitVsNullModel formula verification | F = (SSR/(p-1)) / (SSE/(n-p)), where p-1 = df_model (excludes intercept), n-p = df_error. Match confirmed. pValue = 1-fcdf(F, p-1, n-p). ... | [Output](outputs/batch3/S3.8_modelfitvsNull_formula_output.txt) | ✅ |
| [S4.1](scripts/batch2/S4.1_residuals_columns.m) | Residuals table column definitions | `Raw = y - X*beta`. `Pearson = raw/sqrt(MSE)`. `Standardized = raw/sqrt(MSE*(1-h))`. `Studentized = raw/sqrt(S2_i*(1-h))` where S2_i is t... | [Output](outputs/batch2/S4.1_residuals_columns_output.txt) | ✅ |
| [S4.2](scripts/batch2/S4.2_diagnostics_columns.m) | Diagnostics table: all 7 columns | 7 columns: `Leverage, CooksDistance, Dffits, S2_i, CovRatio, Dfbetas, HatMatrix`. Cook's D formula `r²·h/(p·MSE·(1-h)²)` confirmed (max d... | [Output](outputs/batch2/S4.2_diagnostics_columns_output.txt) | ✅ |
| [S4.3](scripts/batch2/S4.3_compact_errors.m) | Compact model diagnostic errors | `plotDiagnostics(cmpct)` → `MATLAB:UndefinedFunction`. `cmpct.Diagnostics/Residuals/Fitted` → `MATLAB:noSuchMethodOrField`. | [Output](outputs/batch2/S4.3_compact_errors_output.txt) | ✅ |
| [S4.4](scripts/batch2/S4.4_dfbetas_structure.m) | Dfbetas matrix shape and HatMatrix | `size(diag.Dfbetas) = [392, 9]` — it is an **n×p matrix**, one value per (observation, coefficient) pair. `diag{1,'Dfbetas'}` = 1×9 row v... | [Output](outputs/batch2/S4.4_dfbetas_structure_output.txt) | ✅ |
| [S4.5](scripts/batch3/S4.5_diagnostics_storability.m) | All Diagnostics computable without refitting | Yes. Studentized = `raw/sqrt(S2_i*(1-h))` where S2_i is computed analytically from MSE, raw residuals, and leverage. Match confirmed (max... | [Output](outputs/batch3/S4.5_diagnostics_storability_output.txt) | ✅ |
| [S4.6](scripts/batch3/S4.6_plotresiduals_types.m) | plotResiduals valid types | All valid: `histogram, caseorder, fitted, lagged, probability, symmetry, fit`. Default (no arg) = histogram. `'ResidualType'` arg also ac... | [Output](outputs/batch3/S4.6_plotresiduals_types_output.txt) | ✅ |
| [S4.7](scripts/batch3/S4.7_plotdiagnostics_types.m) | plotDiagnostics valid criterion strings | Valid (lowercase): `cookd, leverage, dffits, s2_i, covratio, dfbetas`. `'CooksDistance'` → ERROR ("Bad diagnostics plot type"). `'Leverag... | [Output](outputs/batch3/S4.7_plotdiagnostics_types_output.txt) | ✅ |
| [S4.8](scripts/batch3/S4.8_dfbetas_matrix_shape.m) | Dfbetas matrix shape (detailed) | Confirmed n×p = [392, 9] for 9-coefficient model. [30, 2] for 2-coefficient model. Each row = per-coefficient influence for one observati... | [Output](outputs/batch3/S4.8_dfbetas_matrix_shape_output.txt) | ✅ |
| [S4.9](scripts/batch3/S4.9_covratio_formula.m) | CovRatio exact formula | Formula 3: `((DFE-1 + r_stud²)/DFE)^(-p) / (1-h)` matches to 2.22e-16 (machine precision) across all 392 observations. Formula 1 `(S2_i/M... | [Output](outputs/batch3/S4.9_covratio_formula_output.txt) | ✅ |
| [S5.1](scripts/batch4/S5.1_fitlm_numeric_matrix.m) | fitlm with numeric matrix input | Auto-names: `x1, x2, x3` (lowercase x). Formula: `'y ~ 1 + x1 + x2 + x3'`. VarNames replaces all variables including response. | [Output](outputs/batch4/S5.1_fitlm_numeric_matrix_output.txt) | ✅ |
| [S5.2](scripts/batch4/S5.2_fitlm_modelspec_shorthands.m) | fitlm modelspec shorthand strings | `constant` → `'y ~ 1'`. `linear` → `'y ~ 1 + x1 + x2'`. `interactions` → `'y ~ 1 + x1*x2'` (uses `*` not individual `:` terms). `quadrati... | [Output](outputs/batch4/S5.2_fitlm_modelspec_shorthands_output.txt) | ✅ |
| [S5.3](scripts/batch4/S5.3_fitlm_exclude.m) | Exclude argument | Both produce identical results. `Excluded` column in ObservationInfo reflects the exclusions. | [Output](outputs/batch4/S5.3_fitlm_exclude_output.txt) | ✅ |
| [S5.4](scripts/batch4/S5.4_fitlm_weights_wls.m) | Weights (WLS MSE formula) | `MSE = sum(w .* r.²) / DFE`. Confirmed match. | [Output](outputs/batch4/S5.4_fitlm_weights_wls_output.txt) | ✅ |
| [S5.5](scripts/batch4/S5.5_fitlm_rank_deficiency.m) | Rank deficiency | Warning (not error): `'Regression design matrix is rank deficient to within machine precision.'` Dropped coefficient row: `Estimate=0, SE... | [Output](outputs/batch4/S5.5_fitlm_rank_deficiency_output.txt) | ✅ |
| [S5.6](scripts/batch4/S5.6_formula_numeric_input.m) | fitlm formula string with numeric input | Yes. `fitlm(X, y, 'y ~ x1 + x2')` works (only uses x1,x2, ignores x3). VarNames arg works. Shorthand works. | [Output](outputs/batch4/S5.6_formula_numeric_input_output.txt) | ✅ |
| [S5.8](scripts/batch4/S5.8_char_categorical_detection.m) | Char/cellstr/categorical detection | char matrix → auto-detected, IsCategorical=1. cellstr → auto-detected. Numeric → treated as continuous; needs CategoricalVars to force ca... | [Output](outputs/batch4/S5.8_char_categorical_detection_output.txt) | ✅ |
| [S5.9](scripts/batch4/S5.9_no_intercept.m) | No-intercept model | `Intercept=false` parameter: works. `'y ~ -1 + x1'` formula: works. `'y ~ 0 + x1'` formula: **INVALID** (error). No-intercept formula dis... | [Output](outputs/batch4/S5.9_no_intercept_output.txt) | ✅ |
| [S5.10_octave](scripts/octave/S5.10_octave_parsewilkinson_modelmatrix.m) | parseWilkinsonFormula model_matrix mode | (1) Column order: Octave sorts by binary row value → `y~x1+x2` gives `(Intercept), x2, x1` (not x1,x2). **Known divergence from MATLAB.**... | [Output](outputs/octave/S5.10_octave_parsewilkinson_modelmatrix_output.txt) | ✅ |
| [S5.11_octave](scripts/octave/S5.11_octave_terms_matrix_indexing.m) | Terms matrix structure and shorthand strings | (1) Terms matrix is binary 0/1. Confirmed 4 rows for `y~x1+x2+x1:x2` (intercept + x2 + x1 + x1:x2). `T(end,:) = [1,1,0]` = x1:x2 row. (2)... | [Output](outputs/octave/S5.11_octave_terms_matrix_indexing_output.txt) | ✅ |
| [S6.1](scripts/batch4/S6.1_stepwiselm_defaults.m) | stepwiselm defaults | Default `Upper` includes interactions (visible: `Weight:Horsepower` added in step 3). Default `Criterion='SSE'` (p-value mode). Default `... | [Output](outputs/batch4/S6.1_stepwiselm_defaults_output.txt) | ✅ |
| [S6.2](scripts/batch4/S6.2_stepwiselm_valid_params.m) | stepwiselm valid parameters | VALID: `Criterion, PEnter, PRemove, NSteps, Verbose, Upper, Lower, CategoricalVars, Weights, Intercept, ResponseVar`. INVALID: `Direction... | [Output](outputs/batch4/S6.2_stepwiselm_valid_params_output.txt) | ✅ |
| [S6.3](scripts/batch4/S6.3_stepwiselm_direction.m) | stepwiselm direction control | Forward-only: start from `'constant'`, `Lower='constant'` prevents removal. Backward-only: start from `'linear'`, terms removed until Low... | [Output](outputs/batch4/S6.3_stepwiselm_direction_output.txt) | ✅ |
| [S6.4](scripts/batch4/S6.4_stepwiselm_categorical.m) | stepwiselm block F-test with categorical | 3-level categorical `grp` (df=L-1=2) enters as ONE step with a single FStat. CoefficientNames after: `grp_B, grp_C` (reference = grp_A, f... | [Output](outputs/batch4/S6.4_stepwiselm_categorical_output.txt) | ✅ |
| [S6.5](scripts/batch4/S6.5_stepwiselm_nsteps.m) | NSteps behavior | `NSteps=1`: 1 term added. `NSteps=2`: 2 terms added. Each step = one addition OR one removal. | [Output](outputs/batch4/S6.5_stepwiselm_nsteps_output.txt) | ✅ |
| [S6.6](scripts/batch4/S6.6_stepwiselm_loop_structure.m) | stepwiselm loop structure | Alternating (not simultaneous). Steps 1-3: only "pValue for adding X" shown. After final forward step: "No candidate terms to add", THEN ... | [Output](outputs/batch4/S6.6_stepwiselm_loop_structure_output.txt) | ✅ |
| [S6.7](scripts/batch4/S6.7_stepwiselm_weights_intercept.m) | stepwiselm Weights and Intercept | `Weights=w`: valid, produces different formula. `Intercept=false` with categorical data (carbig): appears ignored (HasIntercept=1). `Inte... | [Output](outputs/batch4/S6.7_stepwiselm_weights_intercept_output.txt) | ✅ |
| [S7.1](scripts/batch4/S7.1_addterms_removeterms.m) | addTerms and removeTerms | `addTerms(mdl, 'Horsepower')` → string input works. `addTerms(mdl, 'Weight:Horsepower')` → interaction string works. Returns `LinearModel... | [Output](outputs/batch4/S7.1_addterms_removeterms_output.txt) | ✅ |
| [S7.2](scripts/batch4/S7.2_step_method.m) | step method | `step()`: adds one term (Horsepower to Weight-only model). Returns `LinearModel`. `NSteps=1` works. `Criterion='aic'` works (shows "AIC =... | [Output](outputs/batch4/S7.2_step_method_output.txt) | ✅ |
| [S8.1](scripts/batch3/S8.1_bic_caic_formula.m) | BIC and CAIC formulas | `BIC = -2LL + p·log(n)` (confirmed, match=1). `CAIC = -2LL + p·(log(n)+1)` = `BIC + p` (confirmed, match=1). | [Output](outputs/batch3/S8.1_bic_caic_formula_output.txt) | ✅ |
| [S8.2](scripts/batch3/S8.2_coefci_coeftest.m) | coefCI and coefTest | coefCI = Nx2 matrix. Formula: `[beta ± tinv(1-alpha/2, DFE) × SE]`. Match confirmed to 1e-6. coefTest joint Origin test p-value = anova O... | [Output](outputs/batch3/S8.2_coefci_coeftest_output.txt) | ✅ |
| [S8.3](scripts/batch3/S8.3_addterms_removeterms.m) | addTerms/removeTerms full behavior | addTerms string input works for main effects and interactions. removeTerms string works. DFE adjusts correctly (+1 per removed continuous... | [Output](outputs/batch3/S8.3_addterms_removeterms_output.txt) | ✅ |
| [S9.1](scripts/batch4/S9.1_disp_format.m) | disp output format | LinearModel: `"Linear regression model:\n    formula\n\nEstimated Coefficients:\n ...\n\nNumber of observations: N, Error degrees of free... | [Output](outputs/batch4/S9.1_disp_format_output.txt) | ✅ |
| [S9.2](scripts/batch5/S9.2_coeftest_c_argument.m) | coefTest with c argument | `coefTest(mdl, L, c=-0.005)` works. Returns scalar double. `coefTest(mdl, L)` = default c=0. | [Output](outputs/batch5/S9.2_coeftest_c_argument_output.txt) | ✅ |
| [S10.6](scripts/batch5/S10.6_steps_history_remove.m) | Steps.History with Remove action | `Action='Remove'`, `delDF=-1` (negative), FStat and pValue for the removed term. Terms column stores the updated Terms matrix after remov... | [Output](outputs/batch5/S10.6_steps_history_remove_output.txt) | ✅ |
| [S11.1](scripts/batch5/S11.1_no_intercept_disp.m) | No-intercept model disp format | Formula displays as `'MPG ~ Weight + Horsepower + Origin'` (no `'1 +'`). No `(Intercept)` row in Coefficients. Footer has ONLY 2 lines: `... | [Output](outputs/batch5/S11.1_no_intercept_disp_output.txt) | ✅ |
| [S11.2](scripts/batch5/S11.2_stepwiselm_intercept_numeric.m) | stepwiselm Intercept=false (numeric data) | With numeric-only data: works. `HasIntercept=0`, formula = `'y ~ x'`. `'y ~ x - 1'` as starting model also works. stepwiselm S6.7 failure... | [Output](outputs/batch5/S11.2_stepwiselm_intercept_numeric_output.txt) | ✅ |

---

*Generated from consolidated research scripts. Each script is independently
runnable in MATLAB R2024b (or Octave where noted).*
