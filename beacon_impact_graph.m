clc; clear; close all;
% Reading the data from the excel file (skip the 2 header rows)
data = readmatrix("beacon_impact_data.xlsx", "NumHeaderLines", 2);
% Organizing the data
angle            = data(:, 1);
five_m_drop      = data(:, 2);
three_m_drop     = data(:, 3);   % 3 m data is now column 3
tensile_strength = data(1, 4);   % Tensile strength is now column 4

% Font sizes (adjust as needed)
axisNumFont = 14;   % tick labels (axis numbers)
labelFont   = 16;   % x and y axis labels
legendFont  = 14;   % legend
titleFont   = 18;   % title

% Creating the plot
figure;
hold on;
grid on;
% 5 m drop – blue circles
plot(angle, five_m_drop, ':', ...
    'LineWidth', 2, ...
    'Color', 'b', ...
    'Marker', 'o', ...
    'MarkerSize', 8, ...
    'MarkerFaceColor', 'b', ...
    'MarkerEdgeColor', 'none');
% 3 m drop – magenta triangles
plot(angle, three_m_drop, ':', ...
    'LineWidth', 2, ...
    'Color', 'm', ...
    'Marker', '^', ...
    'MarkerSize', 8, ...
    'MarkerFaceColor', 'm', ...
    'MarkerEdgeColor', 'none');
% Bright red, thick tensile strength reference line
yline(tensile_strength, 'r', 'LineWidth', 2.5);

% Axis numbers (tick labels)
set(gca, 'FontSize', axisNumFont);

xlabel('Impact Angle (Degrees)', 'FontSize', labelFont);
ylabel('Maximum Stress (MPa)',   'FontSize', labelFont);
xlim([90, 180]);
ylim([5, 50]);
legend('5 m Drop Height', '3 m Drop Height', 'Tensile Strength', ...
    'Location', 'best', 'FontSize', legendFont);
title('Maximum Stress vs. Impact Angle', 'FontSize', titleFont);
hold off;