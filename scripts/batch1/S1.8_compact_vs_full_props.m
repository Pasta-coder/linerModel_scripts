%% S1.8_compact_vs_full_props.m
%% Question: CompactLinearModel vs LinearModel properties
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl   = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
cmpct = compact(mdl);

fprintf('class(compact(mdl)): %s\n', class(cmpct))
full_props    = properties(mdl);
compact_props = properties(cmpct);
fprintf('\nProperties in LinearModel but NOT in CompactLinearModel:\n')
for p = setdiff(full_props, compact_props)'
    fprintf('  %s\n', p{1});
end
fprintf('\nProperties in BOTH:\n')
for p = intersect(full_props, compact_props)'
    fprintf('  %s\n', p{1});
end
