% MATLAB Code for Modeling Cherenkov Emission Spectrum in Brain Radiotherapy

% Define constants
c = 299792458; % Speed of light in vacuum (m/s)
h = 6.62607015e-34; % Planck's constant (J*s)
n = 1.4; % Refractive index of brain tissue (approximate)

% Define energy range for incident particles (e.g., electrons)
E = linspace(1, 20, 1000) * 1e6; % Energy range from 1 to 20 MeV

% Define wavelength range for Cherenkov emission
lambda = linspace(200, 800, 1000) * 1e-9; % Wavelength range from 200 to 800 nm

% Calculate Cherenkov threshold energy
E_th = 0.511e6 * (sqrt(1 - 1/n^2) - 1); % Threshold energy in eV

% Calculate Cherenkov emission spectrum
spectrum = zeros(length(E), length(lambda));
for i = 1:length(E)
    if E(i) > E_th
        beta = sqrt(1 - (0.511e6 / E(i))^2); % Relativistic beta
        spectrum(i, :) = (1 - 1./(beta^2 * n^2)) ./ lambda.^2;
    end
end

% Sum up contributions from all energies
total_spectrum = sum(spectrum, 1);

% Plot the results
figure;
plot(lambda*1e9, total_spectrum / max(total_spectrum));
xlabel('Wavelength (nm)');
ylabel('Normalized Intensity (a.u.)');
title('Cherenkov Emission Spectrum in Brain Tissue');
grid on;

% Calculate the peak wavelength
[~, peak_idx] = max(total_spectrum);
peak_wavelength = lambda(peak_idx) * 1e9;
fprintf('Peak wavelength: %.2f nm\n', peak_wavelength);
% ... [Previous code remains the same up to the plotting section] ...

% Plot the results
figure('Position', [100, 100, 800, 600]);  % Create a larger figure

% Plot the spectrum
plot(lambda*1e9, total_spectrum / max(total_spectrum), 'LineWidth', 2);
xlabel('Wavelength (nm)', 'FontSize', 14);
ylabel('Normalized Intensity (a.u.)', 'FontSize', 14);
title('Cherenkov Emission Spectrum in Brain Tissue', 'FontSize', 16);
grid on;
set(gca, 'FontSize', 12);

% Customize the plot
xlim([min(lambda*1e9), max(lambda*1e9)]);
ylim([0, 1.1]);

% Add vertical lines for visible spectrum
visible_spectrum = [380, 450, 495, 570, 590, 620, 750];
colors = {'v', 'b', 'c', 'g', 'y', 'o', 'r'};
for i = 1:length(visible_spectrum)
    xline(visible_spectrum(i), '--', colors{i}, 'LineWidth', 1.5);
end

% Add legend for visible spectrum
legend('Cherenkov Spectrum', 'Violet', 'Blue', 'Cyan', 'Green', 'Yellow', 'Orange', 'Red', ...
       'Location', 'northeast', 'FontSize', 10);

% Calculate and display the peak wavelength
[~, peak_idx] = max(total_spectrum);
peak_wavelength = lambda(peak_idx) * 1e9;
text(0.7*max(lambda*1e9), 0.9, sprintf('Peak wavelength: %.2f nm', peak_wavelength), ...
     'FontSize', 12, 'BackgroundColor', 'w', 'EdgeColor', 'k');

% Add a colorbar to represent the visible spectrum
colormap(jet(256));
c = colorbar('Ticks', [], 'Position', [0.93 0.1 0.02 0.8]);
c.Label.String = 'Visible Spectrum';
c.Label.Rotation = 270;
c.Label.Position = [3.5, 0.5, 0];

% Save the figure
saveas(gcf, 'cerenkov_emission_spectrum.png');

fprintf('Peak wavelength: %.2f nm\n', peak_wavelength);
fprintf('Figure saved as cerenkov_emission_spectrum.png\n');