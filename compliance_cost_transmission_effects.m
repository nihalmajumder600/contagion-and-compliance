clc;
clear all;

% --- Data Setup ---
b = linspace(0, 10, 100);
tspan = [0 500];
e_values = [0.25, 0.50, 0.75, 1];

% --- Styling Variables ---
LineThick = 2.5;     % Thickness of the lines
LabelFS = 15;        % Font size for axis labels
TitleFS = 16;        % Font size for titles
AxisFS = 12;         % Font size for axis numbers (ticks)
LegendFS = 14;       % Font size for legends

figure('Position', [100, 100, 1100, 450], 'Color', 'w');

for w = 1:length(e_values)
    e = e_values(w);
   
    % Model Parameters
    gamma = 1; mu = 0.2;
    alpha_NN = 0.8; alpha_NI = 0.4; alpha_IN = 0.4; alpha_II = 0.1;
    c = 0.1;
   
    i_eq = zeros(size(b));
    x_eq = zeros(size(b));

    for i = 1:length(b)
        y0 = [0.99, 0.01, 0.75];
        odefun = @(t, y) [mu - b(i)*(1-e*y(3))*y(1)*y(2) - mu*y(1)-0.0*y(1);
                          b(i)*(1-e*y(3))*y(1)*y(2) - (gamma+mu)*y(2);
                          y(3)*(1-y(3))*(b(i)*y(2)*(y(3)*(alpha_IN - alpha_II - alpha_NN + alpha_NI)+alpha_NN - alpha_IN) - c)];
       
        [~, sol] = ode45(odefun, tspan, y0);
        i_eq(i) = sol(end, 2);
        x_eq(i) = sol(end, 3);
    end

    % --- Subplot 1: Infection Equilibrium ---
    subplot(1, 2, 1)
    plot(b, i_eq, 'LineWidth', LineThick)
    hold on
   
    % --- Subplot 2: Adherence Equilibrium ---
    subplot(1, 2, 2)
    plot(b, x_eq, 'LineWidth', LineThick)
    hold on
end

% --- Final Formatting for Subplot 1 ---
subplot(1, 2, 1)
% Using TeX for \beta and i_{eq}
xlabel('Transmission Rate (\beta)', 'FontSize', LabelFS)
ylabel('Infection level (i_{eq})', 'FontSize', LabelFS)
%title('Epidemic Equilibrium', 'FontSize', TitleFS)
set(gca, 'FontSize', AxisFS, 'TickDir', 'out', 'Box', 'off')
ylim([0 0.2]); grid on
%legend('e = 0.25', 'e = 0.50', 'e = 0.75', 'e = 1.00', ...
      % 'FontSize', LegendFS, 'Location', 'best')

% --- Final Formatting for Subplot 2 ---
subplot(1, 2, 2)
% Using TeX for \beta and x_{eq}
xlabel('Transmission Rate (\beta)', 'FontSize', LabelFS)
ylabel('Adherence level (x_{eq})', 'FontSize', LabelFS)
%title('Behavioral Equilibrium', 'FontSize', TitleFS)
set(gca, 'FontSize', AxisFS, 'TickDir', 'out', 'Box', 'off')
ylim([0 1.1]); grid on
legend('e = 0.25', 'e = 0.50', 'e = 0.75', 'e = 1.00', ...
      'FontSize', LegendFS, 'Location', 'best')
%%

clc;
clear all;

% --- Data Setup ---
b = linspace(0, 10, 100);
tspan = [0 500];
e_values = [0.25, 0.50, 0.75, 1];

% --- Styling Variables ---
LineThick = 2.5;     % Thickness of the lines
LabelFS = 15;        % Font size for axis labels
TitleFS = 16;        % Font size for titles
AxisFS = 12;         % Font size for axis numbers (ticks)
LegendFS = 12;       % Font size for legends

figure('Position', [100, 100, 1100, 450], 'Color', 'w');

for w = 1:length(e_values)
    e = e_values(w);
   
    % Model Parameters
    gamma = 1; mu = 0.2;
    alpha_NN = 0.8; alpha_NI = 0.4; alpha_IN = 0.4; alpha_II = 0.1;
    c = 0.3;
   
    i_eq = zeros(size(b));
    x_eq = zeros(size(b));

    for i = 1:length(b)
        y0 = [0.99, 0.01, 0.75];
        odefun = @(t, y) [mu - b(i)*(1-e*y(3))*y(1)*y(2) - mu*y(1);
                          b(i)*(1-e*y(3))*y(1)*y(2) - (gamma+mu)*y(2);
                          y(3)*(1-y(3))*(b(i)*y(2)*(y(3)*(alpha_IN - alpha_II - alpha_NN + alpha_NI)+alpha_NN - alpha_IN) - c)];
       
        [~, sol] = ode45(odefun, tspan, y0);
        i_eq(i) = sol(end, 2);
        x_eq(i) = sol(end, 3);
    end

    % --- Subplot 1: Infection Equilibrium ---
    subplot(1, 2, 1)
    plot(b, i_eq, 'LineWidth', LineThick)
    hold on
   
    % --- Subplot 2: Adherence Equilibrium ---
    subplot(1, 2, 2)
    plot(b, x_eq, 'LineWidth', LineThick)
    hold on
end

% --- Final Formatting for Subplot 1 ---
subplot(1, 2, 1)
% Using TeX for \beta and i_{eq}
xlabel('Transmission Rate (\beta)', 'FontSize', LabelFS)
ylabel('Infection level (i_{eq})', 'FontSize', LabelFS)
%title('Epidemic Equilibrium', 'FontSize', TitleFS)
set(gca, 'FontSize', AxisFS, 'TickDir', 'out', 'Box', 'off')
ylim([0 0.2]); grid on
%legend('e = 0.25', 'e = 0.50', 'e = 0.75', 'e = 1.00', ...
       %'FontSize', LegendFS, 'Location', 'best')

% --- Final Formatting for Subplot 2 ---
subplot(1, 2, 2)
% Using TeX for \beta and x_{eq}
xlabel('Transmission Rate (\beta)', 'FontSize', LabelFS)
ylabel('Adherence level (x_{eq})', 'FontSize', LabelFS)
%title('Behavioral Equilibrium', 'FontSize', TitleFS)
set(gca, 'FontSize', AxisFS, 'TickDir', 'out', 'Box', 'off')
ylim([0 1.1]); grid on
%legend('e = 0.25', 'e = 0.50', 'e = 0.75', 'e = 1.00', ...
 %      'FontSize', LegendFS, 'Location', 'best')