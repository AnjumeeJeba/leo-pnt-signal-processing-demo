%% Numerical validation tests
% Independent tests for fundamental DSP concepts.

clear;
clc;

rng(52);

%% Test 1: BPSK symbol mapping

bits = [0 1 0 1];

symbols = 2*bits - 1;

assert(isequal(symbols, [-1 1 -1 1]), ...
    'BPSK mapping failed.');

disp('PASS: BPSK symbol mapping');

%% Test 2: Signal detection without noise

detected = symbols > 0;

assert(all(detected == bits), ...
    'Noiseless signal detection failed.');

disp('PASS: Noiseless signal detection');

%% Test 3: Autocorrelation peak

sequence = 2*randi([0 1], 1, 63) - 1;

acf = conv(sequence, fliplr(sequence));

acf = acf / sum(sequence.^2);

assert(abs(acf(63) - 1) < 1e-10, ...
    'Autocorrelation normalization failed.');

disp('PASS: Autocorrelation normalization');

%% Test 4: Parseval energy conservation

signal = randn(1, 128);

spectrum = fft(signal);

timeEnergy = sum(abs(signal).^2);

frequencyEnergy = ...
    sum(abs(spectrum).^2)/length(signal);

assert(abs(timeEnergy-frequencyEnergy) ...
    < 1e-8, 'FFT energy validation failed.');

disp('PASS: FFT energy conservation');

%% Test 5: Theoretical BER decreases with Eb/N0

ebn0dB = 0:2:8;

ber = 0.5*erfc(sqrt(10.^(ebn0dB/10)));

assert(all(diff(ber) < 0), ...
    'Theoretical BER validation failed.');

disp('PASS: Theoretical BER behaviour');

%% Test 6: Repetition-code error correction

received = [1 0 1; 0 1 0]';

decoded = sum(received, 1) >= 2;

assert(all(decoded == [1 0]), ...
    'Majority-vote decoding failed.');

disp('PASS: Majority-vote decoding');

%% Final summary

disp('------------------------------');
disp('All 6 numerical checks passed.');
