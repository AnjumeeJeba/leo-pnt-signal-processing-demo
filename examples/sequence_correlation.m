%% Binary sequence correlation analysis
% Independent demonstration using synthetic sequences.

clear;
close all;
clc;

rng(31);

N = 127;

% Generate independent bipolar sequences
sequenceA = 2*randi([0 1], 1, N) - 1;
sequenceB = 2*randi([0 1], 1, N) - 1;

% Autocorrelation using convolution
acf = conv(sequenceA, fliplr(sequenceA));

% Cross-correlation
ccf = conv(sequenceA, fliplr(sequenceB));

% Normalize correlation values
acf = acf / sum(sequenceA.^2);

ccf = ccf / sqrt( ...
    sum(sequenceA.^2) * sum(sequenceB.^2));

% Correlation lag axis
lags = -(N-1):(N-1);

% Plot autocorrelation
figure;

subplot(2,1,1);
stem(lags, acf, '.', 'MarkerSize', 5);
grid on;
xlabel('Lag (samples)');
ylabel('Normalized correlation');
title('Autocorrelation Function');

% Plot cross-correlation
subplot(2,1,2);
stem(lags, ccf, '.', 'MarkerSize', 5);
grid on;
xlabel('Lag (samples)');
ylabel('Normalized correlation');
title('Cross-Correlation Function');

fprintf('Zero-lag autocorrelation: %.4f\n', acf(N));

fprintf('Maximum absolute cross-correlation: %.4f\n', ...
    max(abs(ccf)));
