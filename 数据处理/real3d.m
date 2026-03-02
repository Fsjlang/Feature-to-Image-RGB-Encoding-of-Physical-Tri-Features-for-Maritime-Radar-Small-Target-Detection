clear; close all; clc;

%% ========== 1) 加载新的三特征文件 ==========
load('IPIX_VH_RAA_RDPH_RVE_140x1024.mat');  % 里面有 RAA, RDPH, RVE

% 检查尺寸
assert(all(size(RAA) == [140, 1024]), 'RAA 尺寸不是 140×1024');
assert(all(size(RDPH) == [140, 1024]), 'RDPH 尺寸不是 140×1024');
assert(all(size(RVE) == [140, 1024]), 'RVE 尺寸不是 140×1024');

%% ========== 2) 选择要画的"组号" ==========
% 你数据是 10 组，每组 14 行
group_id = 5;   % 改这里：1~10，与你原来 group5 对齐
row_start = (group_id - 1) * 14;
row_idx = row_start + (1:14);

% 取出这一组：14×1024
RAA_g  = RAA(row_idx, :);
RDPH_g = RDPH(row_idx, :);
RVE_g  = RVE(row_idx, :);

%% ========== 3) 定义坐标轴（对齐你原图） ==========
x_range = 1:14;          % 距离单元
y_range = -512:511;      % 1024 个时间窗（与原程序一致）
% 也可以用 y_range = 1:1024;（如果你更习惯正序时间窗）

[X, Y] = meshgrid(x_range, y_range);  % X,Y 尺寸：1024×14

%% ========== 4) 绘制 RAA ==========
figure;
surf(X, Y, RAA_g');      % 注意转置：RAA_g 是 14×1024，需要变成 1024×14
colorbar;
shading interp;

xlabel('Distance Unit');
ylabel('Time Window Index');
zlabel('RAA');
title(sprintf('Relative Average Amplitude (RAA) - Group %d (VV)', group_id));
set(gca, 'YDir', 'normal');
view(3);

%% ========== 5) 绘制 RVE ==========
figure;
surf(X, Y, RVE_g');
colorbar;
shading interp;

xlabel('Distance Unit');
ylabel('Time Window Index');
zlabel('RVE');
title(sprintf('Relative Vector Entropy (RVE) - Group %d (VV)', group_id));
set(gca, 'YDir', 'normal');
view(3);

%% ========== 6) 绘制 RDPH ==========
figure;
surf(X, Y, RDPH_g');
colorbar;
shading interp;

xlabel('Distance Unit');
ylabel('Time Window Index');
zlabel('RDPH');
title(sprintf('Relative Doppler Peak Height (RDPH) - Group %d (VV)', group_id));
set(gca, 'YDir', 'normal');
view(3);
