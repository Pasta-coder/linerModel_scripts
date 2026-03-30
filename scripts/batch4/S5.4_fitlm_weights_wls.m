%% S5.4_fitlm_weights_wls.m
%% Question: fitlm Weights / WLS MSE
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); n=50; X=randn(n,2); y=X*[1;2]+randn(n,1); w=abs(randn(n,1))+0.1;
mdl_ols = fitlm(X, y);
mdl_wls = fitlm(X, y, 'Weights', w);
fprintf('OLS MSE: %.6f\nWLS MSE: %.6f\n', mdl_ols.MSE, mdl_wls.MSE)
r = mdl_wls.Residuals.Raw;
MSE_manual = sum(w .* r.^2) / mdl_wls.DFE;
fprintf('WLS MSE manual = sum(w.*r^2)/DFE = %.6f  match=%d\n', MSE_manual, abs(MSE_manual-mdl_wls.MSE)<1e-6)
