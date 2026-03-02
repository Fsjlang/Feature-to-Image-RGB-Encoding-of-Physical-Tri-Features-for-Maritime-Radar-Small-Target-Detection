clear;
clc;
close all;

%% =========================
% 1. 加载数据
%% =========================

load('F:\备份\数据\五12图片\Photosjis-vv\amplitude_mean_all_vv_group1.mat');
load('F:\备份\数据\五12图片\Photosjis-vv\doppler_mean_all_vv_group1.mat');
load('F:\备份\数据\五12图片\Photosjis-vv\entropy_mean_all_vv_group1.mat');

f1_raw = amplitude_subset(:, :);
f2_raw = doppler_subset(:, :);
f3_raw = entropy_subset(:, :);

%% =========================
% 2. reshape + 求均值
%% =========================

f1 = squeeze(mean(reshape(f1_raw,14,2,[]),2));
f2 = squeeze(mean(reshape(f2_raw,14,2,[]),2));
f3 = squeeze(mean(reshape(f3_raw,14,2,[]),2));

%% =========================
% 3. 安全归一化（无工具箱 + 防常数）
%% =========================

f1 = safe_normalize(f1);
f2 = safe_normalize(f2);
f3 = safe_normalize(f3);

%% =========================
% 4. 图像参数
%% =========================

big_cell = 100;
rows = 2;
cols = 7;

img_h = rows * big_cell;   % 200
img_w = cols * big_cell;   % 700

% 三角形布局（均匀）
centers = [
    50 25;   % 上
    25 75;   % 左下
    75 75    % 右下
];

output_path = 'E:\数据\data2\vv\phots1';
if exist(output_path,'dir') ~= 7
    mkdir(output_path);
end

num_imgs = size(f1,2);

%% =========================
% 5. 生成图像
%% =========================

for i = 1:num_imgs
    
    canvas = uint8(255 * ones(img_h, img_w));   % 白底
    
    for r = 1:rows
        for c = 1:cols
            
            cell_idx = (r-1)*cols + c;
            
            values = [
                f1(cell_idx,i)
                f2(cell_idx,i)
                f3(cell_idx,i)
            ];
            
            x0 = (c-1)*big_cell;
            y0 = (r-1)*big_cell;
            
            %% 画大格子黑框
            
            canvas(y0+1, x0+1:x0+big_cell) = 0;
            canvas(y0+big_cell, x0+1:x0+big_cell) = 0;
            canvas(y0+1:y0+big_cell, x0+1) = 0;
            canvas(y0+1:y0+big_cell, x0+big_cell) = 0;
            
            %% 画三个小正方形
            
            for k = 1:3
                
                cx_local = centers(k,1);
                cy_local = centers(k,2);
                
                % 安全最大半边长
                max_half = min([ ...
                    cx_local-1, ...
                    big_cell-cx_local, ...
                    cy_local-1, ...
                    big_cell-cy_local ...
                ]);
                
                if max_half <= 0
                    continue;
                end
                
                max_side = 2 * max_half;
                
                val = values(k);
                
                % 防 NaN / Inf
                if ~isfinite(val)
                    val = 0;
                end
                
                % 强制限制在 0~1
                val = max(0, min(1, val));
                
                side = floor(val * max_side);
                
                if side <= 1
                    continue;
                end
                
                half = floor(side/2);
                
                cx = x0 + cx_local;
                cy = y0 + cy_local;
                
                x1 = max(1, cx - half);
                x2 = min(img_w, cx + half);
                y1 = max(1, cy - half);
                y2 = min(img_h, cy + half);
                
                if x1 <= x2 && y1 <= y2
                    canvas(y1:y2, x1:x2) = 0;
                end
                
            end
            
        end
    end
    
    imwrite(canvas, fullfile(output_path, ...
        sprintf('image_%03d.png', i)));
    
end

disp('全部图像生成完成。');

%% =========================
% 安全归一化函数
%% =========================
function x = safe_normalize(x)

    xmin = min(x(:));
    xmax = max(x(:));
    
    if xmax > xmin
        x = (x - xmin) / (xmax - xmin);
    else
        % 如果特征是常数，直接置零
        x = zeros(size(x));
    end
    
    % 清理异常值
    x(~isfinite(x)) = 0;
    
end