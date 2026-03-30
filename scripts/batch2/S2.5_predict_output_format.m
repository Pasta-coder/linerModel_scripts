%% S2.5_predict_output_format.m
%% Question: predict output dimensions
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

Xone = tbl(1, {'Weight','Horsepower','Origin'});
[yp1, ci1] = predict(mdl, Xone);
fprintf('Single row: size(ypred)=[%s]  size(CI)=[%s]\n', num2str(size(yp1)), num2str(size(ci1)))

Xmany = tbl(1:5, {'Weight','Horsepower','Origin'});
[yp5, ci5] = predict(mdl, Xmany);
fprintf('5 rows:     size(ypred)=[%s]  size(CI)=[%s]\n', num2str(size(yp5)), num2str(size(ci5)))
fprintf('ypred is column (Nx1): %d\n', size(yp5,1)==5 && size(yp5,2)==1)
fprintf('CI is Nx2: %d\n', size(ci5,1)==5 && size(ci5,2)==2)
fprintf('CI col1 < col2: %d\n', all(ci5(:,1) < ci5(:,2)))
