%% S11.2_stepwiselm_intercept_numeric.m
%% Question: stepwiselm Intercept=false numeric
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); n=100; x=randn(n,1); y=2*x+randn(n,1);
tbl = table(x, y);
mdl_fit = fitlm(tbl, 'linear', 'Intercept', false);
fprintf('fitlm Intercept=false: %s  HasIntercept=%d\n', char(mdl_fit.Formula), mdl_fit.Formula.HasIntercept)
mdl_sw = stepwiselm(tbl, 'constant', 'ResponseVar', 'y', 'Upper', 'linear', 'Intercept', false, 'Verbose', 1);
fprintf('stepwiselm Intercept=false: %s  HasIntercept=%d\n', char(mdl_sw.Formula), mdl_sw.Formula.HasIntercept)
try
    mdl_sw2 = stepwiselm(tbl, 'y ~ x - 1', 'ResponseVar', 'y', 'Verbose', 0);
    fprintf('y~x-1 starting model: %s  HasIntercept=%d\n', char(mdl_sw2.Formula), mdl_sw2.Formula.HasIntercept)
catch e
    fprintf('y~x-1 error: %s\n', e.message)
end
