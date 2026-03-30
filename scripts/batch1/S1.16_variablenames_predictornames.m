%% S1.16_variablenames_predictornames.m
%% Question: VariableNames and PredictorNames
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

fprintf('VariableNames (class=%s):\n', class(mdl.VariableNames))
disp(mdl.VariableNames)
fprintf('PredictorNames (class=%s):\n', class(mdl.PredictorNames))
disp(mdl.PredictorNames)
fprintf('ResponseName: %s\n', mdl.ResponseName)
fprintf('numel(VariableNames) = %d\n', numel(mdl.VariableNames))
fprintf('numel(PredictorNames) = %d\n', numel(mdl.PredictorNames))
fprintf('NumVariables = %d\n', mdl.NumVariables)
fprintf('NumPredictors = %d\n', mdl.NumPredictors)


%% ============================================================
%% BATCH 2: predict, anova, Diagnostics
%% ============================================================
