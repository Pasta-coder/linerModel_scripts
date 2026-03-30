%% S4.6_plotresiduals_types.m
%% Question: plotResiduals valid types
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

plot_types = {'histogram','caseorder','fitted','lagged','probability','symmetry','fit'};
for i = 1:numel(plot_types)
    try
        h = plotResiduals(mdl, plot_types{i}); close(gcf);
        fprintf('  %-15s  OK\n', plot_types{i})
    catch e
        fprintf('  %-15s  ERROR: %s\n', plot_types{i}, e.message(1:min(60,end)))
    end
end
try
    h = plotResiduals(mdl, 'histogram', 'ResidualType', 'Studentized'); close(gcf);
    fprintf('  ResidualType arg: OK\n')
catch e
    fprintf('  ResidualType arg: ERROR\n')
end
