%% Parameters
fs = 2e6;               % Sampling rate: 2 MHz
T = 0.01;               % Duration: 10 ms
N = round(fs * T);      % Total samples

%% Create white noise pulse
signal = randn(N, 1);   % white noise

%% Simulate a delayed echo
delay_time = 0.0005;                % 0.5 ms delay
delay_samples = round(delay_time * fs);
echo_strength = 0.6;                % echo amplitude
signal_echo = [zeros(delay_samples,1); signal(1:end-delay_samples)] * echo_strength;

%% Combine original signal with echo
signal_total = signal + signal_echo;

%% Plot
figure;
subplot(2,1,1);
plot(signal); title('Original White Noise Pulse'); xlabel('Samples'); ylabel('Amplitude');
subplot(2,1,2);
plot(signal_total); title('White Noise with Echo'); xlabel('Samples'); ylabel('Amplitude');

%% Play with normalization if needed
signal_total = signal_total / max(abs(signal_total));





% Assume 'signal' is your white noise
% Step 1: FFT of the signal
Y = fft(signal);

% Step 2: Compute magnitude
magY = abs(Y);

% Step 3: Avoid division by zero
magY(magY==0) = eps;

% Step 4: Whitening (normalize spectrum)
Y_white = Y ./ magY;

% Step 5: Convert back to time-domain
signal_white = real(ifft(Y_white));

% Optional: Plot
figure;
subplot(2,1,1); plot(signal); title('Original Signal');
subplot(2,1,2); plot(signal_white); title('Whitened Signal');


% FFT of both signals
X1 = fft(signal_total);
X2 = fft(signal);

% GCC-PHAT
R = (X1 .* conj(X2)) ./ abs(X1 .* conj(X2) + eps);  % Add eps to avoid division by zero
r = ifft(R);   % cross-correlation

% Find delay
[~, idx] = max(abs(r));
time_delay = (idx-1)/fs;  % in seconds

fprintf('Estimated echo delay: %.6f s\n', time_delay);

% Plot
figure;
plot(r); title('GCC-PHAT Cross-Correlation'); xlabel('Samples'); ylabel('Correlation');
