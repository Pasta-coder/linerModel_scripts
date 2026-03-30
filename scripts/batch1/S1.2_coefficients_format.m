%% S1.2_coefficients_format.m
%% Question: Coefficients table format
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
tbl = table(Weight, Horsepower, MPG, Origin, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

disp('--- Coefficients table ---')
disp(mdl.Coefficients)
fprintf('Column names: %s\n', strjoin(mdl.Coefficients.Properties.VariableNames, ', '))
fprintf('Row names:    %s\n', strjoin(mdl.Coefficients.Properties.RowNames, ', '))
fprintf('Size: %dx%d\n', size(mdl.Coefficients))
fprintf('First row name (intercept): ''%s''\n', mdl.Coefficients.Properties.RowNames{1})
