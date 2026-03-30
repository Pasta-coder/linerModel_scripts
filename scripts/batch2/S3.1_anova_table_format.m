%% S3.1_anova_table_format.m
%% Question: anova table format
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

t = anova(mdl);
disp('--- anova(mdl) default output ---')
disp(t)
fprintf('Column names: %s\n', strjoin(t.Properties.VariableNames, ', '))
fprintf('Row names:    %s\n', strjoin(t.Properties.RowNames, ', '))
