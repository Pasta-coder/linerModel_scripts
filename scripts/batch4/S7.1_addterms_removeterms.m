%% S7.1_addterms_removeterms.m
%% Question: addTerms / removeTerms
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight');

mdl2 = addTerms(mdl, 'Horsepower');
fprintf('addTerms Horsepower: %s\n', char(mdl2.Formula))
mdl3 = addTerms(mdl, 'Origin');
fprintf('addTerms Origin: %s\n', char(mdl3.Formula))
fprintf('CoefficientNames: %s\n', strjoin(mdl3.CoefficientNames, ', '))
mdl4 = addTerms(mdl, 'Weight:Horsepower');
fprintf('addTerms interaction: %s\n', char(mdl4.Formula))

mdl5 = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
mdl6 = removeTerms(mdl5, 'Horsepower');
fprintf('removeTerms Horsepower: %s\n', char(mdl6.Formula))
fprintf('Before DFE=%d  After DFE=%d\n', mdl5.DFE, mdl6.DFE)
fprintf('Origin preserved: %d\n', mdl3.VariableInfo{'Origin','IsCategorical'})
