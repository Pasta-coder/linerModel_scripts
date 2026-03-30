%% S1.13_numvariables.m
%% Question: NumVariables vs NumPredictors
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

fprintf('NumVariables  = %d\n', mdl.NumVariables)
fprintf('NumPredictors = %d\n', mdl.NumPredictors)
fprintf('NumCoefficients = %d\n', mdl.NumCoefficients)
fprintf('NumEstimatedCoefficients = %d\n', mdl.NumEstimatedCoefficients)
fprintf('Table had %d columns total\n', width(tbl))
