%% S2.2_predict_compact.m
%% Question: predict from CompactLinearModel
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl   = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
cmpct = compact(mdl);
Xnew  = tbl(1:5, {'Weight','Horsepower','Origin'});

[yp_full, ci_full]       = predict(mdl,   Xnew);
[yp_compact, ci_compact] = predict(cmpct, Xnew);
fprintf('ypred identical: %d\n', isequal(yp_full, yp_compact))
fprintf('CI identical:    %d\n', isequal(ci_full, ci_compact))
fprintf('Max diff ypred:  %.3e\n', max(abs(yp_full - yp_compact)))
