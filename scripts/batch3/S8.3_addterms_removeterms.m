%% S8.3_addterms_removeterms.m
%% Question: addTerms/removeTerms (full)
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight');

mdl2 = addTerms(mdl, 'Horsepower');
fprintf('addTerms Horsepower: class=%s  formula=%s\n', class(mdl2), char(mdl2.Formula))
mdl3 = addTerms(mdl, 'Origin');
fprintf('addTerms Origin: %s\n', strjoin(mdl3.CoefficientNames, ', '))
mdl5 = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
mdl6 = removeTerms(mdl5, 'Horsepower');
fprintf('removeTerms: DFE %d→%d (increased by 1)\n', mdl5.DFE, mdl6.DFE)
