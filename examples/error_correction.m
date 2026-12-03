%% Basic error-correction demonstration
% Three-bit repetition coding over a binary symmetric channel.

clear;
close all;
clc;

rng(45);

numBits = 10000;
errorProbability = 0.10;

% Generate synthetic information bits
bits = randi([0 1], 1, numBits);

% Uncoded transmission
uncodedErrors = rand(1, numBits) < errorProbability;

uncodedReceived = xor(bits, uncodedErrors);

uncodedBER = mean(uncodedReceived ~= bits);

% Three-bit repetition encoding
encoded = repmat(bits, 3, 1);

% Simulate independent binary channel errors
channelErrors = rand(size(encoded)) ...
    < errorProbability;

received = xor(encoded, channelErrors);

% Majority-vote decoding
decoded = sum(received, 1) >= 2;

% Calculate decoded bit error rate
codedBER = mean(decoded ~= bits);

% Theoretical repetition-code BER
p = errorProbability;

theoreticalCodedBER = ...
    3*p^2*(1-p) + p^3;

% Display results
fprintf('Uncoded BER: %.4f\n', uncodedBER);

fprintf('Repetition-coded BER: %.4f\n', codedBER);

fprintf('Theoretical coded BER: %.4f\n', ...
    theoreticalCodedBER);

% Visualize results
figure;

bar([uncodedBER, codedBER]);

set(gca, 'XTickLabel', ...
    {'Uncoded', 'Repetition coded'});

ylabel('Bit Error Rate');
title('Basic Error-Correction Demonstration');

grid on;
