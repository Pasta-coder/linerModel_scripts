%% S6.5_stepwiselm_nsteps.m
%% Question: stepwiselm NSteps
%% Run: MATLAB R2024b, Statistics Toolbox 24.1
%% Date: 2026-03


load carbig
tbl = table(Weight, Horsepower, Cylinders, Displacement, MPG);
tbl = rmmissing(tbl);
mdl1 = stepwiselm(tbl,'constant','ResponseVar','MPG','Upper','linear','NSteps',1,'Verbose',1);
mdl2 = stepwiselm(tbl,'constant','ResponseVar','MPG','Upper','linear','NSteps',2,'Verbose',1);
mdl3 = stepwiselm(tbl,'constant','ResponseVar','MPG','Upper','linear','NSteps',Inf,'Verbose',0);
fprintf('NSteps=1:   %s\n', char(mdl1.Formula))
fprintf('NSteps=2:   %s\n', char(mdl2.Formula))
fprintf('NSteps=Inf: %s\n', char(mdl3.Formula))
