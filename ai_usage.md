# AI Usage Disclosure

## GSoC 2026 — `fitlm` / `LinearModel` for GNU Octave

**Applicant:** Jayant Chauhan

---

## How AI Was Used in This Proposal

AI tools (primarily large language models) were used as **productivity accelerators** during the research and writing phases of this proposal. They were **not** used to generate any of the core technical content — every formula, every MATLAB behavioral finding, and every architecture decision was verified by me through hands-on experimentation.

### Why This Matters

Every architectural choice in the proposal traces back to a specific script and its output. This is not a speculative design — it's an implementation blueprint derived from empirical evidence. The 65-script corpus ensures that when I write the Octave code, it will match MATLAB's behavior at the edge cases that trip up naive implementations.

---

### Specific Uses

1. **Drafting and Editing Prose**
   - AI helped convert bullet-point notes into readable proposal paragraphs.
   - Grammar, structure, and phrasing were refined with AI suggestions.
   - All technical claims in the prose were independently verified before inclusion.

2. **Organizing Findings into Tables**
   - After running 65+ MATLAB scripts manually, AI helped format the raw findings into structured Markdown tables (the master findings table, batch findings files, and the README).
   - The *content* of every finding came from my own MATLAB terminal sessions.

3. **Code Scaffolding for Research Scripts**
   - Some MATLAB scripts were initially drafted with AI help (e.g., generating boilerplate for loading `carbig`, setting up comparison matrices).
   - Every script was then **hand-edited** to test the specific behavioral question, **run in MATLAB R2024b** (or Octave where noted), and the raw terminal output was captured verbatim.

4. **Reviewing the Proposal for Gaps**
   - Two separate LLM reviews were conducted (referenced in `v5_planning.md` as "the two reviews") to find technical inconsistencies in V4.
   - Each flagged issue was **independently evaluated** by me. Several were rejected as non-issues (see "Part 3: Things NOT to change" in `v5_planning.md`).

5. **Repository Structure and Automation**
   - AI assisted with scripting the initial repository structure (`scripts/`, `outputs/`, `findings/`) and generating template files.
   - All file contents were populated from actual research outputs.

---

## How I Understand the Entire Process and Logic

### The Problem

GNU Octave's `statistics` package lacks `fitlm`, `LinearModel`, `CompactLinearModel`, and `stepwiselm` — four of the most commonly used functions in MATLAB's Statistics Toolbox. Students, researchers, and MATLAB-to-Octave migrants hit this gap constantly.

### What I Did to Understand the Problem

I didn't rely on documentation alone. MATLAB's documentation for `LinearModel` is incomplete — it doesn't specify:
- Whether `LogLikelihood` uses SSE/n or SSE/DFE (answer: SSE/n — the MLE estimator)
- The exact columns of the `Diagnostics` table (answer: 7 columns including `HatMatrix` as a `Leverage` alias)
- How `stepwiselm` handles categorical variables (answer: block F-test, entire group enters/exits atomically)
- What `anova('summary')` does differently from `anova('components')` (answer: completely different table with Total/Model/Residual/LOF rows)
- What happens when you `predict` with an unseen category (answer: returns NaN silently, no error)

I wrote **65 independent MATLAB scripts**, each testing one specific behavioral question. Every script was:
1. Written to isolate one question
2. Run in MATLAB R2024b with the Statistics Toolbox
3. Output captured verbatim as a `.txt` file
4. Concluded with a `CONCLUSION:` line stating the verified behavior

### My Understanding of the Architecture

The proposal's architecture is not copied from anywhere — it was **derived from the behavioral findings**. Here's how I understand the key design decisions:

#### Class Hierarchy: CompactLinearModel → LinearModel
- `CompactLinearModel` stores everything needed for prediction: coefficients, covariance matrix, formula, variable info, SSE/SSR/SST.
- `LinearModel` adds observation-level data: Diagnostics, Residuals, Fitted values, ObservationInfo.
- This split is intentional: `compact(mdl)` strips training data for deployment.
- **I verified this split** with script S1.8, which enumerated every property on both classes.

#### QR Decomposition for Fitting
- The `lm_qr_fit.m` function uses QR decomposition (`[Q,R,perm] = qr(X, 0)`) rather than the normal equations (`X'X\X'y`).
- Reason: QR is numerically stable for rank-deficient designs. Script S5.5 confirmed MATLAB warns (not errors) on rank deficiency and sets SE=0 for dropped terms.

#### parseWilkinsonFormula as the Design Matrix Engine
- Octave's `statistics` package already has `parseWilkinsonFormula` with a `'model_matrix'` mode.
- I tested it directly (scripts S5.10, S5.11 in Octave) and found: (1) column order differs from MATLAB (sorts by binary row value), (2) interaction terms need the formula pre-expanded, (3) shorthand strings like `'linear'` must be converted to Wilkinson notation first.
- The proposal wraps this in `lm_design_matrix.m` to handle these quirks.

#### Diagnostics Without Refitting
- All 7 diagnostic columns (Leverage, Cook's D, DFFITS, S2_i, CovRatio, Dfbetas, HatMatrix) can be computed from the hat matrix diagonal `h`, raw residuals, MSE, and coefficient count.
- **No leave-one-out refitting loops.** Script S4.5 proved every formula is exact and O(n) or O(np).
- The CovRatio formula (`((DFE-1 + r_stud²)/DFE)^(-p) / (1-h)`) was verified to machine precision (2.22e-16) across 392 observations in S4.9.

#### stepwiselm as Alternating Forward-Backward
- Script S6.6 proved the loop is alternating (try add, then try remove), not simultaneous.
- Categorical variables enter/exit as blocks via an F-test on the rank difference (scripts S6.4, S6.7).
- There is no `'Direction'` parameter in MATLAB's `stepwiselm` (script S6.2) — direction is controlled entirely via `ModelSpec`, `Lower`, and `Upper`.

#### Information Criteria
- `LogLikelihood` uses σ² = SSE/n (the MLE estimator), NOT MSE = SSE/DFE. This matters — using the wrong estimator shifts AIC/BIC by several units.
- AIC = −2LL + 2p (where p = number of coefficients, NOT p+1 as some textbooks suggest).
- BIC = −2LL + p·log(n). CAIC = BIC + p.
- All confirmed to numerical precision in scripts S1.4, S8.1.

## Summary

| Aspect | AI's Role | My Role |
|--------|-----------|---------|
| MATLAB scripts (65) | Some boilerplate scaffolding | Wrote logic, ran in MATLAB, captured output |
| Behavioral findings | Formatting into tables | Derived from my own experiments |
| Architecture decisions | None | Designed from findings |
| Proposal prose | Drafting assistance, grammar | All technical claims verified by me |
| Formula verification | None | Confirmed numerically in MATLAB |
| V5 review | Flagged potential issues | Evaluated each; rejected several |
| Repository setup | Template structure | Populated with real data |

**Bottom line:** AI made me faster at writing and organizing. It did not make design decisions, run MATLAB, or verify behavioral findings. Every conclusion in this proposal is backed by a script I wrote, ran, and interpreted myself.
