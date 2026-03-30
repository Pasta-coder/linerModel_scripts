%% S10.6_steps_history_remove.m
%% Question: Steps.History Remove action
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, Cylinders, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','Cylinders','MPG','Origin'});
tbl = rmmissing(tbl);

mdl = stepwiselm(tbl, 'linear', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', ...
    'PEnter', 0.05, 'PRemove', 0.10, 'Verbose', 1);
fprintf('Final: %s\n', char(mdl.Formula))
fprintf('\nHistory:\n')
h = mdl.Steps.History;
disp(h)
fprintf('Columns: %s\n', strjoin(h.Properties.VariableNames, ', '))
