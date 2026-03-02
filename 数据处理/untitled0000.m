% 定义原始文件夹和目标文件夹路径
 sourceDir= 'F:\polar-data\polar-128\photos10\val';
 targetDir= 'F:\polar-data\polar-128\images\val';

% 确保目标文件夹存在
if ~exist(targetDir, 'dir')
    mkdir(targetDir);
end

% 获取原始文件夹中所有的 PNG 文件
files = dir(fullfile(sourceDir, 'image_*.png'));

% 遍历所有文件并重命名
for i = 1:length(files)
    % 构造原始文件名
    originalFileName = files(i).name;
    % 构造新的文件名
    newFileName = sprintf('image_%03d.png', i + 216); % +84 因为从 开始计数
    % 构造完整的文件路径
    originalFilePath = fullfile(sourceDir, originalFileName);
    newFilePath = fullfile(targetDir, newFileName);
    
    % 重命名并移动文件
    movefile(originalFilePath, newFilePath);
end

% 显示完成消息
disp('Files have been renamed and moved successfully.');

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