%% S1.6_observationinfo.m
%% Question: ObservationInfo table
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
Origin_cat = categorical(cellstr(Origin));
tbl = table(Weight, Horsepower, MPG, Origin_cat, 'VariableNames', {'Weight','Horsepower','MPG','Origin'});
mdl = fitlm(tbl, 'MPG ~ Weight + Horsepower + Origin');

fprintf('ObservationInfo size: %dx%d\n', size(mdl.ObservationInfo))
fprintf('Column names: %s\n', strjoin(mdl.ObservationInfo.Properties.VariableNames, ', '))
missing_idx = find(mdl.ObservationInfo.Missing);
fprintf('Number of Missing rows: %d\n', numel(missing_idx))
disp(mdl.ObservationInfo(missing_idx(1:min(3,end)), :))
disp(mdl.ObservationInfo(1,:))
