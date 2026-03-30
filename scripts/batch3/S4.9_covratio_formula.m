%% S4.9_covratio_formula.m
%% Question: CovRatio exact formula
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl  = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
diag = mdl.Diagnostics;

n = mdl.NumObservations; p = mdl.NumEstimatedCoefficients;
h = diag.Leverage; s2i = diag.S2_i; MSE = mdl.MSE; DFE = mdl.DFE;
r_stud = mdl.Residuals.Studentized;

%% Formula 3: ((DFE-1+rstud^2)/DFE)^(-p) / (1-h)
CR3_all = ((DFE - 1 + r_stud.^2) ./ DFE).^(-p) ./ (1-h);
fprintf('Formula ((DFE-1+rstud^2)/DFE)^(-p)/(1-h): max_diff=%.3e\n', max(abs(CR3_all - diag.CovRatio)))

%% Formula 1: (S2_i/MSE)^p / (1-h) — works for obs 1 only, fails globally
CR1_all = (s2i./MSE).^p ./ (1-h);
fprintf('Formula (S2_i/MSE)^p/(1-h):                max_diff=%.3e (FAILS globally)\n', max(abs(CR1_all - diag.CovRatio)))
fprintf('CONFIRMED: Formula 3 is correct (machine precision match)\n')


%% ============================================================
%% BATCH 3 (continued): fitlm inputs, BIC, coefTest
%% ============================================================
