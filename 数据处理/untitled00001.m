% % 定义原始文件夹和目标文件夹路径
%  sourceDir= 'F:\polar-data\polar-128\photos10\val';
%  targetDir= 'F:\polar-data\polar-128\images\val';
% 
% % 确保目标文件夹存在
% if ~exist(targetDir, 'dir')
%     mkdir(targetDir);
% end
% 
% % 获取原始文件夹中所有的 PNG 文件
% files = dir(fullfile(sourceDir, 'image_*.png'));
% 
% % 遍历所有文件并重命名
% for i = 1:length(files)
%     % 构造原始文件名
%     originalFileName = files(i).name;
%     % 构造新的文件名
%     newFileName = sprintf('image_%03d.png', i + 216); % +84 因为从 开始计数
%     % 构造完整的文件路径
%     originalFilePath = fullfile(sourceDir, originalFileName);
%     newFilePath = fullfile(targetDir, newFileName);
% 
%     % 重命名并移动文件
%     copyfile(originalFilePath, newFilePath);
% end
% 
% % 显示完成消息
% disp('Files have been renamed and moved successfully.');




% clc;
% clear;
% 
% % 定义文件夹路径
% inputFolderPath = 'F:\dantez-hh-512\amplitude\images\train';
% 
% % 获取所有png格式的图片文件
% imageFiles = dir(fullfile(inputFolderPath, 'image_*_R.png'));
% 
% % 创建一个用于存放新文件名的变量
% newFileNames = cell(length(imageFiles), 1);
% 
% % 生成新的文件名
% for i = 1:length(imageFiles)
%     % 提取原始文件名
%     originalName = imageFiles(i).name;
%     % 移除文件名中的 '_R' 部分
%     newName = regexprep(originalName, '_R\.png', '.png');
%     newFileNames{i} = newName;
% end
% 
% % 检查并创建输出文件夹（如果需要）
% outputFolderPath = inputFolderPath; % 如果重命名后文件保留在原文件夹
% 
% % 循环处理每个文件的重命名
% for i = 1:length(imageFiles)
%     % 获取原始文件的完整路径
%     originalFileFullPath = fullfile(inputFolderPath, imageFiles(i).name);
%     % 获取新文件名的完整路径
%     newFileFullPath = fullfile(outputFolderPath, newFileNames{i});
%     
%     % 重命名文件
%     movefile(originalFileFullPath, newFileFullPath, 'f');
% end

% disp('All files have been renamed successfully.');





% ===================== 配置 =====================
rootSrc = 'F:\备份\数据\二56图片\vv-256';   % 原始数据集根目录
rootDst = 'E:\数据\mediumtime\image_data';         % 新数据集根目录
split   = 'val';                                   % 'train' 或 'val'

imgExt   = '.png';
labelExt = '.txt';

srcImgDir   = fullfile(rootSrc, 'images', split);
srcLabelDir = fullfile(rootSrc, 'labels', split);

dstImgDir   = fullfile(rootDst, 'images', split);
dstLabelDir = fullfile(rootDst, 'labels', split);

% ===================== 创建目标目录 =====================
if ~exist(dstImgDir, 'dir'),   mkdir(dstImgDir);   end
if ~exist(dstLabelDir, 'dir'), mkdir(dstLabelDir); end

% ===================== ① 找目标目录最大编号 =====================
dstImgs = dir(fullfile(dstImgDir, ['image_*' imgExt]));
maxIndex = 0;

for i = 1:length(dstImgs)
    t = regexp(dstImgs(i).name, 'image_(\d+)\.png', 'tokens');
    if ~isempty(t)
        maxIndex = max(maxIndex, str2double(t{1}{1}));
    end
end

startIndex = maxIndex + 1;
fprintf('[%s] 追加模式：从 image_%03d 开始\n', split, startIndex);

% ===================== ② 读取源图片 =====================
srcImgs = dir(fullfile(srcImgDir, ['*' imgExt]));

% 防止 image_1, image_10, image_2 的顺序问题
[~, idx] = sort({srcImgs.name});
srcImgs = srcImgs(idx);

% ===================== ③ 追加复制并重命名 =====================
for i = 1:length(srcImgs)

    % 原始文件基名
    [~, baseName, ~] = fileparts(srcImgs(i).name);

    srcImgPath   = fullfile(srcImgDir,   [baseName imgExt]);
    srcLabelPath = fullfile(srcLabelDir, [baseName labelExt]);

    % ---------- 强一致性检查 ----------
    if ~exist(srcLabelPath, 'file')
        error('[%s] 缺失标签文件：%s.txt', split, baseName);
    end

    % ---------- 新名字（最大编号 + 1 开始） ----------
    newBase = sprintf('image_%03d', startIndex + i - 1);

    dstImgPath   = fullfile(dstImgDir,   [newBase imgExt]);
    dstLabelPath = fullfile(dstLabelDir, [newBase labelExt]);

    % ---------- 防止覆盖 ----------
    if exist(dstImgPath, 'file') || exist(dstLabelPath, 'file')
        error('目标文件已存在：%s', newBase);
    end

    % ---------- 复制（不是移动） ----------
    copyfile(srcImgPath,   dstImgPath);
    copyfile(srcLabelPath, dstLabelPath);
end

fprintf('[%s] PNG + TXT 已【追加】复制完成（图片和标签严格对齐）✅\n', split);


