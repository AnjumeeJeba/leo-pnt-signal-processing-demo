%% Monte Carlo BER simulation
% Independent BPSK communication system over AWGN.

clear;
close all;
clc;

rng(17);

% Independent simulation parameters
ebn0dB = 0:2:8;
numBits = 200000;

ber = zeros(size(ebn0dB));

for k = 1:numel(ebn0dB)

    % Generate random information bits
    bits = randi([0 1], 1, numBits);

    % BPSK symbol mapping
    symbols = 2*bits - 1;

    % Convert Eb/N0 to linear scale
    gamma = 10^(ebn0dB(k)/10);

    % Generate Gaussian noise
    noise = randn(1, numBits) / sqrt(2*gamma);

    % Simulate AWGN channel
    received = symbols + noise;

    % Hard-decision detection
    detected = received > 0;

    % Calculate bit error rate
    ber(k) = mean(detected ~= bits);

    fprintf('Eb/N0: %d dB | BER: %.6f\n', ...
        ebn0dB(k), ber(k));

end

% Theoretical BPSK BER
theoreticalBER = 0.5 * erfc( ...
    sqrt(10.^(ebn0dB/10)));

% Compare simulation with theory
figure;

semilogy(ebn0dB, ber, 'o-', ...
    'LineWidth', 1.5);

hold on;

semilogy(ebn0dB, theoreticalBER, '--', ...
    'LineWidth', 1.5);

grid on;

xlabel('Eb/N0 (dB)');
ylabel('Bit Error Rate');

legend('Monte Carlo simulation', ...
    'Theoretical BPSK');

title('BPSK Performance over AWGN');

hold off;
