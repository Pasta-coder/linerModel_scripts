%% S9.1_disp_format.m
%% Question: disp output format
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl   = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
cmpct = compact(mdl);

fprintf('=== disp(LinearModel) ===\n'); disp(mdl)
fprintf('=== disp(CompactLinearModel) ===\n'); disp(cmpct)
