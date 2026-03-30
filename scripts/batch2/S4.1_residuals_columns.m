%% S4.1_residuals_columns.m
%% Question: Residuals table columns
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

res = mdl.Residuals;
fprintf('Column names: %s\n', strjoin(res.Properties.VariableNames, ', '))
fprintf('Size: %dx%d\n', size(res))
disp(res(1:5,:))

MSE = mdl.MSE; h = mdl.Diagnostics.Leverage(1); n = mdl.NumObservations; p = mdl.NumEstimatedCoefficients;
r_raw = res.Raw(1); r_pear = res.Pearson(1); r_std = res.Standardized(1); r_stud = res.Studentized(1);

fprintf('Row 1 manual checks:\n')
fprintf('Pearson = raw/sqrt(MSE) = %.6f  reported=%.6f  match=%d\n', ...
    r_raw/sqrt(MSE), r_pear, abs(r_raw/sqrt(MSE)-r_pear)<1e-6)
fprintf('Standardized = raw/sqrt(MSE*(1-h)) = %.6f  reported=%.6f  match=%d\n', ...
    r_raw/sqrt(MSE*(1-h)), r_std, abs(r_raw/sqrt(MSE*(1-h))-r_std)<1e-6)
s2_i_ext = (MSE*(n-p) - r_raw^2/(1-h)) / (n-p-1);
r_stud_ext = r_raw / sqrt(s2_i_ext*(1-h));
fprintf('Studentized (external LOO) = %.6f  reported=%.6f  match=%d\n', ...
    r_stud_ext, r_stud, abs(r_stud_ext-r_stud)<1e-6)
