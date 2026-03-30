%% S2.3_predict_unseen_category.m
%% Question: predict with unseen/undefined category
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
known_cats = categories(tbl.Origin);
fprintf('Training levels: %s\n', strjoin(known_cats, ', '))

%% Method: use known level set, assign outside value → <undefined>
Xtest_origin = categorical({'Australia'}, known_cats);
fprintf('Test origin: %s  isundefined=%d\n', char(Xtest_origin), isundefined(Xtest_origin))
Xtest = table(2500, 100, Xtest_origin, 'VariableNames', {'Weight','Horsepower','Origin'});
[yp, ci] = predict(mdl, Xtest);
fprintf('predict with <undefined>: ypred=%.4f  isnan=%d\n', yp, isnan(yp))
fprintf('CI: [%.4f, %.4f]\n', ci(1), ci(2))

%% cellstr unseen
Xtest2 = table(2500, 100, {'Australia'}, 'VariableNames', {'Weight','Horsepower','Origin'});
[yp2, ~] = predict(mdl, Xtest2);
fprintf('predict with cellstr Australia: ypred=%.4f  isnan=%d\n', yp2, isnan(yp2))

%% Reference level (USA): should work
Xusa = table(2500, 100, categorical({'USA'}, known_cats), 'VariableNames', {'Weight','Horsepower','Origin'});
[yp_usa, ~] = predict(mdl, Xusa);
fprintf('predict for USA (reference): ypred=%.4f  isnan=%d\n', yp_usa, isnan(yp_usa))
