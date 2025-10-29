clc; clear; close all;

%% Load the datasets
load('data1.mat');
load('data2.mat');
load('data3.mat');

%% Sampling frequencies
fs1 = 2000;
fs2 = 166;
fs3 = 250;

%% Time vectors
t1 = (0:length(data1)-1) / fs1;
t2 = (0:length(data2)-1) / fs2;
t3 = (0:length(data3)-1) / fs3;

%% Plot all datasets
figure('Name','Assignment 0 Data Overview','Position',[100 100 900 700]);

subplot(3,1,1);
plot(t1, data1);
xlabel('Time (s)'); ylabel('Amplitude');
title('Data1 (fs = 2000 Hz)');

subplot(3,1,2);
plot(t2, data2(1,:), 'b'); 
hold on;
plot(t2, data2(2,:), 'r');
legend('Channel 1','Channel 2');
xlabel('Time (s)'); ylabel('Amplitude');
title('Data2 (fs = 166 Hz)');

subplot(3,1,3);
plot(t3, data3);
xlabel('Time (s)'); ylabel('Amplitude');
title('Data3 (fs = 250 Hz)');

sgtitle('Raw Signals');

%% Observations and classification
% Data1:
%   - High-frequency fluctuations and irregular bursts.
%   - Sample rate = 2000 Hz (typical for EMG recordings).
%   - Likely represents EMG (muscle activity) data.
%
% Data2:
%   - Two channels, both smooth and slowly varying.
%   - Sample rate = 166 Hz (common for motion data).
%   - Likely represents motion data.
%
% Data3:
%   - Moderate-frequency oscillations (<40 Hz), smaller amplitude.
%   - Sample rate = 250 Hz (typical for EEG).
%   - Likely represents EEG data.

%% Rough frequency content estimation
% (Optional quick-look using FFT)
figure('Name','Frequency Spectra','Position',[100 100 900 700]);

% Data1 spectrum
N1 = length(data1);
f1 = (0:N1-1)*(fs1/N1);
Y1 = abs(fft(data1));
subplot(3,1,1);
plot(f1, Y1);
xlim([0 500]);
title('Data1 Spectrum (Expected EMG: ~20–500 Hz)');
xlabel('Frequency (Hz)'); ylabel('Magnitude');

% Data2 spectrum
N2 = length(data2);
f2 = (0:N2-1)*(fs2/N2);
Y2 = abs(fft(data2(1,:)));
subplot(3,1,2);
plot(f2, Y2);
xlim([0 20]);
title('Data2 Spectrum (Expected Motion: <10 Hz)');
xlabel('Frequency (Hz)'); ylabel('Magnitude');

% Data3 spectrum
N3 = length(data3');
f3 = (0:N3-1)*(fs3/N3);
Y3 = abs(fft(data3'));
subplot(3,1,3);
plot(f3, Y3);
xlim([0 60]);
title('Data3 Spectrum (Expected EEG: <40 Hz)');
xlabel('Frequency (Hz)'); ylabel('Magnitude');

sgtitle('Approximate Frequency Content');