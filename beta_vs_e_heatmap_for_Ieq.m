% beta vs e heatmap for infection 
clc;
clear all;

% Simulation settings
tspan = [0 1000];
beta_values = linspace(0, 10, 100);
e_values = linspace(0, 1, 100);    

% Initialize matrix for Equilibrium Adherence
equilibrium_x = zeros(length(e_values), length(beta_values));

% Parameters (keeping consistent with your previous setup)
gamma = 1;      
mu = 0.2;      
alpha_NN = 0.8;
alpha_NI = 0.4;
alpha_IN = 0.4;
alpha_II = 0.1;
c = 0.1;        

fprintf('Simulating Adherence Heatmap...\n');

for i = 1:length(beta_values)
    for j = 1:length(e_values)
        y0 = [0.99, 0.01, 0.75];
        b = beta_values(i);
        eff = e_values(j);
       
        odefun = @(t, y) [
            mu - b*(1 - eff*y(3))*y(1)*y(2) - mu*y(1);              
            b*(1 - eff*y(3))*y(1)*y(2) - (gamma + mu)*y(2);          
            y(3)*(1-y(3))*(b*y(2)*(y(3)*(alpha_IN - alpha_II - alpha_NN + alpha_NI) + alpha_NN - alpha_IN) - c)
        ];
       
        [t, sol] = ode45(odefun, tspan, y0);
       
        % Store the FINAL value of x (y3)
        equilibrium_x(j, i) = sol(end, 2);
    end
end

% Plotting the Results
figure('Color', 'w', 'Name', 'Equilibrium Infection Heatmap');
imagesc(beta_values, e_values, equilibrium_x);
set(gca, 'YDir', 'normal');
colorbar;
colormap(jet); % Changed to parula to distinguish from the FES heatmap
xlabel('Transmission Rate (\beta)');
ylabel('NPI efficacy e');
%title('Equilibrium Infection (i_{eq})');

hold on;
%contour(beta_values, e_values, equilibrium_x, [0.1 0.5 0.9], 'k--'); % Critical thresholds
hold off;