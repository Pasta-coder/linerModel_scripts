%% S6.1_stepwiselm_defaults.m
%% Question: stepwiselm defaults
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, Cylinders, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','Cylinders','MPG','Origin'});
tbl = rmmissing(tbl);
fprintf('=== stepwiselm with all defaults ===\n')
mdl = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', 'CategoricalVars', {'Origin'});
fprintf('Final formula: %s\n', char(mdl.Formula))
disp(mdl.Coefficients)
