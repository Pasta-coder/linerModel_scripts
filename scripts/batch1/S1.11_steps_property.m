%% S1.11_steps_property.m
%% Question: Steps property
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, Cylinders, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','Cylinders','MPG','Origin'});
tbl = rmmissing(tbl);

mdl_fit = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
fprintf('Steps from fitlm: class=%s\n', class(mdl_fit.Steps))
fprintf('Steps value: '); disp(mdl_fit.Steps)

mdl_sw = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Verbose', 0);
s = mdl_sw.Steps;
fprintf('Steps from stepwiselm: class=%s\n', class(s))
fprintf('Fields: %s\n', strjoin(fieldnames(s)', ', '))
fprintf('Criterion: %s\n', s.Criterion)
fprintf('PEnter: %.4f  PRemove: %.4f\n', s.PEnter, s.PRemove)
fprintf('History size: %dx%d\n', size(s.History))
fprintf('History columns: %s\n', strjoin(s.History.Properties.VariableNames, ', '))
disp(s.History)
