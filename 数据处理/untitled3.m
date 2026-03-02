clear all;
close all;
clc;

load('amplitude_mean_all_hh.mat');
load('doppler_sort_all_hh.mat');
load('entropy_sort_mean_all_hh.mat');

clutter = [amplitude_mean(29,:)' doppler_sort(29,:)' entropy_doppler(29,:)'];
target = [amplitude_mean(35,:)' doppler_sort(35,:)' entropy_doppler(35,:)'];

% Normalize to [0, 1] range
max_values = max(clutter, [], 1);
max_valuess = max(target, [], 1);
clutter_normalized = clutter ./ max_values;
target_normalized = target ./ max_valuess;

% Scale to [0, 255] range
clutter_rgb = uint8(clutter_normalized * 255);
target_rgb = uint8(target_normalized * 255);

num_samples = max(length(clutter_rgb), length(target_rgb));
image_size = num_samples;

% Create the image
image = zeros(image_size, image_size, 3, 'uint8');

% Draw clutter
for i = 1:size(clutter_rgb, 1)
    image(i, :, 1) = clutter_rgb(i, 1); % Red channel
    image(i, :, 2) = clutter_rgb(i, 2); % Green channel
    image(i, :, 3) = clutter_rgb(i, 3); % Blue channel
end

% Draw target
for i = 1:size(target_rgb, 1)
    image(i, :, 1) = target_rgb(i, 1); % Red channel
    image(i, :, 2) = target_rgb(i, 2); % Green channel
    image(i, :, 3) = target_rgb(i, 3); % Blue channel
end

% Mark the targets (assuming targets are represented by non-zero values)
target_indices = any(target_rgb, 2);
image(target_indices, :, 1) = 255; % Mark targets in red

imshow(image);


% clear all;close all;clc;
% load('amplitude_mean_all_hh.mat')
% load('doppler_sort_all_hh.mat')
% load('entropy_sort_mean_all_hh.mat')
% % entropy_doppler(isnan( entropy_doppler)) = 0;
% 
% % clutter = [amplitude_mean(1,:)' doppler_mean(1,:)' entropy_doppler(1,:)'];
% % target = [amplitude_mean(9,:)' doppler_mean(9,:)' entropy_doppler(9,:)'];
% clutter = [amplitude_mean(29,:)' doppler_sort(29,:)' entropy_doppler(29,:)'];
% target = [amplitude_mean(35,:)' doppler_sort(35,:)' entropy_doppler(35,:)'];
% 
% % 归一化到 [0, 1] 范围
% % clutter_normalized = clutter / max(clutter);
% % target_normalized = target / max(target);
% % 假设 clutter 是一个 1024x3 的矩阵
% % 首先，找到每个通道的最大值
% max_values = max(clutter, [], 1); % 第二个参数为1表示沿着矩阵的第1维（行）进行操作
% max_valuess = max(target, [], 1);
% % 然后，使用这些最大值对每个通道进行归一化
% clutter_normalized = clutter ./ max_values; % 使用点除（./）进行元素级的除法
% target_normalized = target ./ max_valuess;
% 
% % 缩放到 [0, 255] 范围
% clutter_rgb = uint8(clutter_normalized * 255);
% target_rgb = uint8(target_normalized * 255);
% num_samples = max(length(clutter_rgb), length(target_rgb));
% image_size = num_samples; % 图像大小设置为样本数量
% image = zeros(image_size, image_size, 3, 'uint8')
% % 绘制杂波单元
% for i = 1:length(clutter_rgb)
%     % 计算像素位置
%     x = mod(i-1, image_size) + 1;
%     y = floor((i-1) / image_size) + 1;
%     % 将归一化后的 RGB 值赋给图像的对应像素
%     image(x, y, :) = clutter_rgb(i, :);
% end
% 
% % 绘制目标单元，使用不同的颜色以区分
% hold on; % 确保可以在图像上叠加绘制
% for i = 1:length(target_rgb)
%     % 计算像素位置
%     x = mod(i-1, image_size) + 1;
%     y = floor((i-1) / image_size) + 1 + image_size; % 将目标绘制在杂波之上一层
%     % 将归一化后的 RGB 值赋给图像的对应像素
%     image(x, y, :) = target_rgb(i, :);
% end
% 
% % 显示合成的 RGB 图片
% figure, imshow(image), title('杂波和目标单元绘制在同一个图片里');
% 
% % 保存图像到指定的文件夹
% folder = 'F:\photos';
% if ~exist(folder, 'dir')
%     mkdir(folder);
% end
% save_path = fullfile(folder, 'clutter_and_target_image.png');
% imwrite(image, save_path);