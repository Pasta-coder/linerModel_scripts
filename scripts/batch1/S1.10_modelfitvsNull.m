%% S1.10_modelfitvsNull.m
%% Question: ModelFitVsNullModel contents
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

mf = mdl.ModelFitVsNullModel;
fprintf('class: %s\n', class(mf))
fprintf('fields: %s\n', strjoin(fieldnames(mf)', ', '))
disp(mf)

n = mdl.NumObservations; p = mdl.NumEstimatedCoefficients;
SSR = mdl.SSR; SSE = mdl.SSE;
df_model = p - 1; df_error = n - p;
F_manual = (SSR/df_model) / (SSE/df_error);
fprintf('Manual F = (SSR/(p-1)) / (SSE/(n-p)) = %.6f\n', F_manual)
fprintf('MATLAB F = %.6f\n', mf.Fstat)
fprintf('Match: %d\n', abs(F_manual - mf.Fstat) < 1e-4)
