%% S4.5_diagnostics_storability.m
%% Question: All diagnostics without refitting
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl  = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
diag = mdl.Diagnostics;

MSE = mdl.MSE; p = mdl.NumEstimatedCoefficients; n = mdl.NumObservations;
r_raw = mdl.Residuals.Raw; h = diag.Leverage;
s2_i = (MSE*(n-p) - r_raw.^2./(1-h)) / (n-p-1);
r_stud_from_s2i = r_raw ./ sqrt(s2_i .* (1-h));
fprintf('Studentized from S2_i formula: max diff = %.3e  match=%d\n', ...
    max(abs(r_stud_from_s2i - mdl.Residuals.Studentized)), ...
    max(abs(r_stud_from_s2i - mdl.Residuals.Studentized)) < 1e-6)
fprintf('S2_i formula match: max diff = %.3e\n', max(abs(s2_i - diag.S2_i)))
