%% S3.4_anova_interaction_model.m
%% Question: anova components vs old/newcomponents
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);
mdl_int = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin + Weight:Horsepower');

types = {'components', 'oldcomponents', 'newcomponents'};
for i = 1:numel(types)
    fprintf('--- anova(mdl, ''%s'') ---\n', types{i})
    disp(anova(mdl_int, types{i}))
end

t_comp = anova(mdl_int, 'components');
t_old  = anova(mdl_int, 'oldcomponents');
t_new  = anova(mdl_int, 'newcomponents');
terms  = t_comp.Properties.RowNames;
terms  = terms(~strcmp(terms,'Error'));
fprintf('Term-by-term SS comparison:\n')
fprintf('%-25s  components  oldcomponents  newcomponents\n', 'Term')
for i = 1:numel(terms)
    fprintf('%-25s  %10.4f  %13.4f  %13.4f\n', terms{i}, ...
        t_comp{terms{i},'SumSq'}, t_old{terms{i},'SumSq'}, t_new{terms{i},'SumSq'})
end
