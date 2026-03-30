%% S5.8_char_categorical_detection.m
%% Question: char/cellstr/categorical detection
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
tbl_char = table(Weight, Horsepower, MPG, Origin);
tbl_char = rmmissing(tbl_char);
mdl1 = fitlm(tbl_char, 'MPG ~ Weight + Horsepower + Origin');
fprintf('Char without CategoricalVars: OK\n')
fprintf('IsCategorical for Origin: %d\n', mdl1.VariableInfo{'Origin','IsCategorical'})
fprintf('NumCoefficients: %d\n', mdl1.NumCoefficients)

Origin_cs = cellstr(Origin);
tbl_cs = table(Weight, Horsepower, MPG, Origin_cs, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl_cs = rmmissing(tbl_cs);
mdl2 = fitlm(tbl_cs, 'MPG ~ Weight + Horsepower + Origin');
fprintf('cellstr: IsCategorical=%d\n', mdl2.VariableInfo{'Origin','IsCategorical'})

rng(42); X=randn(50,2); g=randi(3,50,1); y=X*[1;2]+g+randn(50,1);
tbl_num = table(X(:,1),X(:,2),g,y,'VariableNames',{'x1','x2','g','y'});
mdl3 = fitlm(tbl_num, 'y ~ x1 + x2 + g', 'CategoricalVars', {'g'});
fprintf('Numeric+CategoricalVars: %s\n', strjoin(mdl3.CoefficientNames, ', '))
