%% S2.4_predict_weights.m
%% Question: predict does NOT accept Weights
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
w = rand(height(tbl),1)*0.5+0.75;
mdl_w = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin', 'Weights', w);
Xnew = tbl(1:3, {'Weight','Horsepower','Origin'});
[yp1, ci1] = predict(mdl_w, Xnew);
fprintf('Weighted model, default predict:\n'); disp([yp1, ci1])
try
    predict(mdl_w, Xnew, 'Weights', [0.5;0.5;0.5]);
    fprintf('Weights accepted\n')
catch e
    fprintf('Weights in predict: INVALID — %s\n', e.message(1:60))
end
