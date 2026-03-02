clear all;
close all;
clc;

% % savePath = 'F:\Photojis';
% % 
% % 加载数据
% % amplitude_mean_all_hh = load('amplitude_mean_all_hh.mat');
% % doppler_mean_all_hh = load('doppler_mean_all_hh.mat');
% % entropy_mean_all_hh = load('entropy_mean_all_hh.mat');
% % a = load('F:\Photojis\amplitude_mean_all_hh_group1');
% % 获取数据
% % amplitude_data = amplitude_mean_all_hh.amplitude_mean;
% % doppler_data = doppler_mean_all_hh.doppler_mean;
% % entropy_data = entropy_mean_all_hh.entropy_dop;
% % 
% % 计算每组数据的大小
% % groupSize = [14, 1024];
% % 
% % 分割数据并保存
% % for i = 1:10
% %     计算索引
% %     startRow = (i - 1) * groupSize(1) + 1;
% %     endRow = i * groupSize(1);
% %     
% %     分割数据
% %     amplitude_subset = amplitude_data(startRow:endRow, :);
% %     doppler_subset = doppler_data(startRow:endRow, :);
% %     entropy_subset = entropy_data(startRow:endRow, :);
% %     
% %     保存数据
% %     save( fullfile(savePath, ['amplitude_mean_all_hh_group', num2str(i), '.mat']), 'amplitude_subset' );
% %     save( fullfile(savePath, ['doppler_mean_all_hh_group', num2str(i), '.mat']), 'doppler_subset' );
% %     save( fullfile(savePath, ['entropy_mean_all_hh_group', num2str(i), '.mat']), 'entropy_subset' );
% % end


% % 选择目标单元和杂波单元
% target_units = [9, 21, 35, 49, 63, 78, 92, 105, 119, 133]; % 有目标的单元
% clutter_units = setdiff(1:140, target_units); % 杂波单元
% clutter_units = clutter_units(randperm(length(clutter_units), 120)); % 随机选取120个杂波单元
% 
% 
% 加载数据
load('F:\备份\数据\五12图片\Photosjis-vv\amplitude_mean_all_vv_group9.mat');
load('F:\备份\数据\五12图片\Photosjis-vv\doppler_mean_all_vv_group9.mat');
load('F:\备份\数据\五12图片\Photosjis-vv\entropy_mean_all_vv_group9.mat');
% % 提取每个特征的相关行
amplitude_mean_clutte = amplitude_subset(:, :);
doppler_sort_clutte = doppler_subset(:, :);
entropy_doppler_clutte = entropy_subset(:, :);
% amplitude_mean_target = amplitude_mean(target_units, :);
% doppler_sort_target = doppler_mean(target_units, :);
% entropy_doppler_target = entropy_dop(target_units, :);
% 
% %数组重新形状为一个三维数组，其中前两个维度是 14 和 ，而第三个维度的大小是自动计算的。
amplitude_mean_reshaped = reshape(amplitude_mean_clutte, 14, 2, []);
doppler_reshaped = reshape(doppler_sort_clutte, 14, 2, []);
entropy_reshaped = reshape(entropy_doppler_clutte, 14, 2, []);
% amplitude_mean_reshaped_target = reshape(amplitude_mean_target, 10, 2, []);
% doppler_reshaped_target  = reshape(doppler_sort_target, 10, 2, []);
% entropy_reshaped_target  = reshape(entropy_doppler_target, 10, 2, []);
% 
% 最后一个数字指的是维度
amplitude_mean_avg = mean(amplitude_mean_reshaped, 2);
doppler_mean_avg = mean(doppler_reshaped, 2);
entropy_mean_avg = mean(entropy_reshaped, 2);
% amplitude_mean_avg_target = uint8(mean(255 * mat2gray(squeeze(mean(amplitude_mean_reshaped_target, 2))), 1));
% doppler_mean_avg_target = uint8(mean(255 * mat2gray(squeeze(mean(doppler_reshaped_target, 2))), 1));
% entropy_mean_avg_target = uint8(mean(255 * mat2gray(squeeze(mean(entropy_reshaped_target, 2))), 1));
% 
% 使用 squeeze 函数移除单维度
amplitude_mean_avg = squeeze(amplitude_mean_avg);
doppler_mean_avg = squeeze(doppler_mean_avg);
entropy_mean_avg = squeeze(entropy_mean_avg);
% 
% 进行归一化和扩展到255
amplitude_mean_avg = uint8(255 * mat2gray(amplitude_mean_avg));
doppler_sort_avg = uint8(255 * mat2gray(doppler_mean_avg));
entropy_doppler_avg = uint8(255 * mat2gray(entropy_mean_avg));
% 
% % 假设 amplitude_mean_avg_target, doppler_mean_avg_target, entropy_mean_avg_target 是目标数据
% % 假设 amplitude_mean_avg, doppler_mean_avg, entropy_mean_avg 是杂波数据
% 
% 初始化一个空的图像数组
image_data = zeros(2, 7, 3, 256, 'uint8');
% 
% 对于每一列数据
for i = 1:256
    % 提取目标数据和杂波数据的当前列
%     target = [amplitude_mean_avg_target(i); doppler_mean_avg_target(i); entropy_mean_avg_target(i)];
    clutter = [amplitude_mean_avg(:,i); doppler_mean_avg(:,i); entropy_mean_avg(:,i)];
% 


    % 重新整形为2x7的图像并存储到图像数组中
    image_data(:,:,:,i) = reshape(clutter, [2, 7, 3]);
    
    % 放大图像到110x110
    resized_image = imresize(image_data(:,:,:,i), [200 700], 'nearest');
    
    % 保存图像到指定目录
    imwrite(resized_image, fullfile('F:\二56图片\vv-256\photos9', sprintf('image_%03d.png', i)));
end

% 显示第一张图像
imshow(resized_image(:,:,:,1));
