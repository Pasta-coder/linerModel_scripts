%% S6.3_stepwiselm_direction.m
%% Question: stepwiselm direction control
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, Cylinders, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','Cylinders','MPG','Origin'});
tbl = rmmissing(tbl);

fprintf('=== Forward-like (start=constant, Lower=constant) ===\n')
mdl_fwd = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Lower', 'constant', 'Verbose', 2);
fprintf('Result: %s\n', char(mdl_fwd.Formula))

fprintf('\n=== Backward-like (start=linear) ===\n')
mdl_bwd = stepwiselm(tbl, 'linear', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Verbose', 2);
fprintf('Result: %s\n', char(mdl_bwd.Formula))

fprintf('\n=== AIC criterion ===\n')
mdl_aic = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Criterion', 'aic', 'Verbose', 1);
fprintf('Result: %s\n', char(mdl_aic.Formula))

mdl_aic2 = stepwiselm(tbl, 'constant', 'ResponseVar', 'MPG', ...
    'CategoricalVars', {'Origin'}, 'Upper', 'linear', 'Criterion', 'aic', 'PEnter', 0.0001, 'Verbose', 0);
fprintf('AIC PEnter=0.0001 same as default: %d\n', ...
    isequal(sort(mdl_aic.CoefficientNames), sort(mdl_aic2.CoefficientNames)))
