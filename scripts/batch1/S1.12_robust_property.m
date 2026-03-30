%% S1.12_robust_property.m
%% Question: Robust property
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl   = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
cmpct = compact(mdl);

fprintf('Robust on LinearModel: class=%s  isempty=%d\n', class(mdl.Robust), isempty(mdl.Robust))
fprintf('Robust on compact:     class=%s  isempty=%d\n', class(cmpct.Robust), isempty(cmpct.Robust))
