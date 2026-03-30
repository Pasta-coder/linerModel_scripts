%% S4.3_compact_errors.m
%% Question: Compact model diagnostic errors
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl   = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
cmpct = compact(mdl);

tests = {'plotDiagnostics(cmpct)', 'cmpct.Diagnostics', 'cmpct.Residuals', 'cmpct.Fitted'};
for i = 1:numel(tests)
    try
        eval(tests{i});
        fprintf('%s: NO ERROR\n', tests{i})
    catch e
        fprintf('%s:\n  ID: %s\n  Msg: %s\n', tests{i}, e.identifier, e.message(1:min(80,end)))
    end
end
