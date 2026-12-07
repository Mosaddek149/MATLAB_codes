% Torsion Test Data Analysis: Stress vs. Strain Plot
clear; clc; close all;

%% 1. Define Constants
L = 73.24;      % Gauge length of the specimen (mm)
d = 5.66;       % Mean diameter of the specimen (mm)

%% 2. Input Raw Data (Observations 1 to 52)
% Torque vector T (N*m)
torque = [ ...
    4.3,  8.4, 10.8, 12.2, 13.0, 14.0, 14.8, 15.2, 15.4, 15.5, ...
    15.8, 15.8, 15.7, 15.6, 15.4, 15.2, 14.9, 15.0, 15.2, 15.6, ...
    15.6, 15.2, 15.0, 14.5, 14.5, 14.9, 15.7, 16.0, 15.9, 15.6, ...
    15.2, 15.0, 14.9, 15.1, 15.5, 15.3, 14.9, 14.7, 14.8, 14.9, ...
    15.4, 15.9, 16.1, 16.1, 15.8, 15.5, 15.2, 15.1, 15.0, 14.9, ...
    14.6, 11.5];

% Angle of Twist vector theta (degrees)
theta = [ ...
    3,   6,   9,   12,  15,  21,  27,  33,  39,  45, ...
    57,  69,  81,  93,  105, 129, 153, 177, 201, 225, ...
    249, 273, 297, 321, 345, 369, 393, 417, 441, 465, ...
    489, 513, 537, 561, 585, 609, 633, 657, 681, 705, ...
    729, 753, 777, 801, 825, 849, 873, 897, 921, 945, ...
    969, 993];

%% 3. Perform Calculations
% Convert theta from degrees to radians
theta_rad = deg2rad(theta); 

% Strain formula: gamma = (theta * d) / (2 * L)
strain = (theta_rad .* d) ./ (2 * L);

% Stress formula: tau = 16 * T / (pi * d^3)
% Note: torque is multiplied by 1000 to convert N*m to N*mm for MPa output
stress = (16 .* (torque .* 1000)) ./ (pi * d^3);

%% 4. Plot the Curve
figure('Color', [1 1 1]); % Opens a clean white background figure window
plot(strain, stress, '-o', ...
    'LineWidth', 2, ...
    'Color', [0.1, 0.4, 0.7], ...
    'MarkerSize', 5, ...
    'MarkerFaceColor', [0.8, 0.2, 0.2]);

%% 5. Formatting the Plot
grid on;
grid minor; % Adds a detailed background grid for reading points easily

% Labels utilizing LaTeX characters for Greek letters
xlabel('Strain, \gamma (mm/mm)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Stress, \tau (MPa)', 'FontSize', 12, 'FontWeight', 'bold');
title('Experimental Stress vs. Strain Curve (Torsion Test)', 'FontSize', 14, 'FontWeight', 'bold');

% Set axis limits slightly wider than data boundaries for clean presentation
xlim([0, max(strain)*1.05]);
ylim([0, max(stress)*1.1]);