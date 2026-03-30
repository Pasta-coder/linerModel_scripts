%% S1.4_loglikelihood_formula.m
%% Question: LogLikelihood formula
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03

%% Also verifies AIC, AICc, BIC, CAIC formulas.

load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

n   = mdl.NumObservations;
SSE = mdl.SSE;
DFE = mdl.DFE;
p   = mdl.NumEstimatedCoefficients;
MSE = mdl.MSE;

fprintf('MATLAB LogLikelihood = %.10g\n', mdl.LogLikelihood)
sigma2_mle  = SSE / n;
sigma2_reml = SSE / DFE;
LL_mle  = -n/2*log(2*pi) - n/2*log(sigma2_mle)  - n/2;
LL_mse  = -n/2*log(2*pi) - n/2*log(sigma2_reml) - n/2;
fprintf('LL using sigma2=SSE/n   = %.10g  diff=%.3e\n', LL_mle,  abs(mdl.LogLikelihood - LL_mle))
fprintf('LL using sigma2=SSE/DFE = %.10g  diff=%.3e\n', LL_mse,  abs(mdl.LogLikelihood - LL_mse))

mc = mdl.ModelCriterion;
fprintf('\nAIC  (MATLAB) = %.10g\n', mc.AIC)
fprintf('AICc (MATLAB) = %.10g\n', mc.AICc)
fprintf('BIC  (MATLAB) = %.10g\n', mc.BIC)
fprintf('CAIC (MATLAB) = %.10g\n', mc.CAIC)

LL = mdl.LogLikelihood;
fprintf('\nManual: -2*LL + 2*p     = %.10g\n', -2*LL + 2*p)
fprintf('Manual: -2*LL + 2*(p+1) = %.10g\n', -2*LL + 2*(p+1))
fprintf('Manual AICc (k=p):   -2*LL + 2*p + 2*p*(p+1)/(n-p-1) = %.10g\n', ...
    -2*LL + 2*p + 2*p*(p+1)/(n-p-1))
fprintf('Manual BIC: -2*LL + p*log(n) = %.10g\n', -2*LL + p*log(n))
fprintf('Manual CAIC: -2*LL + p*(log(n)+1) = %.10g\n', -2*LL + p*(log(n)+1))
