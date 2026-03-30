%% S4.2_diagnostics_columns.m
%% Question: Diagnostics 7 columns
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl  = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
diag = mdl.Diagnostics;

fprintf('Diagnostics columns: %s\n', strjoin(diag.Properties.VariableNames, ', '))
disp(diag(1:3,:))

MSE = mdl.MSE; p = mdl.NumEstimatedCoefficients;
h   = diag.Leverage; r = mdl.Residuals.Raw;
CD_manual = r.^2 .* h ./ (p .* MSE .* (1-h).^2);
fprintf('Cook''s D max diff: %.3e  match=%d\n', max(abs(CD_manual-diag.CooksDistance)), max(abs(CD_manual-diag.CooksDistance))<1e-6)

r_stud = mdl.Residuals.Studentized;
DFFITS_manual = r_stud .* sqrt(h ./ (1-h));
fprintf('DFFITS = Studentized*sqrt(h/(1-h)) max diff: %.3e  match=%d\n', ...
    max(abs(DFFITS_manual-diag.Dffits)), max(abs(DFFITS_manual-diag.Dffits))<1e-6)
