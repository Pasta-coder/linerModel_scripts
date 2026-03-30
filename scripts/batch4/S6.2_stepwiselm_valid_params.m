%% S6.2_stepwiselm_valid_params.m
%% Question: stepwiselm valid parameters
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, Cylinders, MPG, Origin_cat, ...
    'VariableNames', {'Weight','Horsepower','Cylinders','MPG','Origin'});
tbl = rmmissing(tbl);

candidate_params = {'Criterion','PEnter','PRemove','NSteps','Verbose', ...
    'Upper','Lower','CategoricalVars','Direction','Weights','ResponseVar','Intercept'};
fprintf('Testing parameter names:\n')
for i = 1:numel(candidate_params)
    try
        switch candidate_params{i}
            case {'PEnter'}
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},0.05,'PRemove',0.10);
            case {'PRemove'}
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,'PEnter',0.05,candidate_params{i},0.10);
            case 'NSteps'
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},1);
            case 'Verbose'
                stepwiselm(tbl,'constant','ResponseVar','MPG',candidate_params{i},0);
            case {'Upper','Lower'}
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},'linear');
            case 'CategoricalVars'
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},{'Origin'});
            case 'Criterion'
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},'sse');
            case 'Direction'
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},'forward');
            case 'Weights'
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},ones(height(tbl),1));
            case 'Intercept'
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},true);
            otherwise
                stepwiselm(tbl,'constant','ResponseVar','MPG','Verbose',0,candidate_params{i},'MPG');
        end
        fprintf('  %-20s  VALID\n', candidate_params{i})
    catch e
        if contains(e.message, 'Invalid parameter name')
            fprintf('  %-20s  INVALID\n', candidate_params{i})
        else
            fprintf('  %-20s  ERROR (other): %s\n', candidate_params{i}, e.message(1:min(60,end)))
        end
    end
end
