f0 = 30000;
f1 = 80000;

t = 0.002;
S = 2000000;

k = (f1 - f0)/ t ;

N = t * S;

n = 0:N-1;
time = n / S;

A = 2*pi*(f0*time + 0.5*k*time.^2);

w = 0.5*(1 - cos(2*pi*n/(N-1)));

s = sin(A) .* w;

figure(1)
plot(time , s);
xlabel("time(ms)");
ylabel("y");
title('Lets seeee');

