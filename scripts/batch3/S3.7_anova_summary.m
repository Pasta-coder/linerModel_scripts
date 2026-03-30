%% S3.7_anova_summary.m
%% Question: anova summary / Lack of Fit
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

fprintf('=== summary on real data (categorical → replicates) ===\n')
disp(anova(mdl, 'summary'))

rng(42); n = 50; x1 = (1:n)'; x2 = randn(n,1); y = x1 + x2 + randn(n,1);
mdl2 = fitlm([x1,x2], y);
fprintf('=== summary on unique continuous predictors (no replicates) ===\n')
disp(anova(mdl2, 'summary'))

mdl3 = fitlm(tbl, 'MPG ~ 1');
fprintf('=== summary on intercept-only model ===\n')
disp(anova(mdl3, 'summary'))

t = anova(mdl, 'summary');
fprintf('ModelFitVsNullModel.Fstat = anova summary Model F: match=%d\n', ...
    abs(mdl.ModelFitVsNullModel.Fstat - t{'Model','F'}) < 1e-6)
