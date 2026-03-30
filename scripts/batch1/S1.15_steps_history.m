%% S1.15_steps_history.m
%% Question: Steps.History columns / Remove action
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, Cylinders, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','Cylinders','MPG','Origin'});
tbl = rmmissing(tbl);

%% Forward: shows Add actions
mdl_fwd = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Verbose', 0);
fprintf('Forward History (%dx%d):\n', size(mdl_fwd.Steps.History))
fprintf('Columns: %s\n', strjoin(mdl_fwd.Steps.History.Properties.VariableNames, ', '))
disp(mdl_fwd.Steps.History)

%% Backward: shows Remove actions
mdl_bwd = stepwiselm(tbl, 'linear', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', ...
    'PEnter', 0.05, 'PRemove', 0.10, 'Verbose', 0);
fprintf('Backward History (shows Remove):\n')
disp(mdl_bwd.Steps.History)
fprintf('Actions: ');
for i = 1:height(mdl_bwd.Steps.History)
    fprintf('%s ', mdl_bwd.Steps.History.Action{i});
end
fprintf('\n')
