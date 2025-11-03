% MATLAB script to plot a sine wave
x = linspace(0, 4*pi, 1000);
y = sin(x);
plot(x, y);
title('Sine Wave');
xlabel('x');
ylabel('sin(x)');
grid on;
