%Magnetic field along the axis of a Helmholtz coil pair 
%Define the function f(α)
f = @(alpha) 1 ./ ((alpha.^2 + 1) .* sqrt(alpha.^2 + 2));
% Parameters
gamma = 0.5445;          % Optimal gamma from the paper/spacing ratio
gamma_plus5 = gamma*1.02;
gamma_minus5 = gamma*.98;
L_in = 7.5;                       % Square coil side length in inches; diameter of one side
L = L_in*.0254;                   % coil side length in meter
D = gamma * L;           % Distance between coil centers
d_plus5 = gamma_plus5*L;
d_minus5 = gamma_minus5*L;
% Position range along z-axis
z = linspace(-1, 1, 1000);   % +/- 1 meter from center
% Convert to dimensionless α values
alpha1 = (z+D/2) / (L/2);           
alpha2 = (z - D/2) / (L/2);
alpha1_plus5 = (z+ (d_plus5/2)) / (L/2);           
alpha2_plus5 = (z - (d_plus5/2)) / (L/2);
alpha1_minus5 = (z+d_minus5/2) / (L/2);           
alpha2_minus5 = (z - d_minus5/2) / (L/2);
% Compute B(z)
Bz = f(alpha1) + f(alpha2);
Bz_plus5 = f(alpha1_plus5) + f(alpha2_plus5);
Bz_minus5 = f(alpha1_minus5) + f(alpha2_minus5);
% Compute B(0) at the center of the cage
B0 = 2 * f(gamma);   % since f is symmetric, f(γ) = f(-γ)
B0_plus5 = 2*f(gamma_plus5);
B0_minus5 = 2*f(gamma_minus5);
% Bz/B0
B = Bz / B0;
B_plus5 = Bz_plus5 / B0_plus5;
B_minus5 = Bz_minus5 / B0_minus5;
% Plot
figure;
plot(z, B, 'LineWidth', 2); hold on;
plot(z, B_plus5, 'LineWidth', 2);
plot(z, B_minus5, 'LineWidth', 2);
xlabel('Distance from center (m)');
ylabel('Magnetic Field B(z)/B(0)');
title('Magnetic Field along Axis of Helmholtz Coil Pair');
grid on;
legend("ideal", "+5%", "-5%");
ylim([0.98,1.005]); %set the limit of the y-axis

% Define the geometry function f(α) for square Helmholtz coils
f = @(alpha) 1 ./ ((alpha.^2 + 1) .* sqrt(alpha.^2 + 2));
% Parameters
mu = 4 * pi * 1e-7;      % Magnetic permeability of free space (H/m)
B = 300;                 % Desired magnetic field in micro Teslas (µT)
I = 3;                   % Max available current in Amps
% Calculate required number of turns per coil
N = (B * 1e-6 * pi * L) / (8 * f(gamma) * mu * I);
fprintf("Field strength: %.0f(µT)\n",B);
fprintf("Number of turns per coil: %.4f \n",N);
