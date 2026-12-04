%% Correctly named entry point for the legacy symbolic singularity analysis
% The implementation is retained in Sinularities.m for compatibility.
% For practical sampled screening, use ../03_singularity_scan.m.

scriptDir = fileparts(mfilename('fullpath'));
run(fullfile(scriptDir, 'Sinularities.m'));
