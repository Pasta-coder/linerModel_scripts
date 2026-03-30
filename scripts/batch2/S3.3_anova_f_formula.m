%% S3.3_anova_f_formula.m
%% Question: anova F-statistic formula
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

t = anova(mdl);
MSE = mdl.MSE;
fprintf('Manual F-stat verification:\n')
fprintf('%-15s  SS        DF  F_reported   F_manual    match\n', 'Term')
terms = t.Properties.RowNames;
terms = terms(~strcmp(terms,'Error'));
for i = 1:numel(terms)
    SS  = t{terms{i}, 'SumSq'};
    df  = t{terms{i}, 'DF'};
    F_r = t{terms{i}, 'F'};
    F_m = SS / (df * MSE);
    fprintf('%-15s  %8.3f  %3d  %10.4f  %10.4f  %d\n', ...
        terms{i}, SS, df, F_r, F_m, abs(F_r-F_m)<1e-4)
end
fprintf('\nError SS matches mdl.SSE: %d\n', abs(t{'Error','SumSq'} - mdl.SSE) < 1e-6)
