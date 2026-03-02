% 源文件夹和目标文件夹
sourceDir = 'E:\数据\mediumtime\hv-256\photos10\train';
targetDir = 'E:\数据\mediumtime\hv-256\images\train';

% 确保目标文件夹存在
if ~exist(targetDir, 'dir')
    mkdir(targetDir);
end

%% ---------- 第一步：找目标文件夹中已有的最大编号 ----------
targetFiles = dir(fullfile(targetDir, 'image_*.png'));

maxIndex = 0;  % 默认从 1 开始
for i = 1:length(targetFiles)
    % 用正则提取数字
    token = regexp(targetFiles(i).name, 'image_(\d+)\.png', 'tokens');
    if ~isempty(token)
        num = str2double(token{1}{1});
        if num > maxIndex
            maxIndex = num;
        end
    end
end

startIndex = maxIndex + 1;

fprintf('从 image_%03d.png 开始编号\n', startIndex);

%% ---------- 第二步：读取源文件夹图片 ----------
files = dir(fullfile(sourceDir, 'image_*.png'));

% （可选但推荐）按文件名排序，避免 image_1, image_10, image_2 的问题
[~, idx] = sort({files.name});
files = files(idx);

%% ---------- 第三步：移动并重命名 ----------
for i = 1:length(files)
    originalFileName = files(i).name;
    newFileName = sprintf('image_%03d.png', startIndex + i - 1);

    originalFilePath = fullfile(sourceDir, originalFileName);
    newFilePath = fullfile(targetDir, newFileName);

    copyfile(originalFilePath, newFilePath);
end

disp('Files have been renamed and moved successfully.');
