%% S8.1_bic_caic_formula.m
%% Question: BIC and CAIC formulas
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

n = mdl.NumObservations; p = mdl.NumEstimatedCoefficients; LL = mdl.LogLikelihood;
mc = mdl.ModelCriterion;
fprintf('MATLAB BIC  = %.6f\n', mc.BIC)
fprintf('MATLAB CAIC = %.6f\n', mc.CAIC)
fprintf('Manual -2LL + p*log(n)     = %.6f  match=%d\n', -2*LL+p*log(n), abs(-2*LL+p*log(n)-mc.BIC)<1e-4)
fprintf('Manual BIC + p             = %.6f  match=%d\n', -2*LL+p*log(n)+p, abs(-2*LL+p*log(n)+p-mc.CAIC)<1e-4)
fprintf('Manual -2LL + p*(log(n)+1) = %.6f  match=%d\n', -2*LL+p*(log(n)+1), abs(-2*LL+p*(log(n)+1)-mc.CAIC)<1e-4)
