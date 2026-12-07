function [] = plot_Results()

Conv_PlotResults()
Plot_Obj()
load RES;



%% Power Consumption
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.Power');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
% Custom X ticks
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('Power Consumption (KW)', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs Power Consumption']);

%% Utility Payments
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.Utility');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('Utility Payments ($)', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs Utility Payments']);

%% Time-of-Use Pricing (TOU)
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.TOU');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('Time-of-Use Pricing (TOU)', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs Time-of-Use Pricing (TOU)']);

%% PADR
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.PADR');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('PADR (%)', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs PADR']);

%% Cost
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.Cost');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('Cost', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs Cost']);

%% Discomfort
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.Discomfort');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('Discomfort', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs Discomfort']);

%% Energy Consumption 
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.Energy_Consumption');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('Energy Consumption (J)', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs Energy Consumption']);

%% Residual Energy 
X = 5:5:25;
figure('Units', 'inches', 'Position', [1, 1, 8, 6]);  % Increased figure size
b = bar(X, RES.Residual_Energy');
% New colors for the bars (you can customize as needed)
colors = [
    0.8500, 0.3250, 0.0980;   % reddish
    0.9290, 0.6940, 0.1250;   % yellowish
    0.4940, 0.1840, 0.5560;   % purple
    0.4660, 0.6740, 0.1880;   % greenish
    0.3010, 0.7450, 0.9330    % cyan
];
for k = 1:length(b)
    b(k).FaceColor = colors(k,:);
end
xticks(X);
xticklabels({'8am', '10am', '12pm', '2pm', '4pm'});
set(gca, 'FontSize', 14);
xlabel('Time horizon (hours)', 'FontSize', 14);
ylabel('Residual Energy (J)', 'FontSize', 14);
h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
set(h, 'FontSize', 10, 'Orientation', 'horizontal');  % horizontal legend
legend('boxoff');  % remove legend box
set(h, 'Position', [0.25 0.95 0.5 0.03]);  % place legend at top (normalized units)
box off;  % Remove outer box
print('-dtiff', '-r200', ['.\Results\', 'Time horizon vs Residual Energy']);
end
