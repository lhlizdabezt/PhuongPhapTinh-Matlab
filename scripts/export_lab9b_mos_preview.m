function export_lab9b_mos_preview
% Reproduce the Lab 9B coursework model shown in the README.
root = fileparts(fileparts(mfilename('fullpath')));
source = fullfile(root, 'labs', 'lab9b', 'matlab');
addpath(source);
restorePath = onCleanup(@() rmpath(source));
[vds, vgs, ids, saturation] = DongMOSFET9B(200, 0.7, 0.02, 180, 90);

figureHandle = figure('Visible', 'off', 'Theme', 'light', 'Position', [100 100 700 410]);
closeFigure = onCleanup(@() close(figureHandle));
axesHandle = axes(figureHandle, 'FontName', 'Arial', 'FontSize', 11);
hold(axesHandle, 'on');
colors = [0.17 0.28 0.37; 0.10 0.35 0.63; 0.00 0.43 0.38; 0.63 0.26 0.15];
for index = 1:numel(vgs)
    regionChange = find(saturation(index, :), 1);
    x = vds;
    y = ids(index, :)/1000;
    if ~isempty(regionChange)
        x = [x(1:regionChange-1) NaN x(regionChange:end)];
        y = [y(1:regionChange-1) NaN y(regionChange:end)];
    end
    plot(axesHandle, x, y, 'LineWidth', 1.7, 'Color', colors(index, :), ...
        'DisplayName', sprintf('Gate-source voltage %.1f V', vgs(index)));
end
xlabel(axesHandle, 'Drain-source voltage (V)');
ylabel(axesHandle, 'Drain current (mA)');
legend(axesHandle, 'Location', 'northwest');
axis(axesHandle, [0 5 -0.25 7]);
grid(axesHandle, 'on');
exportgraphics(figureHandle, fullfile(root, 'docs', 'lab9b-mosfet.png'), ...
    'Resolution', 150, 'BackgroundColor', 'white', 'Padding', 14);
end
