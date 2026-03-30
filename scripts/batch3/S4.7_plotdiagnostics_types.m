%% S4.7_plotdiagnostics_types.m
%% Question: plotDiagnostics valid criteria
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

criteria = {'cookd','leverage','dffits','s2_i','covratio','dfbetas','CooksDistance','Leverage'};
for i = 1:numel(criteria)
    try
        h = plotDiagnostics(mdl, criteria{i}); close(gcf);
        fprintf('  %-15s  OK\n', criteria{i})
    catch e
        fprintf('  %-15s  ERROR: %s\n', criteria{i}, e.message(1:min(60,end)))
    end
end
