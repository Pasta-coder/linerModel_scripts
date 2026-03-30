%% S3.8_modelfitvsNull_formula.m
%% Question: ModelFitVsNullModel formula
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

n = mdl.NumObservations; p = mdl.NumEstimatedCoefficients;
SSE = mdl.SSE; SSR = mdl.SSR;
df_model = p - 1; df_error = n - p;
F_manual = (SSR/df_model) / (SSE/df_error);
fprintf('F = (SSR/(p-1)) / (SSE/(n-p)) = %.6f\n', F_manual)
fprintf('F_MATLAB = %.6f\n', mdl.ModelFitVsNullModel.Fstat)
fprintf('Match: %d\n', abs(F_manual - mdl.ModelFitVsNullModel.Fstat) < 1e-4)
p_manual = 1 - fcdf(F_manual, df_model, df_error);
fprintf('pValue_manual = %.4e\n', p_manual)
fprintf('pValue_MATLAB = %.4e\n', mdl.ModelFitVsNullModel.Pvalue)
fprintf('Match: %d\n', abs(p_manual - mdl.ModelFitVsNullModel.Pvalue) < 1e-6)
