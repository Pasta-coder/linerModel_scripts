%% S6.7_stepwiselm_weights_intercept.m
%% Question: stepwiselm Weights / Intercept
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
w = rand(height(tbl),1)*0.5+0.75;
mdl_w = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Weights', w, 'Verbose', 0);
fprintf('With Weights: %s\n', char(mdl_w.Formula))

mdl_noint = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Intercept', false, 'Verbose', 0);
fprintf('Intercept=false: %s  HasIntercept=%d\n', char(mdl_noint.Formula), mdl_noint.Formula.HasIntercept)
