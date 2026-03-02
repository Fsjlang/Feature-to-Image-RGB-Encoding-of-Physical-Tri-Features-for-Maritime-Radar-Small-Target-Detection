% ===================== 配置 =====================
rootSrc = 'E:\数据\mintime\Photosjis-vv\image-data';   % 原始数据集根目录
rootDst = 'E:\数据\mintime\image_data';         % 新数据集根目录
split   = 'train';                                   % 'train' 或 'val'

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
