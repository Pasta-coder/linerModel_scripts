%% S5.3_fitlm_exclude.m
%% Question: fitlm Exclude argument
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); X = randn(20,2); y = X*[1;2] + randn(20,1);
excl_logical = false(20,1); excl_logical([3,7,15]) = true;
mdl_l = fitlm(X, y, 'Exclude', excl_logical);
mdl_i = fitlm(X, y, 'Exclude', [3,7,15]);
fprintf('Logical: NumObservations=%d\n', mdl_l.NumObservations)
fprintf('Index:   NumObservations=%d\n', mdl_i.NumObservations)
fprintf('Coefficients identical: %d\n', max(abs(mdl_l.Coefficients.Estimate - mdl_i.Coefficients.Estimate)) < 1e-10)
