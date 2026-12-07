function [] = Plot_Obj()

load RES1;

%% Power Consumption
Graph = RES1.Power(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('Power Consumption (KW)', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
% Save figure
path = ['./Results/Connection_PROPOSED_Power_Consumption.png'];
saveas(gcf, path);
pause(2);
close(gcf);

%% Utility Payments
Graph = RES1.Utility(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('Utility Payments ($)', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
% Save figure
path = ['./Results/Connection_PROPOSED_Utility_Payments.png'];
saveas(gcf, path);
pause(2);
close(gcf);

%% Time-of-Use Pricing (TOU)
Graph = RES1.TOU(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('Time-of-Use Pricing (TOU)', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
% Save figure
path = ['./Results/Connection_PROPOSED_Time_of_Use_Pricing.png'];
saveas(gcf, path);
pause(2);
close(gcf);

%% PADR
Graph = RES1.PADR(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('PADR (%)', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
% Save figure
path = ['./Results/Connection_PROPOSED_PADR.png'];
saveas(gcf, path);
pause(2);
close(gcf);

%% Cost
Graph = RES1.Cost(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('Cost', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
% Save figure
path = ['./Results/Connection_PROPOSED_Cost.png'];
saveas(gcf, path);
pause(2);
close(gcf);

%% Discomfort
Graph = RES1.Discomfort(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('Discomfort', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
% Save figure
path = ['./Results/Connection_PROPOSED_Discomfort.png'];
saveas(gcf, path);
pause(2);
close(gcf);

%% Energy Consumption
Graph = RES1.Energy_Consumption(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('Energy Consumption (J)', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
% Save figure
path = ['./Results/Connection_PROPOSED_EnergyConsumption.png'];
saveas(gcf, path);
pause(2);
close(gcf);

%% Residual Energy 
Graph = RES1.Residual_Energy(5, :);
ALG = [1, 2, 3, 4, 5];    
% Create figure (increased size)
figure('Units','inches','Position',[1, 1, 10, 7]); % Width=10, Height=7
% Create bar chart with custom colors
barColors = [1 0 0; 0 0 1; 0 1 0; 1 1 0; 1 0.75 0.8]; % RGB colors for bars
b = bar(ALG, Graph, 'FaceColor','flat');
% Assign colors to each bar
for k = 1:length(Graph)
    b.CData(k,:) = barColors(k,:);
end
% Labels with bold font and increased size
xlabel('No of Connections', 'FontWeight', 'bold', 'FontSize', 14);
ylabel('Residual Energy (J)', 'FontWeight', 'bold', 'FontSize', 14);
% Increase tick label size
ax = gca;
ax.Box = 'off';
ax.YGrid = 'on';
ax.XGrid = 'off';
ax.GridLineStyle = '-';
ax.GridAlpha = 0.7;
ax.FontSize = 12; % tick labels size
path = ['./Results/Connection_PROPOSED_ResidualEnergy.png'];
saveas(gcf, path);
pause(2);
close(gcf);
end
