%% S7.2_step_method.m
%% Question: step method
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, Cylinders, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','Cylinders','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight');

mdl2 = step(mdl);
fprintf('After step(): %s\n', char(mdl2.Formula))
fprintf('Return class: %s\n', class(mdl2))

mdl3 = step(mdl, 'NSteps', 1);
fprintf('After step(NSteps=1): %s\n', char(mdl3.Formula))

mdl4 = step(mdl, 'Criterion', 'aic');
fprintf('After step(Criterion=aic): %s\n', char(mdl4.Formula))

mdl5 = step(mdl, 'Upper', 'linear');
fprintf('After step(Upper=linear): %s\n', char(mdl5.Formula))
