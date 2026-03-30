%% S9.2_coeftest_c_argument.m
%% Question: coefTest with c argument
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

L = zeros(1, mdl.NumCoefficients); L(2) = 1;
p1 = coefTest(mdl, L);
fprintf('coefTest(L, c=0 default): p=%.6f\n', p1)
p2 = coefTest(mdl, L, -0.005);
fprintf('coefTest(L, c=-0.005): p=%.6f\n', p2)
fprintf('class of output: %s  size=[%s]\n', class(p1), num2str(size(p1)))
