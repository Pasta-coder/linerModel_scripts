%% S5.5_fitlm_rank_deficiency.m
%% Question: fitlm rank deficiency
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); n=30; x1=randn(n,1); x2=2*x1; y=x1+randn(n,1);
tbl = table(x1, x2, y);
mdl = fitlm(tbl, 'y ~ x1 + x2');
disp('--- Rank deficient model coefficients ---')
disp(mdl.Coefficients)
fprintf('NumCoefficients: %d\n', mdl.NumCoefficients)
fprintf('NumEstimatedCoefficients: %d\n', mdl.NumEstimatedCoefficients)
fprintf('SE for dropped coefficient x1: %.4f (should be 0)\n', mdl.Coefficients.SE(2))
