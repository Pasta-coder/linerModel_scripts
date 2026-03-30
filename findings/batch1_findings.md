# Batch 1: Class Properties and Structure

## S1.1 — LinearModel property inventory

**Script:** [S1.1_property_inventory.m](../scripts/batch1/S1.1_property_inventory.m)
**Output:** [S1.1_property_inventory_output.txt](../outputs/batch1/S1.1_property_inventory_output.txt)

**Question:** What properties does LinearModel expose?

**Finding:** 30 properties total. 8 were missing from the V3 proposal: `ModelFitVsNullModel` (struct), `Robust` (double, always empty), `Steps` (empty for fitlm / struct for stepwiselm), `NumVariables`, `VariableNames`, `PredictorNames`, `ResponseName`, `ObservationNames`.

**Architecture Action:** Add all 8 to both class skeletons. SST/SSR/SSE are on CompactLinearModel (confirming PrivateSST is needed).

---

## S1.2 — Coefficients table format

**Script:** [S1.2_coefficients_format.m](../scripts/batch1/S1.2_coefficients_format.m)
**Output:** [S1.2_coefficients_format_output.txt](../outputs/batch1/S1.2_coefficients_format_output.txt)

**Question:** Exact column names, row names, naming convention for dummy variables.

**Finding:** Columns are `Estimate, SE, tStat, pValue`. Intercept row name is `'(Intercept)'` with parentheses. Categorical dummy naming format: `'VarName_LevelName'` (underscore, not colon). Reference group for char `Origin` input = USA (see S1.9 for rule).

**Architecture Action:** Coefficient name format = `sprintf('%s_%s', var_name, level_name)`.

---

## S1.3 — Rsquared format

**Script:** [S1.3_rsquared.m](../scripts/batch1/S1.3_rsquared.m)
**Output:** [S1.3_rsquared_output.txt](../outputs/batch1/S1.3_rsquared_output.txt)

**Question:** Is Rsquared a struct or special object? What fields?

**Finding:** Plain struct with exactly two fields: `Ordinary` and `Adjusted`. Nothing else.

**Architecture Action:** `get.Rsquared` returns `struct('Ordinary', rsq_ord, 'Adjusted', rsq_adj)`.

---

## S1.4 — LogLikelihood formula

**Script:** [S1.4_loglikelihood_formula.m](../scripts/batch1/S1.4_loglikelihood_formula.m)
**Output:** [S1.4_loglikelihood_formula_output.txt](../outputs/batch1/S1.4_loglikelihood_formula_output.txt)

**Question:** Does MATLAB use sigma²=SSE/n (MLE) or sigma²=SSE/DFE (MSE)?

**Finding:** Uses SSE/n (MLE estimator). Diff from MLE formula: 2.956e-12 (match). Diff from MSE formula: 4.552 (no match). AIC = -2LL + 2p (k=p, NOT p+1). AICc = -2LL + 2p + 2p(p+1)/(n-p-1). BIC = -2LL + p·log(n). CAIC = -2LL + p·(log(n)+1).

**Architecture Action:** Fix V3 formula. Use `sigma2_mle = SSE/n` in `get.LogLikelihood`. All four information criteria confirmed.

---

## S1.5 — VariableInfo table

**Script:** [S1.5_variableinfo.m](../scripts/batch1/S1.5_variableinfo.m)
**Output:** [S1.5_variableinfo_output.txt](../outputs/batch1/S1.5_variableinfo_output.txt)

**Question:** What columns does VariableInfo have? Is GroupSize present?

**Finding:** Columns are `Class, Range, InModel, IsCategorical`. GroupSize is **NOT** a public column. `InModel` was missing from V3 proposal. No `GroupSize` in public API.

**Architecture Action:** Remove GroupSize from VariableInfo. Store it privately. Add `InModel` (logical) column to VariableInfo implementation.

---

## S1.6 — ObservationInfo table

**Script:** [S1.6_observationinfo.m](../scripts/batch1/S1.6_observationinfo.m)
**Output:** [S1.6_observationinfo_output.txt](../outputs/batch1/S1.6_observationinfo_output.txt)

**Question:** What columns? What do they mean for NaN rows?

**Finding:** Columns are `Weights, Excluded, Missing, Subset`. Size = original_n × 4 (includes NaN rows). `Subset=true` = row was used in fit (not excluded, not missing). Missing rows have `Excluded=false, Missing=true, Subset=false`.

**Architecture Action:** Fix V3 schema. Remove `ObsIdx`. Add `Subset` column. Weights default to 1.

---

## S1.7 — Formula object

**Script:** [S1.7_formula_object.m](../scripts/batch1/S1.7_formula_object.m)
**Output:** [S1.7_formula_object_output.txt](../outputs/batch1/S1.7_formula_object_output.txt)

**Question:** What class? What properties does it expose?

**Finding:** Class is `classreg.regr.LinearFormula`. Display format: `'MPG ~ 1 + Weight + Horsepower + Origin'` (uses `1` for intercept). Properties include `Terms` (double = binary Terms matrix), `HasIntercept`, `TermNames`, `InModel`, etc.

**Architecture Action:** Implement `LinearFormula.m` with these properties. Display uses `'~ 1 +'` for intercept models, `'~'` for no-intercept.

---

## S1.8 — CompactLinearModel vs LinearModel properties

**Script:** [S1.8_compact_vs_full_props.m](../scripts/batch1/S1.8_compact_vs_full_props.m)
**Output:** [S1.8_compact_vs_full_props_output.txt](../outputs/batch1/S1.8_compact_vs_full_props_output.txt)

**Question:** Which properties are absent from the compact model?

**Finding:** Absent from compact: `Diagnostics, Fitted, ModelFitVsNullModel, ObservationInfo, ObservationNames, Residuals, Steps, Variables`. SST/SSR/SSE and all coefficient stats ARE on compact.

**Architecture Action:** Confirmed architecture split. Observation-level properties stay in LinearModel only.

---

## S1.9 — Reference group rule

**Script:** [S1.9_fixed_reference_group.m](../scripts/batch1/S1.9_fixed_reference_group.m)
**Output:** [S1.9_fixed_reference_group_output.txt](../outputs/batch1/S1.9_fixed_reference_group_output.txt)

**Question:** Which level becomes the reference group for each input type?

**Finding:** (1) `categorical` array: first in `categories()` order (alphabetical by default). (2) `cellstr`/`cell`: first alphabetically. (3) `char` matrix: **most frequent** level (carbig evidence: England=1 obs, USA=254 obs → reference=USA). (4) Numeric + `CategoricalVars`: first numerically. Synthetic test with Apple(60,first-alpha,most-frequent) inconclusive; carbig is the decisive test.

**Architecture Action:** Octave fitlm converts char to cellstr → gives alphabetical reference (England for carbig). **Known divergence from MATLAB** (USA for carbig). Document. Users who need exact reference control should use `categorical()` with explicit `reordercats()`.

---

## S1.10 — ModelFitVsNullModel

**Script:** [S1.10_modelfitvsNull.m](../scripts/batch1/S1.10_modelfitvsNull.m)
**Output:** [S1.10_modelfitvsNull_output.txt](../outputs/batch1/S1.10_modelfitvsNull_output.txt)

**Question:** What fields? Is it computable from stored primitives?

**Finding:** Struct with three fields: `Fstat`, `Pvalue`, `NullModel='constant'`. Formula: F = (SSR/(p-1)) / (SSE/(n-p)) where p-1=df_model, n-p=df_error. Fstat matches `anova(mdl,'summary')` Model row F exactly.

**Architecture Action:** Add as `Dependent` property on `CompactLinearModel`. Computable from `PrivateBeta`, `PrivateCovB`, `SSR`, `SSE` — no extra storage needed.

---

## S1.11 — Steps property

**Script:** [S1.11_steps_property.m](../scripts/batch1/S1.11_steps_property.m)
**Output:** [S1.11_steps_property_output.txt](../outputs/batch1/S1.11_steps_property_output.txt)

**Question:** What is Steps for fitlm vs stepwiselm?

**Finding:** `fitlm`: Steps = `[]` (empty double). `stepwiselm`: Steps = struct with `{Start, Lower, Upper, Criterion='SSE', PEnter=0.05, PRemove=0.10, History[Nx7 table]}`. History columns: `Action, TermName, Terms, DF, delDF, FStat, pValue`. Actions: `'Start'`, `'Add'`, `'Remove'`. `delDF` = +k for Add, -k for Remove, NaN for Start.

**Architecture Action:** Add Steps to LinearModel. Populate in stepwiselm, leave empty for fitlm.

---

## S1.12 — Robust property

**Script:** [S1.12_robust_property.m](../scripts/batch1/S1.12_robust_property.m)
**Output:** [S1.12_robust_property_output.txt](../outputs/batch1/S1.12_robust_property_output.txt)

**Question:** What is Robust when no RobustOpts used?

**Finding:** `Robust = []` (empty double) on both LinearModel and CompactLinearModel. No special structure.

**Architecture Action:** Store `[]` as placeholder. RobustOpts is out of scope; no implementation needed.

---

## S1.13 — NumVariables vs NumPredictors

**Script:** [S1.13_numvariables.m](../scripts/batch1/S1.13_numvariables.m)
**Output:** [S1.13_numvariables_output.txt](../outputs/batch1/S1.13_numvariables_output.txt)

**Question:** Exact difference?

**Finding:** `NumVariables = numel(VariableNames)` = total columns in original table including response = `NumPredictors + 1`. `NumPredictors` = predictor variable count (pre-expansion, not coefficient count).

**Architecture Action:** Add `NumVariables` property. Set = `NumPredictors + 1`.

---

## S1.14 — ObservationNames

**Script:** [S1.14_observationnames.m](../scripts/batch1/S1.14_observationnames.m)
**Output:** [S1.14_observationnames_output.txt](../outputs/batch1/S1.14_observationnames_output.txt)

**Question:** When is it populated?

**Finding:** `0×0 cell` when table has no row names. Cell array of strings when table has `Properties.RowNames` set.

**Architecture Action:** Add to LinearModel only. Read from `data.Properties.RowNames` during construction.

---

## S1.15 — Steps.History columns and Remove action

**Script:** [S1.15_steps_history.m](../scripts/batch1/S1.15_steps_history.m)
**Output:** [S1.15_steps_history_output.txt](../outputs/batch1/S1.15_steps_history_output.txt)

**Question:** What are the 7 History columns? What does a Remove entry look like?

**Finding:** Columns confirmed: `Action, TermName, Terms, DF, delDF, FStat, pValue`. Remove action: `delDF = -1` (negative), same FStat/pValue format. `Terms` column stores cumulative Terms matrix at each step (cell of doubles). TermName stores the term that was added/removed as char.

**Architecture Action:** Implement History table with all 7 columns in stepwiselm.

---

## S1.16 — VariableNames and PredictorNames

**Script:** [S1.16_variablenames_predictornames.m](../scripts/batch1/S1.16_variablenames_predictornames.m)
**Output:** [S1.16_variablenames_predictornames_output.txt](../outputs/batch1/S1.16_variablenames_predictornames_output.txt)

**Question:** Exact format and content?

**Finding:** `VariableNames`: cell array, all variable names including response. `PredictorNames`: cell array, predictor names only (no response). `ResponseName`: char scalar. `numel(VariableNames) = NumVariables = NumPredictors + 1`.

**Architecture Action:** Add all three to class. Populate from data and formula during fitlm construction.

---
