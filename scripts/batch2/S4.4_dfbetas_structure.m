%% S4.4_dfbetas_structure.m
%% Question: Dfbetas matrix shape / HatMatrix
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl  = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
diag = mdl.Diagnostics;

fprintf('size(diag.Dfbetas) = [%s]\n', num2str(size(diag.Dfbetas)))
fprintf('class: %s\n', class(diag.Dfbetas))
fprintf('First 3 Dfbetas rows:\n'); disp(diag.Dfbetas(1:3,:))
fprintf('NumCoefficients = %d\n', mdl.NumCoefficients)
fprintf('diag{1,''Dfbetas''}: '); disp(diag{1,'Dfbetas'})
fprintf('diag{:,''Dfbetas''} size: [%s]\n', num2str(size(diag{:,'Dfbetas'})))
fprintf('\nHatMatrix row 1: %.6f  Leverage(1): %.6f  same=%d\n', ...
    diag.HatMatrix(1), diag.Leverage(1), abs(diag.HatMatrix(1)-diag.Leverage(1))<1e-8)
