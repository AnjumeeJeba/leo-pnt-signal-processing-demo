%% Binary Phase Shift Keying (BPSK)
% Independent educational signal processing example.

clear;
close all;
clc;

rng(12);

% Demonstration parameters
numBits = 12;
bitDuration = 1;
samplesPerBit = 100;
carrierFrequency = 3;

% Generate synthetic binary information
bits = randi([0 1], 1, numBits);

% Map binary bits to bipolar symbols
symbols = 2 * bits - 1;

% Oversample the symbols
baseband = repelem(symbols, samplesPerBit);

% Generate time vector
fs = samplesPerBit / bitDuration;
t = (0:length(baseband)-1) / fs;

% Generate carrier
carrier = cos(2*pi*carrierFrequency*t);

% Perform BPSK modulation
modulatedSignal = baseband .* carrier;

% Visualize baseband signal
figure;

subplot(2,1,1);
stairs(t, baseband, 'LineWidth', 1.5);
grid on;
ylim([-1.5 1.5]);
xlabel('Time (s)');
ylabel('Amplitude');
title('Bipolar Binary Signal');

% Visualize modulated signal
subplot(2,1,2);
plot(t, modulatedSignal, 'LineWidth', 1);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('BPSK Modulated Signal');
