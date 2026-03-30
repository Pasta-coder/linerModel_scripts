%% S3.2_anova_type_strings.m
%% Question: anova valid type strings
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

types = {'summary', 'components', 'oldcomponents', 'newcomponents'};
for i = 1:numel(types)
    fprintf('\n=== anova(mdl, ''%s'') ===\n', types{i})
    try
        t = anova(mdl, types{i});
        disp(t)
        fprintf('Row names: %s\n', strjoin(t.Properties.RowNames, ', '))
    catch e
        fprintf('ERROR: %s\n', e.message)
    end
end
fprintf('\n=== anova(mdl) default ===\n')
disp(anova(mdl))
