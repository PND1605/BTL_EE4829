% Master runner for Multi-UAV Formation + Improved APF (EE4829)
% Usage: run('run_all.m') or matlab.exe -batch "run('run_all.m')"
rootDir = fileparts(mfilename('fullpath'));
if isempty(rootDir), rootDir = pwd; end
addpath(rootDir);
cd(rootDir);

fprintf('=== [1/3] Building & Running 5.1 (Formation Keeping) ===\n');
build_51();
run_51();

fprintf('=== [2/3] Running 5.2.1 (Single UAV Improved APF) ===\n');
apf_single();

fprintf('=== [3/3] Building & Running 5.2.2 (Formation + APF Case 1/2) ===\n');
build_52();
run_52();

close all force;
bdclose('all');
fprintf('=== ALL_DONE ===\n');
