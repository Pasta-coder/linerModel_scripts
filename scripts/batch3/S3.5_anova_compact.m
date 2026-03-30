%% S3.5_anova_compact.m
%% Question: anova on CompactLinearModel
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl   = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
cmpct = compact(mdl);

try
    t = anova(cmpct);
    disp('anova(compact) succeeded:')
    disp(t)
catch e
    fprintf('anova(compact) error: %s\n', e.message)
end

t_full  = anova(mdl);
t_cmpct = anova(cmpct);
fprintf('Numeric values match (within 1e-10):\n')
for col = {'SumSq','DF','MeanSq','F','pValue'}
    c = col{1};
    v1 = t_full{:,c}; v2 = t_cmpct{:,c};
    fprintf('  %-10s  max_diff=%.3e  match=%d\n', c, ...
        max(abs(v1-v2), [], 'omitnan'), max(abs(v1-v2),[],'omitnan')<1e-10)
end
fprintf('Row names match: %d\n', isequal(t_full.Properties.RowNames, t_cmpct.Properties.RowNames))
