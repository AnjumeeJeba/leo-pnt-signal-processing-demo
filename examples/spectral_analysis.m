%% FFT-based spectral analysis
% Independent educational PSD estimation example.

clear;
close all;
clc;

rng(21);

% Synthetic binary sequence
numSymbols = 256;
samplesPerSymbol = 16;

bits = randi([0 1], 1, numSymbols);
symbols = 2 * bits - 1;

% Generate oversampled baseband signal
signal = repelem(symbols, samplesPerSymbol);

fs = 16000;
N = length(signal);

% Compute Fourier transform
spectrum = fftshift(fft(signal));

% Two-sided periodogram PSD estimate
psd = abs(spectrum).^2 / (fs * N);

% Frequency axis
frequency = (-N/2:N/2-1) * fs/N;

% Convert PSD to decibels
psdDB = 10*log10(max(psd, eps));

% Plot frequency-domain characteristics
figure;

plot(frequency/1000, psdDB, ...
    'LineWidth', 1.2);

grid on;
xlabel('Frequency (kHz)');
ylabel('PSD (dB/Hz)');
title('Synthetic BPSK Power Spectral Density');

% Estimate integrated signal power
frequencyResolution = fs/N;
estimatedPower = sum(psd)*frequencyResolution;

fprintf('Estimated signal power: %.4f\n', ...
    estimatedPower);
