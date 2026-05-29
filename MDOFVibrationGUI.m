function MDOFVibrationGUI()
% MDOFVibrationGUI  Generic MDOF vibration analysis GUI.

close all; clc;

appName = 'Generic MDOF Vibration Analysis';
fig = figure( ...
    'Name', appName, ...
    'NumberTitle', 'off', ...
    'MenuBar', 'none', ...
    'ToolBar', 'none', ...
    'Resize', 'on', ...
    'Color', [0.94 0.94 0.94], ...
    'Position', [40 60 1450 850]);

handles = struct();
handles.currentN = 5;
handles.maxVisibleDOF = 10;
handles.colors = lines(10);
handles.panelColors.mass = [0.86 0.94 1.00];
handles.panelColors.damp = [1.00 0.94 0.84];
handles.panelColors.stiff = [0.86 1.00 0.88];
handles.panelColors.force = [1.00 1.00 0.86];
handles.panelColors.initial = [0.92 0.86 1.00];

uipanel(fig, ...
    'Units', 'pixels', ...
    'Position', [8 718 1200 92], ...
    'BorderType', 'none', ...
    'BackgroundColor', 'white');

uicontrol(fig, ...
    'Style', 'text', ...
    'String', 'GENERIC MDOF VIBRATION ANALYSIS PROGRAM', ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 18, ...
    'FontWeight', 'bold', ...
    'ForegroundColor', [0.00 0.32 0.70], ...
    'BackgroundColor', 'white', ...
    'Position', [72 770 780 28]);

uicontrol(fig, ...
    'Style', 'text', ...
    'String', 'Group Members:-  olyad kassim ,Nahom Hailu ,Natnael Ayalew ,Natnael Tedla, Nadab Fikre', ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 9, ...
    'ForegroundColor', [0.00 0.45 0.00], ...
    'BackgroundColor', 'white', ...
    'Position', [72 735 820 25]);

uicontrol(fig, ...
    'Style', 'text', ...
    'String', 'Number of DOFs', ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 10, ...
    'BackgroundColor', [0.94 0.94 0.94], ...
    'Position', [18 685 105 22]);

handles.nDOF = uicontrol(fig, ...
    'Style', 'edit', ...
    'String', '5', ...
    'FontSize', 10, ...
    'BackgroundColor', 'white', ...
    'Position', [125 684 60 25], ...
    'Callback', @DOFchange);

uicontrol(fig, ...
    'Style', 'text', ...
    'String', 'Type of Vibration', ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 10, ...
    'BackgroundColor', [0.94 0.94 0.94], ...
    'Position', [215 685 115 22]);

handles.vib = uicontrol(fig, ...
    'Style', 'popupmenu', ...
    'String', {'Free Undamped', 'Free Damped', 'Forced Undamped', 'Forced Damped'}, ...
    'Value', 4, ...
    'FontSize', 10, ...
    'BackgroundColor', 'white', ...
    'Position', [330 684 172 27], ...
    'Callback', @VibChange);

handles.massPanel = makePanel('Mass Matrix [M]', [8 445 385 210], handles.panelColors.mass);
handles.dampPanel = makePanel('Damping Matrix [C]', [400 445 385 210], handles.panelColors.damp);
handles.stiffPanel = makePanel('Stiffness Matrix [K]', [792 445 385 210], handles.panelColors.stiff);

handles.forcePanel = makePanel('Force Inputs', [8 285 592 142], handles.panelColors.force);
handles.initialPanel = makePanel('Initial Conditions', [610 285 585 142], handles.panelColors.initial);

handles.mass = makeMatrixTable(handles.massPanel);
handles.damp = makeMatrixTable(handles.dampPanel);
handles.stiff = makeMatrixTable(handles.stiffPanel);

uicontrol(handles.forcePanel, ...
    'Style', 'text', ...
    'String', 'Force Amplitudes', ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', handles.panelColors.force, ...
    'Position', [6 92 160 20]);

handles.amp = makeRowTable(handles.forcePanel, [6 65 275 25]);

uicontrol(handles.forcePanel, ...
    'Style', 'text', ...
    'String', 'Force Frequencies (rad/s)', ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', handles.panelColors.force, ...
    'Position', [6 38 190 20]);

handles.freq = makeRowTable(handles.forcePanel, [6 12 275 25]);

uicontrol(handles.initialPanel, ...
    'Style', 'text', ...
    'String', 'Initial Displacements', ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', handles.panelColors.initial, ...
    'Position', [6 92 160 20]);

handles.x0 = makeRowTable(handles.initialPanel, [6 65 275 25]);

uicontrol(handles.initialPanel, ...
    'Style', 'text', ...
    'String', 'Initial Velocities', ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', handles.panelColors.initial, ...
    'Position', [6 38 160 20]);

handles.v0 = makeRowTable(handles.initialPanel, [6 12 275 25]);

uicontrol(fig, ...
    'Style', 'text', ...
    'String', 'Simulation Time (s)', ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 10, ...
    'BackgroundColor', [0.94 0.94 0.94], ...
    'Position', [18 245 128 22]);

handles.time = uicontrol(fig, ...
    'Style', 'edit', ...
    'String', '20', ...
    'FontSize', 10, ...
    'BackgroundColor', 'white', ...
    'Position', [145 242 65 26]);

uicontrol(fig, ...
    'Style', 'pushbutton', ...
    'String', 'RUN SIMULATION', ...
    'FontSize', 10, ...
    'FontWeight', 'bold', ...
    'ForegroundColor', 'white', ...
    'BackgroundColor', [0.00 0.65 0.18], ...
    'Position', [265 238 170 35], ...
    'Callback', @Run);

uicontrol(fig, ...
    'Style', 'pushbutton', ...
    'String', 'EXIT', ...
    'FontSize', 10, ...
    'FontWeight', 'bold', ...
    'ForegroundColor', 'white', ...
    'BackgroundColor', [0.78 0.05 0.05], ...
    'Position', [455 238 95 35], ...
    'Callback', @(~, ~) close(fig));

guidata(fig, handles);
setDefaultData(fig, 5);
VibChange();

    function panel = makePanel(titleText, pos, color)
        panel = uipanel(fig, ...
            'Units', 'pixels', ...
            'Title', titleText, ...
            'FontSize', 9, ...
            'FontWeight', 'bold', ...
            'ForegroundColor', [0 0 0], ...
            'BackgroundColor', color, ...
            'Position', pos);
    end

    function table = makeMatrixTable(parent)
        table = uitable(parent, ...
            'Units', 'pixels', ...
            'Data', eye(5), ...
            'ColumnEditable', true, ...
            'ColumnName', [], ...
            'RowName', [], ...
            'FontSize', 9, ...
            'BackgroundColor', [1 1 1; 0.98 0.98 0.98], ...
            'Position', [60 72 250 110]);
    end

    function table = makeRowTable(parent, pos)
        table = uitable(parent, ...
            'Units', 'pixels', ...
            'Data', zeros(1, 5), ...
            'ColumnEditable', true, ...
            'ColumnName', [], ...
            'RowName', [], ...
            'FontSize', 9, ...
            'BackgroundColor', [1 1 1], ...
            'Position', pos);
    end

end

function DOFchange(src, ~)
fig = ancestor(src, 'figure');
h = guidata(fig);
n = str2double(get(h.nDOF, 'String'));
if ~isfinite(n) || n ~= round(n) || n < 1 || n > h.maxVisibleDOF
    errordlg(sprintf('Enter a whole number from 1 to %d.', h.maxVisibleDOF), 'Invalid DOF');
    set(h.nDOF, 'String', num2str(h.currentN));
    return;
end

setDefaultData(fig, n);
end

function VibChange(src, ~)
if nargin == 0 || isempty(src)
    fig = gcf;
else
    fig = ancestor(src, 'figure');
end
h = guidata(fig);
typeIndex = get(h.vib, 'Value');
forcedCase = typeIndex >= 3;
if forcedCase
    state = 'on';
    bg = h.panelColors.force;
else
    state = 'off';
    bg = [0.92 0.92 0.82];
end
set(h.amp, 'Enable', state);
set(h.freq, 'Enable', state);
set(h.forcePanel, 'BackgroundColor', bg);
guidata(fig, h);
end

function setDefaultData(fig, n)
h = guidata(fig);
[M, C, K, x0, v0, F, W] = defaultSystem(n);
h.currentN = n;
set(h.nDOF, 'String', num2str(n));
setTableData(h.mass, M, h.massPanel);
setTableData(h.damp, C, h.dampPanel);
setTableData(h.stiff, K, h.stiffPanel);
setRowData(h.x0, x0, h.initialPanel, 65);
setRowData(h.v0, v0, h.initialPanel, 12);
setRowData(h.amp, F, h.forcePanel, 65);
setRowData(h.freq, W, h.forcePanel, 12);
guidata(fig, h);
end

function [M, C, K, x0, v0, F, W] = defaultSystem(n)
M = eye(n);
C = diag(20 * ones(n, 1));
K = diag(2000 * ones(n, 1));
if n > 1
    C = C - diag(10 * ones(n - 1, 1), 1) - diag(10 * ones(n - 1, 1), -1);
    K = K - diag(1000 * ones(n - 1, 1), 1) - diag(1000 * ones(n - 1, 1), -1);
    C(n, n) = 10;
    K(n, n) = 1000;
end
x0 = zeros(1, n);
x0(1) = 0.05;
v0 = zeros(1, n);
F = zeros(1, n);
F(1) = 100;
W = zeros(1, n);
W(1) = 10;
end

function setTableData(table, data, panel)
n = size(data, 1);
cellWidth = 50;
cellHeight = 23;
panelPos = get(panel, 'Position');
tableWidth = min(panelPos(3) - 42, n * cellWidth + 4);
tableHeight = min(panelPos(4) - 62, n * cellHeight + 4);
left = max(20, round((panelPos(3) - tableWidth) / 2));
bottom = max(24, round((panelPos(4) - tableHeight) / 2) - 4);
set(table, ...
    'Data', data, ...
    'ColumnEditable', true(1, n), ...
    'ColumnWidth', repmat({cellWidth}, 1, n), ...
    'Position', [left bottom tableWidth tableHeight]);
end

function setRowData(table, data, panel, bottom)
n = numel(data);
cellWidth = 52;
panelPos = get(panel, 'Position');
tableWidth = min(panelPos(3) - 15, n * cellWidth + 4);
set(table, ...
    'Data', reshape(data, 1, n), ...
    'ColumnEditable', true(1, n), ...
    'ColumnWidth', repmat({cellWidth}, 1, n), ...
    'Position', [6 bottom tableWidth 25]);
end

function Run(src, ~)
fig = ancestor(src, 'figure');
h = guidata(fig);
try
    input = readInputData(h);
    typeName = getSelectedType(h.vib);
    tspan = linspace(0, input.T, max(2000, ceil(input.T * 120)));

    switch get(h.vib, 'Value')
        case 1
            [t, x, v, a] = solveUndamped(input.M, input.K, input.x0, input.v0, tspan);
        case 2
            [t, x, v, a] = solveDamped(input.M, input.C, input.K, input.x0, input.v0, tspan);
        case 3
            [t, x, v, a] = solveForcedUndamped(input.M, input.K, input.x0, input.v0, input.F, input.W, tspan);
        case 4
            [t, x, v, a] = solveForcedDamped(input.M, input.C, input.K, input.x0, input.v0, input.F, input.W, tspan);
    end

    [naturalFreq, modeShapes] = modalAnalysis(input.M, input.K);
    plotFrequencyResponse(t, x, naturalFreq);
    plotTimeResponse(t, x, typeName, 'Displacement', 'x', 'm');
    plotTimeResponse(t, v, typeName, 'Velocity', '\dot{x}', 'm/s');
    plotTimeResponse(t, a, typeName, 'Acceleration', '\ddot{x}', 'm/s^2');
    plotModalResults(naturalFreq, modeShapes, typeName);
    plotPhasePortrait(t, x, v);
    printSummary(typeName, naturalFreq, modeShapes, input, t, x, v, a);
catch ME
    errordlg(ME.message, 'Simulation Error');
end
end

function input = readInputData(h)
n = str2double(get(h.nDOF, 'String'));
if ~isfinite(n) || n ~= round(n) || n < 1 || n > h.maxVisibleDOF
    error('Number of DOFs must be a whole number from 1 to %d.', h.maxVisibleDOF);
end

input.M = numericTable(h.mass, n, n, 'Mass matrix [M]');
input.C = numericTable(h.damp, n, n, 'Damping matrix [C]');
input.K = numericTable(h.stiff, n, n, 'Stiffness matrix [K]');
input.x0 = numericTable(h.x0, 1, n, 'Initial displacements')';
input.v0 = numericTable(h.v0, 1, n, 'Initial velocities')';
input.F = numericTable(h.amp, 1, n, 'Force amplitudes')';
input.W = numericTable(h.freq, 1, n, 'Force frequencies')';
input.T = str2double(get(h.time, 'String'));

if ~isfinite(input.T) || input.T <= 0
    error('Simulation time must be a positive number.');
end
if rcond(input.M) < 1e-12
    error('Mass matrix [M] must be invertible.');
end
if any(~isfinite(eig(input.K, input.M)))
    error('The mass and stiffness matrices must define a valid eigenvalue problem.');
end
end

function data = numericTable(table, rows, cols, label)
data = get(table, 'Data');
if iscell(data)
    data = cellfun(@str2double, data);
end
data = double(data);
if ~isequal(size(data), [rows cols])
    error('%s must be %d-by-%d.', label, rows, cols);
end
if any(~isfinite(data(:)))
    error('%s contains a non-numeric or empty value.', label);
end
end

function typeName = getSelectedType(popup)
items = get(popup, 'String');
typeName = items{get(popup, 'Value')};
end

function plotFrequencyResponse(t, x, naturalFreq)
dt = mean(diff(t));
fs = 1 / dt;
signal = x(:, 1) - mean(x(:, 1));
nSamples = numel(signal);
fftValues = abs(fft(signal)) / nSamples * 2;
halfCount = floor(nSamples / 2) + 1;
freqAxis = (0:halfCount - 1) * fs / nSamples;
mag = max(fftValues(1:halfCount), eps);

figure('Name', 'Frequency Response (FRF)', 'NumberTitle', 'off', 'Color', 'white', ...
    'Position', [80 80 1400 760]);
semilogy(freqAxis, mag, 'LineWidth', 1.2);
grid on; grid minor;
title('Frequency Response - DOF 1 (FFT of displacement)', 'FontWeight', 'bold');
xlabel('Frequency (Hz)');
ylabel('|X_1(f)| (m)', 'Interpreter', 'tex');
xMax = min(max(freqAxis), max(30, ceil(max(naturalFreq) * 3)));
if xMax <= 0
    xMax = max(freqAxis);
end
xlim([0 xMax]);
hold on;
for i = 1:numel(naturalFreq)
    if naturalFreq(i) <= xMax
        xline(naturalFreq(i), 'r--', sprintf('f_%d = %.3g Hz', i, naturalFreq(i)), ...
            'LabelOrientation', 'aligned', ...
            'LabelVerticalAlignment', 'top', ...
            'LabelHorizontalAlignment', 'left', ...
            'Color', [1 0.25 0.25], ...
            'LineWidth', 1.0);
    end
end
end

function plotTimeResponse(t, y, typeName, responseName, symbol, unitText)
n = size(y, 2);
figure('Name', [responseName ' Response'], 'NumberTitle', 'off', 'Color', 'white', ...
    'Position', [90 70 1400 760]);
for i = 1:n
    subplot(n, 1, i);
    plot(t, y(:, i), 'LineWidth', 1.15, 'Color', responseColor(i));
    grid on;
    title(sprintf('DOF %d - %s', i, responseName), 'FontWeight', 'bold');
    xlabel('Time (s)');
    ylabel(sprintf('%s_%d (%s)', symbol, i, unitText), 'Interpreter', 'tex');
    xlim([t(1) t(end)]);
end
sgtitle(sprintf('%s Response - %s', responseName, typeName), 'FontWeight', 'bold');
end

function plotModalResults(naturalFreq, modeShapes, typeName)
n = numel(naturalFreq);
figure('Name', 'Modal Analysis Results', 'NumberTitle', 'off', 'Color', 'white', ...
    'Position', [100 60 1400 760]);

subplot(1, 2, 1);
bar(1:n, naturalFreq, 0.75, 'FaceColor', [0.20 0.55 0.85]);
grid on;
title('Natural Frequencies', 'FontWeight', 'bold');
xlabel('Mode Number');
ylabel('Natural Frequency (Hz)');
ylim([0 max(naturalFreq) * 1.12 + eps]);
for i = 1:n
    text(i, naturalFreq(i), sprintf('%.3f\nHz', naturalFreq(i)), ...
        'HorizontalAlignment', 'center', ...
        'VerticalAlignment', 'bottom', ...
        'FontSize', 8, ...
        'Color', [0.15 0.15 0.45]);
end

subplot(1, 2, 2);
hold on;
for i = 1:n
    plot(1:n, modeShapes(:, i), '-o', 'LineWidth', 1.3, ...
        'Color', responseColor(i), ...
        'DisplayName', sprintf('Mode %d  f_n=%.2f Hz', i, naturalFreq(i)));
end
grid on;
title('Mass-Normalised Mode Shapes', 'FontWeight', 'bold');
xlabel('DOF');
ylabel('Amplitude');
xlim([1 n]);
legend('Location', 'best');
sgtitle(sprintf('Modal Analysis - %s (%d-DOF System)', typeName, n), ...
    'FontWeight', 'bold', ...
    'Color', [0.00 0.25 0.55]);
end

function plotPhasePortrait(~, x, v)
figure('Name', 'Phase Portrait', 'NumberTitle', 'off', 'Color', 'white', ...
    'Position', [110 55 1400 760]);
plot(x(:, 1), v(:, 1), 'LineWidth', 1.15, 'Color', [0.05 0.40 0.85], ...
    'DisplayName', 'data1');
hold on;
plot(x(1, 1), v(1, 1), 'o', 'MarkerFaceColor', 'g', 'MarkerEdgeColor', 'g', ...
    'MarkerSize', 8, 'DisplayName', 'Start');
plot(x(end, 1), v(end, 1), 's', 'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'r', ...
    'MarkerSize', 7, 'DisplayName', 'End');
grid on;
title('Phase Portrait - DOF 1', 'FontWeight', 'bold');
xlabel('Displacement x_1 (m)', 'Interpreter', 'tex');
ylabel('Velocity \dot{x}_1 (m/s)', 'Interpreter', 'tex');
legend('Location', 'northeast');
end

function c = responseColor(index)
palette = [ ...
    0.0000 0.4470 0.7410; ...
    0.8500 0.3250 0.0980; ...
    0.9290 0.6940 0.1250; ...
    0.4940 0.1840 0.5560; ...
    0.4660 0.6740 0.1880; ...
    0.3010 0.7450 0.9330; ...
    0.6350 0.0780 0.1840; ...
    0.2500 0.2500 0.2500; ...
    0.0000 0.6000 0.5000; ...
    0.6500 0.4500 0.1000];
c = palette(mod(index - 1, size(palette, 1)) + 1, :);
end

function printSummary(typeName, naturalFreq, modeShapes, input, t, x, v, a)
fprintf('\n=== MDOF Vibration Analysis Summary ===\n');
fprintf('Type: %s\n', typeName);
fprintf('DOF: %d\n', size(input.M, 1));
fprintf('Simulation time: %.3g s\n', input.T);
fprintf('Natural frequencies (Hz):\n');
fprintf('  %.6g\n', naturalFreq);
fprintf('Mode shapes (mass-normalised columns):\n');
disp(modeShapes);

peakX = max(abs(x), [], 1);
peakV = max(abs(v), [], 1);
peakA = max(abs(a), [], 1);
fprintf('Peak displacement by DOF (m):\n');
fprintf('  %.6g\n', peakX);
fprintf('Peak velocity by DOF (m/s):\n');
fprintf('  %.6g\n', peakV);
fprintf('Peak acceleration by DOF (m/s^2):\n');
fprintf('  %.6g\n', peakA);

transientCount = max(2, floor(numel(t) * 0.2));
steadyCount = max(2, floor(numel(t) * 0.2));
transientPeak = max(abs(x(1:transientCount, :)), [], 1);
steadyPeak = max(abs(x(end - steadyCount + 1:end, :)), [], 1);
fprintf('Transient-to-steady displacement ratio by DOF:\n');
fprintf('  %.6g\n', transientPeak ./ max(steadyPeak, eps));

if any(abs(input.W(:)) > 0)
    forceHz = abs(input.W(:)) / (2 * pi);
    distanceToMode = min(abs(forceHz(forceHz > 0) - naturalFreq'), [], 2);
    if ~isempty(distanceToMode) && any(distanceToMode < 0.05)
        fprintf('Resonance note: an excitation frequency is very close to a natural frequency.\n');
    else
        fprintf('Resonance note: no entered excitation frequency is within 0.05 Hz of a natural frequency.\n');
    end
end
fprintf('Figures opened: FRF, displacement, velocity, acceleration, modal analysis, phase portrait.\n');
end
