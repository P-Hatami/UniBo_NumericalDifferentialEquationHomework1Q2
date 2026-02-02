% Parameters
L = 1.0;        % Length of the string
c = 1.0;        % Wave speed
n = 1;          % Mode number
x = linspace(0, L, 100);
t_values = [0, 0.25, 0.5, 0.75, 1.0];  % Time snapshots

% Plot
figure;
hold on;
for i = 1:length(t_values)
    t = t_values(i);
    u = sin(n * pi * x / L) .* cos(n * pi * c * t / L);
    plot(x, u, 'LineWidth', 2);
end
hold off;

xlabel('x');
ylabel('u(x,t)');
title('Wave Equation Solution at Different Times');
legend('t = 0', 't = 0.25', 't = 0.5', 't = 0.75', 't = 1.0');
grid on;
