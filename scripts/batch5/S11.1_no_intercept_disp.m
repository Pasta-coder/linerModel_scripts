%% S11.1_no_intercept_disp.m
%% Question: No-intercept disp format
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin', 'Intercept', false);
fprintf('Formula string: %s\n', char(mdl.Formula))
fprintf('HasIntercept: %d\n', mdl.Formula.HasIntercept)
fprintf('\ndisp output:\n'); disp(mdl)
fprintf('Rsquared: Ordinary=%.4f Adjusted=%.4f\n', mdl.Rsquared.Ordinary, mdl.Rsquared.Adjusted)
fprintf('SST: %.4f\n', mdl.SST)
