%% S4.8_dfbetas_matrix_shape.m
%% Question: Dfbetas n×p shape (detailed)
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl  = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
diag = mdl.Diagnostics;

fprintf('size(diag.Dfbetas) = [%s]  class=%s\n', num2str(size(diag.Dfbetas)), class(diag.Dfbetas))
fprintf('NumCoefficients = %d  → Dfbetas is n×p matrix\n', mdl.NumCoefficients)
fprintf('First row (all %d coefs): %s\n', mdl.NumCoefficients, num2str(diag{1,'Dfbetas'},'%.6f '))

rng(42); n=30; x=randn(n,1); y=2*x+randn(n,1);
mdl2 = fitlm(x, y);
fprintf('\nSimple 2-coef model: Dfbetas size=[%s]\n', num2str(size(mdl2.Diagnostics.Dfbetas)))
