%% S6.6_stepwiselm_loop_structure.m
%% Question: stepwiselm loop structure
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
fprintf('=== Verbose=2 to see full candidate list each step ===\n')
mdl = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Verbose', 2);
fprintf('Final: %s\n', char(mdl.Formula))
