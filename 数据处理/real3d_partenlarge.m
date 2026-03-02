clear all;
close all;
clc;

%% ===================== 1) 加载新三特征数据 =====================
load('IPIX_VV_RAA_RDPH_RVE_140x1024.mat');  % 变量：RAA, RDPH, RVE

% 检查尺寸（防止行列错位）
assert(all(size(RAA)  == [140, 1024]), 'RAA 尺寸不是 140×1024');
assert(all(size(RDPH) == [140, 1024]), 'RDPH 尺寸不是 140×1024');
assert(all(size(RVE)  == [140, 1024]), 'RVE 尺寸不是 140×1024');

%% ===================== 2) 选择组号（1~10） =====================
group_id = 3;  % 你原来用 group3，这里默认也设为 3，可改成 1~10

row_start = (group_id - 1) * 14;
row_idx   = row_start + (1:14);

% 提取单组数据：14×1024（行=距离单元1~14，列=时间窗）
RAA_subset  = RAA(row_idx, :);
RDPH_subset = RDPH(row_idx, :);
RVE_subset  = RVE(row_idx, :);

%% ===================== 3) 定义坐标轴（沿用你原始风格） =====================
x_range_full = 1:14;          % 距离单元 1-14
y_range_full = -512:511;      % 时间索引 -512:511（对应 1024 个窗）

% 为完整 3D 绘图创建网格坐标（1024×14）
[X_full, Y_full] = meshgrid(x_range_full, y_range_full);

%% ===================== 4) 绘制全局三特征 3D 图 =====================

% ---------- 全局 RAA ----------
figure('Name', 'Full RAA Plot');
surf(X_full, Y_full, RAA_subset');
cb = colorbar;
shading interp;
xlabel('Distance Units');
ylabel('Time units');
zlabel('RAA');
title(sprintf('RAA - #30 File (VV)', group_id));
set(gca, 'YDir', 'normal');
view(3);
xticks(x_range_full);

set(gca, 'FontName', 'Times New Roman');
set(get(gca,'XLabel'), 'FontName', 'Times New Roman');
set(get(gca,'YLabel'), 'FontName', 'Times New Roman');
set(get(gca,'ZLabel'), 'FontName', 'Times New Roman');
set(get(gca,'Title'),  'FontName', 'Times New Roman');
set(cb, 'FontName', 'Times New Roman');

% ---------- 全局 RVE ----------
figure('Name', 'Full RVE Plot');
surf(X_full, Y_full, RVE_subset');
cb = colorbar;
shading interp;
xlabel('Distance Units');
ylabel('Time units');
zlabel('RVE');
title(sprintf('RVE - #30 File (VV)', group_id));
set(gca, 'YDir', 'normal');
view(3);
xticks(x_range_full);

set(gca, 'FontName', 'Times New Roman');
set(get(gca,'XLabel'), 'FontName', 'Times New Roman');
set(get(gca,'YLabel'), 'FontName', 'Times New Roman');
set(get(gca,'ZLabel'), 'FontName', 'Times New Roman');
set(get(gca,'Title'),  'FontName', 'Times New Roman');
set(cb, 'FontName', 'Times New Roman');

% ---------- 全局 RDPH ----------
figure('Name', 'Full RDPH Plot');
surf(X_full, Y_full, RDPH_subset');
cb = colorbar;
shading interp;
xlabel('Distance Units');
ylabel('Time units');
zlabel('RDPH');
title(sprintf('RDPH - #30 File (VV)', group_id));
set(gca, 'YDir', 'normal');
view(3);
xticks(x_range_full);

set(gca, 'FontName', 'Times New Roman');
set(get(gca,'XLabel'), 'FontName', 'Times New Roman');
set(get(gca,'YLabel'), 'FontName', 'Times New Roman');
set(get(gca,'ZLabel'), 'FontName', 'Times New Roman');
set(get(gca,'Title'),  'FontName', 'Times New Roman');
set(cb, 'FontName', 'Times New Roman');

%% ===================== 5) 局部放大（距离单元 6~8，可改） =====================
x_range_zoom = 6:8;
y_range_zoom = y_range_full;

% 提取局部范围数据：3×1024
RAA_zoom  = RAA_subset(x_range_zoom, :);
RVE_zoom  = RVE_subset(x_range_zoom, :);
RDPH_zoom = RDPH_subset(x_range_zoom, :);

% 局部网格坐标（1024×3）
[X_zoom, Y_zoom] = meshgrid(x_range_zoom, y_range_zoom);

% ---------- 局部 RAA ----------
figure('Name', 'Zoomed RAA Plot (Distance Units 6-8)');
surf(X_zoom, Y_zoom, RAA_zoom');
cb = colorbar;
shading interp;
xlabel('Distance Units');
ylabel('Time units');
zlabel('RAA');
title(sprintf('RAA - Zoomed (6-8) -#30 File (VH)', group_id));
set(gca, 'YDir', 'normal');
view(3);
xticks(x_range_zoom);

set(gca, 'FontName', 'Times New Roman');
set(get(gca,'XLabel'), 'FontName', 'Times New Roman');
set(get(gca,'YLabel'), 'FontName', 'Times New Roman');
set(get(gca,'ZLabel'), 'FontName', 'Times New Roman');
set(get(gca,'Title'),  'FontName', 'Times New Roman');
set(cb, 'FontName', 'Times New Roman');

% ---------- 局部 RVE ----------
figure('Name', 'Zoomed RVE Plot (Distance Units 6-8)');
surf(X_zoom, Y_zoom, RVE_zoom');
cb = colorbar;
shading interp;
xlabel('Distance Units');
ylabel('Time units');
zlabel('RVE');
title(sprintf('RVE - Zoomed (6-8) - #30 File (VH)', group_id));
set(gca, 'YDir', 'normal');
view(3);
xticks(x_range_zoom);

set(gca, 'FontName', 'Times New Roman');
set(get(gca,'XLabel'), 'FontName', 'Times New Roman');
set(get(gca,'YLabel'), 'FontName', 'Times New Roman');
set(get(gca,'ZLabel'), 'FontName', 'Times New Roman');
set(get(gca,'Title'),  'FontName', 'Times New Roman');
set(cb, 'FontName', 'Times New Roman');

% ---------- 局部 RDPH ----------
figure('Name', 'Zoomed RDPH Plot (Distance Units 6-8)');
surf(X_zoom, Y_zoom, RDPH_zoom');
cb = colorbar;
shading interp;
xlabel('Distance Units');
ylabel('Time units');
zlabel('RDPH');
title(sprintf('RDPH - Zoomed (6-8) - #30 File (VH)', group_id));
set(gca, 'YDir', 'normal');
view(3);
xticks(x_range_zoom);

set(gca, 'FontName', 'Times New Roman');
set(get(gca,'XLabel'), 'FontName', 'Times New Roman');
set(get(gca,'YLabel'), 'FontName', 'Times New Roman');
set(get(gca,'ZLabel'), 'FontName', 'Times New Roman');
set(get(gca,'Title'),  'FontName', 'Times New Roman');
set(cb, 'FontName', 'Times New Roman');
