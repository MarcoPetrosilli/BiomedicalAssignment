clc; clear; close all;

%% Load the datasets
load('Es1_emg.mat');

%% Sampling frequencies
fs = 2000;

%% FIR filter
bpFilt = designfilt('bandpassfir', 'FilterOrder', 500, ...
                    'CutoffFrequency1', 30, 'CutoffFrequency2', 450, ...
                    'SampleRate', fs);

emg_filtered = filtfilt(bpFilt, Es1_emg.matrix(:,1));

%% Rectified
emg_rectified = abs(emg_filtered);

%% Envelope
lpFilt = designfilt('lowpassfir', 'FilterOrder', 500, ...
                    'CutoffFrequency', 6, ...
                    'SampleRate', fs);
emg_envelope = filtfilt(lpFilt, emg_rectified);

motionX_envelope = filtfilt(lpFilt, Es1_emg.matrix(:,2));
motionY_envelope = filtfilt(lpFilt, Es1_emg.matrix(:,3));
motionZ_envelope = filtfilt(lpFilt, Es1_emg.matrix(:,4));

%% Downsample
down_factor = 10;
emg_env_ds = downsample(emg_envelope, down_factor);
fs_ds = fs / down_factor;

emg_env_ds_norm = (emg_env_ds - min(emg_env_ds)) / (max(emg_env_ds) - min(emg_env_ds));

motionX_ds  = downsample(motionX_envelope, down_factor);
motionY_ds  = downsample(motionY_envelope, down_factor);
motionZ_ds  = downsample(motionZ_envelope, down_factor);

%% plot
t1 = (0:length(emg_filtered)-1) / fs;

subplot(3, 1, 1)
plot(t1, Es1_emg.matrix(:,1));
hold on;
plot(t1, emg_filtered);
xlabel('Time (s)'); ylabel('Amplitude');
title('Data1 (fs = 2000 Hz)');
legend('Raw', 'Filtered');

subplot(3, 1, 2)
plot(t1, emg_rectified);
hold on;
plot(t1, emg_envelope);
legend('Rectified', 'Envelope');

subplot(3, 1, 3)
t2 = (0:length(emg_env_ds_norm)-1) / fs_ds;
plot(t2, emg_env_ds_norm);
xlabel('Time (s)'); ylabel('Amplitude');
title('Data1 (fs = 200 Hz)');
hold on;
plot(t2, motionX_ds - mean(motionX_ds));
hold on;
plot(t2, motionY_ds  - mean(motionY_ds));
hold on;
plot(t2, motionZ_ds  - mean(motionZ_ds));
legend('EMG', 'MotionX', 'MotionY', 'MotionZ');