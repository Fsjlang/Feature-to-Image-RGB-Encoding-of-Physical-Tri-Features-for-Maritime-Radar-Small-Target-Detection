%% ============================================================
%  IPIX 雷达数据三特征（RAA / RDPH / RVE）提取程序
%  数据说明：
%  ipix_s_vh : 140 × 131072 复数矩阵
%  140 = 10 组 × 每组 14 个距离单元
%  131072 点 = 131.072 秒（PRF = 1000 Hz）
%  每 128 点为一个时间窗口，共 1024 个窗口
%
%  输出：
%  RAA  : 140 × 1024
%  RDPH : 140 × 1024
%  RVE  : 140 × 1024
% ============================================================

clear; clc;

%% ----------- 参数设置 -----------
N_cell_group = 14;      % 每组的距离单元个数
N_group      = 10;      % 组数
N_expected   = N_cell_group * N_group;

Nwin = 128;             % 每个时间窗 128 点
PRF  = 1000;            % 脉冲重复频率（Hz）
Fs   = PRF;             % 采样频率

%% ----------- 载入数据 -----------
% ipix_s_vh.mat 中应包含变量 ipix_s_vh (140×131072)
load('ipix_s_vv.mat');

% 若变量名不同，请在此修改
s = s_vv;

% 尺寸检查
[nRow, nSample] = size(s);
assert(nRow == N_expected, '行数错误，应为 140 行');
assert(mod(nSample, Nwin) == 0, '时间长度必须能被 128 整除');

N_time = nSample / Nwin;    % 时间窗数量（1024）

%% ----------- 特征矩阵预分配 -----------
RAA  = zeros(nRow, N_time);   % 相对平均幅度
RDPH = zeros(nRow, N_time);   % 相对多普勒峰高
RVE  = zeros(nRow, N_time);   % 相对多普勒熵

%% ============================================================
%  按组处理（每组 14 个距离单元）
%% ============================================================
for g = 1:N_group
    
    % 当前组对应的行号
    row_start = (g-1)*N_cell_group;
    row_idx   = row_start + (1:N_cell_group);
    
    % 取出当前组数据：14 × 131072
    s_group = s(row_idx, :);
    
    % 将时间序列重排为：14 × 128 × 1024
    % 第二维：时间窗内 128 点
    % 第三维：时间窗编号
    s3 = reshape(s_group, [N_cell_group, Nwin, N_time]);
    
    %% ---------------- 1) 绝对平均时域幅度 ----------------
    % 每个时间窗内，对 128 点取幅度均值
    % 结果尺寸：14 × 1024
    amp_mean = squeeze(mean(abs(s3), 2));
    
    %% ---------------- 2) 多普勒谱及峰高 ----------------
    % 对每个时间窗做 128 点 FFT
    X = fftshift(fft(s3, Nwin, 2), 2);   % 14 × 128 × 1024
    Mag = abs(X);                        % 多普勒幅度谱
    
    % 多普勒峰高（RPH）：最大谱幅 / 平均谱幅
    peak_mag = squeeze(max(Mag, [], 2));   % 14 × 1024
    mean_mag = squeeze(mean(Mag, 2));       % 14 × 1024
    RPH_abs  = peak_mag ./ (mean_mag + eps);
    
    %% ---------------- 3) 多普勒向量熵（VE） ----------------
    % 将谱幅归一化为概率分布
    sum_mag = squeeze(sum(Mag, 2));         % 14 × 1024
    P = Mag ./ (reshape(sum_mag, ...
        [N_cell_group, 1, N_time]) + eps);
    
    % 避免 log(0)
    P = P + eps;
    P = P ./ sum(P, 2);
    
    % Shannon 熵
    VE_abs = squeeze(-sum(P .* log(P), 2)); % 14 × 1024
    
    %% ---------------- 相对特征计算（CUT / 参考单元） ----------------
    for c = 1:N_cell_group
        
        % 参考单元索引（同组内，除自身）
        ref_idx = setdiff(1:N_cell_group, c);
        
        % 参考单元均值
        amp_ref  = mean(amp_mean(ref_idx, :), 1);
        RPH_ref  = mean(RPH_abs(ref_idx, :), 1);
        VE_ref   = mean(VE_abs(ref_idx, :), 1);
        
        % 相对三特征
        RAA(row_idx(c), :)  = amp_mean(c, :) ./ (amp_ref + eps);
        RDPH(row_idx(c), :) = RPH_abs(c, :) ./ (RPH_ref + eps);
        RVE(row_idx(c), :)  = VE_abs(c, :) ./ (VE_ref + eps);
    end
end

%% ---------------- 保存结果 ----------------
save('IPIX_VV_RAA_RDPH_RVE_140x1024.mat', ...
     'RAA', 'RDPH', 'RVE', 'Nwin', 'N_time');

disp('三特征提取完成，结果已保存。');
