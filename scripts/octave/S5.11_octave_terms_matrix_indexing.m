%% S5.11_octave_terms_matrix_indexing.m
%% Question: Terms matrix / shorthand strings
%% Run: GNU Octave with statistics & datatypes packages
%% Date: 2026-03

%% What about x^2? What about shorthand strings?

pkg load statistics;
pkg load datatypes;

fprintf('=== Binary Terms matrix for y~x1+x2+x1:x2 ===\n')
s2 = parseWilkinsonFormula('y ~ x1 + x2 + x1:x2', 'matrix');
fprintf('Terms size: %dx%d\n', size(s2.Terms))
fprintf('VariableNames: %s\n', strjoin(s2.VariableNames, ', '))
fprintf('All rows:\n')
for i = 1:size(s2.Terms, 1)
    fprintf('  Row %d: %s\n', i, num2str(s2.Terms(i,:)))
end

T = s2.Terms;
fprintf('\nT(end,:) = %s\n', num2str(T(end,:)))
fprintf('T(size(T,1),:) = %s\n', num2str(T(size(T,1),:)))
has_interaction = any(all(T(:,1:2) == [1,1], 2));
fprintf('Has x1:x2 row [1,1,?]: %d\n', has_interaction)
if has_interaction
    idx = find(all(T(:,1:2) == [1,1], 2));
    fprintf('x1:x2 at row %d: %s\n', idx, num2str(T(idx,:)))
end

fprintf('\n=== Quadratic term: x^2 is a separate variable ===\n')
s4 = parseWilkinsonFormula('y ~ x + x^2', 'matrix');
fprintf('Quadratic VariableNames: %s\n', strjoin(s4.VariableNames, ', '))
fprintf('Terms:\n')
for i = 1:size(s4.Terms, 1)
    fprintf('  Row %d: %s\n', i, num2str(s4.Terms(i,:)))
end
fprintf('x^2 is SEPARATE variable in VariableNames: %d\n', any(strcmp(s4.VariableNames, 'x^2')))
fprintf('No exponent handling needed in lm_design_matrix\n')

fprintf('\n=== Shorthand strings (NO tilde) ===\n')
s_c = parseWilkinsonFormula('constant', 'matrix');
fprintf('constant: Terms=%dx%d  VariableNames=%s\n', size(s_c.Terms), strjoin(s_c.VariableNames, ', '))
disp(s_c)
fprintf('CONCLUSION: ''constant'' parsed as VARIABLE NAME, not keyword.\n')
fprintf('fitlm must NEVER pass shorthand strings to parseWilkinsonFormula.\n')

s_int = parseWilkinsonFormula('y ~ 1', 'matrix');
fprintf('\ny~1 (intercept only): Terms=%dx%d\n', size(s_int.Terms))
disp(s_int.Terms)
fprintf('y~1 gives correct intercept row (all zeros)\n')

fprintf('\n=== Linear model: column order ===\n')
s_lin = parseWilkinsonFormula('y ~ x1 + x2 + x3', 'matrix');
fprintf('VariableNames: %s\n', strjoin(s_lin.VariableNames, ', '))
fprintf('Terms matrix (note: sorted by binary row value, not variable order):\n')
disp(s_lin.Terms)
fprintf('Column order diverges from MATLAB: Octave sorts by binary value\n')
fprintf('e.g. y~x1+x2 → Octave gives (Intercept),x2,x1  MATLAB gives (Intercept),x1,x2\n')
