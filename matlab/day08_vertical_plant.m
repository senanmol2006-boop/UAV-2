%% Day 8: Ideal vertical UAV plant — analytical response
clear; clc; close all;

m = 2;              % kg
g = 9.81;           % m/s^2
T0 = m*g;           % hover thrust, N
U = 0.4;            % thrust increment, N
ts = 1;             % step time, s
zi = 0;             % initial altitude, m
vi = 0;             % initial vertical velocity, m/s

t = (0:0.01:6).';
b = max(t-ts, 0);    % elapsed time after step

v = vi + (U/m)*b;
z = zi + vi*b + (U/(2*m))*b.^2;
T = T0 + U;

fprintf('Hover thrust T0 = %.2f N\n', T0);
fprintf('Total thrust after step = %.2f N\n', T);
fprintf('At t=3 s: v=%.3f m/s, z=%.3f m\n', ...
    interp1(t,v,3), interp1(t,z,3));
fprintf('At t=6 s: v=%.3f m/s, z=%.3f m\n', v(end), z(end));

figure('Name','Day 8 Ideal Vertical UAV Plant');
plot(t,z,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Altitude z (m)');
title('Altitude response to a delayed thrust increment');

figure('Name','Day 8 Vertical Velocity');
plot(t,v,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Vertical velocity v (m/s)');
title('Velocity response to a delayed thrust increment');

assert(abs(v(end)-1.0) < 1e-10, 'Unexpected final velocity');
assert(abs(z(end)-2.5) < 1e-10, 'Unexpected final altitude');
