%% S1.5_variableinfo.m
%% Question: VariableInfo table
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

disp('--- VariableInfo ---')
disp(mdl.VariableInfo)
fprintf('Column names: %s\n', strjoin(mdl.VariableInfo.Properties.VariableNames, ', '))
fprintf('Row names:    %s\n', strjoin(mdl.VariableInfo.Properties.RowNames, ', '))
