%% S1.7_formula_object.m
%% Question: Formula object
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

f = mdl.Formula;
fprintf('class(Formula): %s\n', class(f))
fprintf('Formula as string: '); disp(f)
props_f = properties(f);
fprintf('Formula properties:\n')
for i = 1:numel(props_f)
    v = f.(props_f{i});
    fprintf('  %-20s class=%s\n', props_f{i}, class(v));
end
