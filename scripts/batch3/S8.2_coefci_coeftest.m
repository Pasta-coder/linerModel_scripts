%% S8.2_coefci_coeftest.m
%% Question: coefCI and coefTest
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

ci   = coefCI(mdl);
ci90 = coefCI(mdl, 0.10);
fprintf('coefCI size: %dx%d\n', size(ci))
disp(ci(1:3,:))
b = mdl.Coefficients.Estimate(1); se = mdl.Coefficients.SE(1); t_c = tinv(0.975, mdl.DFE);
fprintf('Manual 95pct CI intercept: [%.6f, %.6f]\n', b-t_c*se, b+t_c*se)
fprintf('coefCI intercept:           [%.6f, %.6f]\n', ci(1,1), ci(1,2))
fprintf('Match: %d\n', max(abs([b-t_c*se,b+t_c*se]-ci(1,:)))<1e-6)

L_weight = zeros(1, mdl.NumCoefficients); L_weight(2) = 1;
p_weight = coefTest(mdl, L_weight);
fprintf('coefTest Weight=0: p=%.6f  Coefficients p=%.6f  match=%d\n', ...
    p_weight, mdl.Coefficients.pValue(2), abs(p_weight-mdl.Coefficients.pValue(2))<1e-6)

L_origin = zeros(6, mdl.NumCoefficients); L_origin(:,4:9) = eye(6);
p_origin = coefTest(mdl, L_origin);
t_anova = anova(mdl);
p_anova = t_anova.pValue(strcmp(t_anova.Properties.RowNames,'Origin'));
fprintf('coefTest joint Origin: p=%.6f  anova Origin p=%.6f  match=%d\n', ...
    p_origin, p_anova, abs(p_origin-p_anova)<1e-6)
