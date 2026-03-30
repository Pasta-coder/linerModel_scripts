%% S2.1_predict_arguments.m
%% Question: predict signature and valid arguments
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl  = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
Xnew = tbl(1:3, {'Weight','Horsepower','Origin'});

[yp, ci] = predict(mdl, Xnew);
fprintf('Default output:\n'); disp([yp, ci])

[yp_curve, ci_curve] = predict(mdl, Xnew, 'Prediction', 'curve');
[yp_obs,   ci_obs]   = predict(mdl, Xnew, 'Prediction', 'observation');
fprintf('curve CI width (pt 1):       %.6f\n', ci_curve(1,2)-ci_curve(1,1))
fprintf('observation CI width (pt 1): %.6f\n', ci_obs(1,2)-ci_obs(1,1))

[yp_sim, ci_sim] = predict(mdl, Xnew, 'Simultaneous', true);
fprintf('simultaneous CI width (pt 1): %.6f\n', ci_sim(1,2)-ci_sim(1,1))

[~, ci_90] = predict(mdl, Xnew, 'Alpha', 0.10);
[~, ci_95] = predict(mdl, Xnew, 'Alpha', 0.05);
fprintf('90pct CI width: %.6f\n', ci_90(1,2)-ci_90(1,1))
fprintf('95pct CI width: %.6f\n', ci_95(1,2)-ci_95(1,1))

try
    predict(mdl, Xnew, 'Weights', [0.5;0.5;0.5]);
    fprintf('Weights arg accepted in predict\n')
catch e
    fprintf('Weights in predict: INVALID — %s\n', e.message(1:60))
end
