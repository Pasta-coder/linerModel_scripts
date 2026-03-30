%% S5.9_no_intercept.m
%% Question: No-intercept model
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


rng(42); X=randn(50,2); y=X*[1;2]+randn(50,1);
tbl = table(X(:,1),X(:,2),y,'VariableNames',{'x1','x2','y'});
mdl1 = fitlm(tbl, 'linear', 'Intercept', false);
fprintf('Intercept=false: %s  HasIntercept=%d\n', char(mdl1.Formula), mdl1.Formula.HasIntercept)
fprintf('NumCoefficients: %d\n', mdl1.NumCoefficients)
disp(mdl1.Coefficients)
try; mdl2 = fitlm(tbl, 'y ~ 0 + x1 + x2'); fprintf('y~0+x: OK\n'); catch e; fprintf('y~0+x: INVALID — %s\n', e.message(1:60)); end
try; mdl3 = fitlm(tbl, 'y ~ -1 + x1 + x2'); fprintf('y~-1+x: %s\n', char(mdl3.Formula)); catch; end
