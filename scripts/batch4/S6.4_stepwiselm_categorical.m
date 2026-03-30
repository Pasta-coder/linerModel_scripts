%% S6.4_stepwiselm_categorical.m
%% Question: stepwiselm block F-test (categorical)
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); n=90; x=randn(n,1);
grp = categorical(repmat({'A';'B';'C'},30,1));
y = x + (grp=='B') + 2*(grp=='C') + randn(n,1);
tbl_s = table(x, grp, y);
mdl = stepwiselm(tbl_s, 'constant', 'ResponseVar', 'y', ...
    'CategoricalVars', {'grp'}, 'Upper', 'linear', 'Verbose', 2);
fprintf('Result: %s\n', char(mdl.Formula))
fprintf('CoefficientNames: %s\n', strjoin(mdl.CoefficientNames, ', '))
fprintf('(grp enters as single step with DF=L-1=2)\n')
