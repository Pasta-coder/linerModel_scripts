%% S1.14_observationnames.m
%% Question: ObservationNames property
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
tbl = rmmissing(tbl);

mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');
fprintf('Without row names: class=%s  size=%dx%d\n', ...
    class(mdl.ObservationNames), size(mdl.ObservationNames))

tbl2 = tbl;
tbl2.Properties.RowNames = arrayfun(@(i)sprintf('car_%d',i), 1:height(tbl2), 'UniformOutput', false);
mdl2 = fitlm(tbl2, 'MPG ~ Weight + Horsepower + Origin');
fprintf('With row names: class=%s  numel=%d\n', class(mdl2.ObservationNames), numel(mdl2.ObservationNames))
if ~isempty(mdl2.ObservationNames)
    fprintf('First 3: %s, %s, %s\n', mdl2.ObservationNames{1:3})
end
