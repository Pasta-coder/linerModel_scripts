%% S5.10_octave_parsewilkinson_modelmatrix.m
%% Question: parseWilkinsonFormula model_matrix
%% Run: GNU Octave with statistics & datatypes packages
%% Date: 2026-03

%% categorical detection, numeric CategoricalVars pre-conversion.
%% REQUIRES: pkg load datatypes  (table class lives there)

pkg load statistics;
pkg load datatypes;

fprintf('=== model_matrix mode: basic linear ===\n')
n  = 10;
x1 = randn(n,1);
x2 = randn(n,1);
y  = x1 + x2 + randn(n,1);
tbl = table(x1, x2, y);
[X, yout, names] = parseWilkinsonFormula('y ~ x1 + x2', 'model_matrix', tbl);
fprintf('X size: %dx%d\n', size(X))
fprintf('col names: %s\n', strjoin(names', ', '))
fprintf('X col 1 all ones: %d\n', all(X(:,1)==1))
fprintf('yout size: %dx%d\n', size(yout))

fprintf('\n=== categorical with model_matrix ===\n')
g = {'A';'B';'C';'A';'B';'C';'A';'B';'C';'A'};
tbl2 = table(x1, x2, g, y, 'VariableNames', {'x1','x2','g','y'});
[X2, y2, n2] = parseWilkinsonFormula('y ~ x1 + g', 'model_matrix', tbl2);
fprintf('X size: %dx%d\n', size(X2))
fprintf('col names: %s\n', strjoin(n2', ', '))
fprintf('Reference for g (absent from names): ')
for c = {'A','B','C'}
    if ~any(strcmp(n2, ['g_' c{1}]))
        fprintf('%s\n', c{1})
    end
end

fprintf('\n=== CRITICAL: interaction naming format ===\n')
[X3, ~, n3] = parseWilkinsonFormula('y ~ x1 * g', 'model_matrix', tbl2);
fprintf('All col names: %s\n', strjoin(n3', ', '))
int_cols = n3(cellfun(@(x) ~isempty(strfind(x,':')), n3));
fprintf('Interaction cols: %s\n', strjoin(int_cols', ', '))
fprintf('Format: categorical label FIRST, then numeric (g_B:x1, not x1:g_B)\n')

fprintf('\n=== NaN handling ===\n')
x1_nan = x1; x1_nan(3) = NaN;
tbl3 = table(x1_nan, x2, y, 'VariableNames', {'x1','x2','y'});
[X4, y4, ~] = parseWilkinsonFormula('y ~ x1 + x2', 'model_matrix', tbl3);
fprintf('NaN in row 3: X rows=%d (expected %d, row removed)\n', size(X4,1), n-1)

fprintf('\n=== Numeric g (no CategoricalVars): treated as continuous ===\n')
g_num = mod((1:n)', 3) + 1;
tbl4 = table(x1, g_num, y, 'VariableNames', {'x1','g','y'});
[X5, ~, n5] = parseWilkinsonFormula('y ~ x1 + g', 'model_matrix', tbl4);
fprintf('Numeric g: X size=%dx%d  names=%s\n', size(X5), strjoin(n5', ', '))
fprintf('Numeric treated as: continuous (no dummy expansion)\n')

fprintf('\n=== Cellstr g: auto-detected as categorical ===\n')
g_cs = cellstr(num2str(g_num));
tbl5 = table(x1, g_cs, y, 'VariableNames', {'x1','g','y'});
[X6, ~, n6] = parseWilkinsonFormula('y ~ x1 + g', 'model_matrix', tbl5);
fprintf('Cellstr g: X size=%dx%d  names=%s\n', size(X6), strjoin(n6', ', '))
fprintf('Conclusion: fitlm must convert numeric CategoricalVars columns to cellstr\n')
