%% S2.6_predict_nan_input.m
%% Question: predict with NaN in Xnew
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

Xnew = tbl(1:3, {'Weight','Horsepower','Origin'});
Xnew.Weight(2) = NaN;
[yp, ci] = predict(mdl, Xnew);
fprintf('ypred with NaN in row 2: [%.4f, %.4f, %.4f]\n', yp)
fprintf('Row 2 is NaN: %d\n', isnan(yp(2)))
fprintf('CI row 2: [%.4f, %.4f]\n', ci(2,:))
