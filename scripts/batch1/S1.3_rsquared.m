%% S1.3_rsquared.m
%% Question: Rsquared format
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

r2 = mdl.Rsquared;
fprintf('class(Rsquared): %s\n', class(r2))
fprintf('Ordinary:  %.10g\n', r2.Ordinary)
fprintf('Adjusted:  %.10g\n', r2.Adjusted)
if isstruct(r2)
    fprintf('All fields: %s\n', strjoin(fieldnames(r2)', ', '))
end
