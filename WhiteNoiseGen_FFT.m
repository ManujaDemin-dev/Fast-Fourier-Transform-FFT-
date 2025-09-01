fs = 2000000;
T = 0.014;

N = (fs * T);

fprintf("%d the number of smaples bro :" , N);



signal = zeros(N , 1);

num_echoes = 5;
min_delay_samples = round(0.00001 * fs);


echo_delay = sort(randi([min_delay_samples , N], num_echoes , 1));


for i = 1: num_echoes
    d = echo_delay(i);
    amp = 1 / (d^2);
    signal(d) = signal(d) + amp;

end


noise_sigma = 0.001;
signal = signal + noise_sigma * randn(N,1);

t = (0:N-1)/fs * 1000;

figure(1);
plot(t , signal);
title('2 MHz sample eka bro');
xlabel('Time (ms)');
ylabel('Amplitude');
grid on;




