%% S5.6_formula_numeric_input.m
%% Question: fitlm formula string + numeric input
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); X=randn(50,3); y=X*[1;2;3]+randn(50,1);
mdl = fitlm(X, y, 'y ~ x1 + x2');
fprintf('Formula string with numeric: %s\n', char(mdl.Formula))
mdl2 = fitlm(X, y, 'VarNames', {'A','B','C','response'});
fprintf('With VarNames: %s\n', char(mdl2.Formula))
mdl3 = fitlm(X, y, 'interactions');
fprintf('Shorthand interactions: %s\n', char(mdl3.Formula))
