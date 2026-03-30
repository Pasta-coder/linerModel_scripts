# Octave Scripts

## S5.10_octave — parseWilkinsonFormula model_matrix mode

**Script:** [S5.10_octave_parsewilkinson_modelmatrix.m](../scripts/octave/S5.10_octave_parsewilkinson_modelmatrix.m)
**Output:** [S5.10_octave_parsewilkinson_modelmatrix_output.txt](../outputs/octave/S5.10_octave_parsewilkinson_modelmatrix_output.txt)

**Question:** What does model_matrix return? Naming format? NaN handling? Numeric CategoricalVars?

**Finding:** (1) Column order: Octave sorts by binary row value → `y~x1+x2` gives `(Intercept), x2, x1` (not x1,x2). **Known divergence from MATLAB.** (2) Interaction naming: categorical label first → `g_B:x1` (not `x1:g_B`). **Known divergence from MATLAB.** (3) NaN handling: NaN rows automatically removed. (4) Numeric columns treated as continuous (no dummy expansion). Must convert to cellstr for categorical treatment. (5) cellstr auto-detected as categorical, reference = first alphabetically.

**Architecture Action:** `lm_design_matrix.m` is a thin wrapper. Convert numeric CategoricalVars to cellstr before calling model_matrix. Document both column order and interaction label divergences.

---

## S5.11_octave — Terms matrix structure and shorthand strings

**Script:** [S5.11_octave_terms_matrix_indexing.m](../scripts/octave/S5.11_octave_terms_matrix_indexing.m)
**Output:** [S5.11_octave_terms_matrix_indexing_output.txt](../outputs/octave/S5.11_octave_terms_matrix_indexing_output.txt)

**Question:** Is Terms binary? Does interaction appear correctly? What about x^2? Shorthands?

**Finding:** (1) Terms matrix is binary 0/1. Confirmed 4 rows for `y~x1+x2+x1:x2` (intercept + x2 + x1 + x1:x2). `T(end,:) = [1,1,0]` = x1:x2 row. (2) `x^2` is treated as a **new variable** `'x^2'` in VariableNames — NOT as x with exponent 2. No exponent handling needed. (3) `'constant'` passed as formula → parsed as variable named `constant` (Terms=1×1=[1]). **Shorthands must be pre-expanded by fitlm.** `'y ~ 1'` gives correct intercept row (all zeros, 1×1).

**Architecture Action:** (1) No special exponent handling in lm_design_matrix. (2) fitlm MUST translate `'constant'`/`'linear'`/etc. to full formula strings before calling parseWilkinsonFormula. Implement in `lm_shorthand_to_formula.m`.

---
