%% S1.1_property_inventory.m
%% Question: LinearModel property inventory
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

props = properties(mdl);
fprintf('%-35s %-20s\n', 'Property', 'Class');
fprintf('%s\n', repmat('-',1,57));
for i = 1:numel(props)
    v = mdl.(props{i});
    fprintf('%-35s %-20s\n', props{i}, class(v));
end
