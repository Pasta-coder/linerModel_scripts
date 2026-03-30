%% S1.9_fixed_reference_group.m
%% Question: Reference group rule
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03

%% Uses synthetic dataset where first-alpha ≠ most-frequent

rng(42)
n = 100;
x = randn(n,1);
%% Apple=60 obs (first alpha AND most frequent), Banana=30, Cherry=10
g_cell = [repmat({'Apple'},60,1); repmat({'Banana'},30,1); repmat({'Cherry'},10,1)];
g_char = char(g_cell);
y = randn(n,1);

tbl_char = table(x, g_char, y, 'VariableNames', {'x','g','y'});
mdl_char = fitlm(tbl_char, 'y ~ x + g');
fprintf('=== char input (Apple=60=first-alpha, Cherry=10=last-alpha) ===\n')
fprintf('CoefficientNames: %s\n', strjoin(mdl_char.CoefficientNames, ', '))
fprintf('Reference (absent) = ')
for c = {'Apple','Banana','Cherry'}
    if ~any(strcmp(mdl_char.CoefficientNames, ['g_' c{1}]))
        fprintf('%s\n', c{1})
    end
end

tbl_cs = table(x, g_cell, y, 'VariableNames', {'x','g','y'});
mdl_cs = fitlm(tbl_cs, 'y ~ x + g');
fprintf('\n=== cellstr input ===\n')
fprintf('Reference = ')
for c = {'Apple','Banana','Cherry'}
    if ~any(strcmp(mdl_cs.CoefficientNames, ['g_' c{1}]))
        fprintf('%s\n', c{1})
    end
end

g_cat = categorical(g_cell);
tbl_cat = table(x, g_cat, y, 'VariableNames', {'x','g','y'});
mdl_cat = fitlm(tbl_cat, 'y ~ x + g');
fprintf('\n=== categorical(alphabetical: Apple first) ===\n')
fprintf('Reference = ')
for c = {'Apple','Banana','Cherry'}
    if ~any(strcmp(mdl_cat.CoefficientNames, ['g_' c{1}]))
        fprintf('%s\n', c{1})
    end
end

g_cat2 = reordercats(g_cat, {'Cherry','Apple','Banana'});
tbl_cat2 = table(x, g_cat2, y, 'VariableNames', {'x','g','y'});
mdl_cat2 = fitlm(tbl_cat2, 'y ~ x + g');
fprintf('\n=== categorical(Cherry reordered first) ===\n')
fprintf('Reference = ')
for c = {'Apple','Banana','Cherry'}
    if ~any(strcmp(mdl_cat2.CoefficientNames, ['g_' c{1}]))
        fprintf('%s\n', c{1})
    end
end
