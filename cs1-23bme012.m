clc; clear; close all;

% Given values
Is = 1e-9;      % Saturation current (A)
n = 1;
Vt = 0.026;      % Thermal voltage (V)
Vs = 5;          % Supply voltage (V)
R = 1000;        % Resistance (ohm)

% Voltage range
Vd = linspace(0.35,0.45,1000);

% Diode current
Id_diode = (Is*(exp(Vd/(n*Vt)) - 1));

% Load line current
Id_load = ((Vs - Vd)/R);

% Plot
plot(Vd, Id_diode);
hold on;
plot(Vd, Id_load);
grid on;

xlabel('Diode Voltage V_D (V)');
ylabel('Diode Current I_D (A)');
title('Diode Operating Point (Q-Point)');
legend('Diode Characteristic','Load Line');