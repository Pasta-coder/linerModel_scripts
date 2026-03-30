%% S5.2_fitlm_modelspec_shorthands.m
%% Question: fitlm modelspec shorthands
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
tbl = table(Weight, Horsepower, MPG);
tbl = rmmissing(tbl);
specs = {'constant','linear','interactions','quadratic','purequadratic'};
for i = 1:numel(specs)
    try
        mdl = fitlm(tbl, specs{i});
        fprintf('%-20s -> %s\n', specs{i}, char(mdl.Formula))
    catch e
        fprintf('%-20s -> ERROR: %s\n', specs{i}, e.message(1:min(50,end)))
    end
end
