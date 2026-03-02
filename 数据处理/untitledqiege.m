 savePath = 'F:\Photosjis-vh';

% 加载数据
amplitude_mean_all_hh = load('amplitude_mean_all_vh.mat');
doppler_mean_all_hh = load('doppler_mean_all_vh.mat');
entropy_mean_all_hh = load('entropy_mean_all_vh.mat');
% a = load('F:\Photojis\amplitude_mean_all_hv_group1');
% 获取数据
amplitude_data = amplitude_mean_all_hh.amplitude_mean;
doppler_data = doppler_mean_all_hh.doppler_mean;
entropy_data = entropy_mean_all_hh.entropy_doppler;

% 计算每组数据的大小
groupSize = [14, 1024];

% 分割数据并保存
for i = 1:10
%     计算索引
    startRow = (i - 1) * groupSize(1) + 1;
    endRow = i * groupSize(1);
    
%     分割数据
    amplitude_subset = amplitude_data(startRow:endRow, :);
    doppler_subset = doppler_data(startRow:endRow, :);
    entropy_subset = entropy_data(startRow:endRow, :);
     
%     保存数据
    save( fullfile(savePath, ['amplitude_mean_all_vh_group', num2str(i), '.mat']), 'amplitude_subset' );
    save( fullfile(savePath, ['doppler_mean_all_vh_group', num2str(i), '.mat']), 'doppler_subset' );
    save( fullfile(savePath, ['entropy_mean_all_vh_group', num2str(i), '.mat']), 'entropy_subset' );
end