rootDir = fileparts(mfilename('fullpath'));
if isempty(rootDir), rootDir = pwd; end
fid = fopen(fullfile(rootDir, 'vis_log.txt'), 'w', 'n', 'UTF-8');
try
    fprintf(fid, 'START_GO52\n');
    addpath(rootDir);
    play_visual_52();
    fprintf(fid, 'GO52_DONE\n');
catch ME
    fprintf(fid, 'ERR:\n%s\n', getReport(ME));
end
fclose(fid);
