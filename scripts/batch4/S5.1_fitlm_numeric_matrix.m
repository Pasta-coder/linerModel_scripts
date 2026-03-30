%% S5.1_fitlm_numeric_matrix.m
%% Question: fitlm numeric matrix input
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); X = randn(50,3); y = X*[1;2;3] + randn(50,1);
mdl = fitlm(X, y);
fprintf('Formula: %s\n', char(mdl.Formula))
fprintf('CoefficientNames: %s\n', strjoin(mdl.CoefficientNames, ', '))
disp(mdl.VariableInfo)
mdl2 = fitlm(X, y, 'VarNames', {'A','B','C','response'});
fprintf('With VarNames formula: %s\n', char(mdl2.Formula))
