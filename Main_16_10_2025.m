function [] = Main_16_10_2025()
clc;
clear all;
close all;

%% Initialization
an = 0;
if an == 1
    Param.G = [20, 25, 30, 35, 40]; % GenerationCost($/MWh)
    Param.L = [100, 200, 300, 400, 500]; % Load Demand (MW)
    Param.P = [50, 100, 150, 200, 250]; % Power Flow (MW)
    Param.V = [110, 132, 220, 400]; % Voltage Level (kV)
    Param.T = [1, 2, 3, 4, 5]; % Transmission Losses (%)
    Param.GO = [50, 100, 150, 200, 250, 300];  % Generator Output (MW)    
    Param.F = [0.001, 7.0, 100];  % Fuel Cost Coefficients [a b c] (Quadratic Cost Function: aP² + bP + c)      
    Param.EconomicDispatch = [80, 150, 220, 300]; % Economic Dispatch (MW)        
    Param.SchedulingInterval = [0.5, 1, 2]; % Scheduling Time Interval (hours)        
    Param.RenewableIntegration = [10, 20, 30, 40, 50]; % Renewable Integration (% of total generation)
    Param.GridConstraints = [100, 500]; % Grid Constraints (MW limits)
    Param.SystemReliability = [0.95, 0.97, 0.99]; % System Reliability (probability or %)
    Param.ActivePowerGen = [100, 200, 300, 400]; % Active Power Generation (MW)    
    Param.ReactivePowerGen = [20, 40, 60, 80, 100]; % Reactive Power Generation (MVAR)        
    Param.BusVoltageMag = [0.95, 1.00, 1.05]; % Bus Voltage Magnitude (p.u.)         
    Param.VoltageAngle = [-30, -15, 0, 15, 30]; % Voltage Angle (degrees)
    Param.LineImpedance = [0.01, 0.02, 0.03, 0.05]; % Transmission Line Impedance (p.u.)
    Param.LinePowerLimit = [100, 200, 300]; % Line Power Flow Limit (MW)    
    Param.GenCapacity = [50, 300]; % Generator Capacity Limits [Pmin Pmax] (MW)
    Param.VoltageLimits = [0.95, 1.05]; % Voltage Limits [Vmin Vmax] (p.u.)    
    Param.Lambda = [0.01, 0.05, 0.1]; % Lagrange Multipliers (for constraints)
    Param.RenewableForecast = [20, 50, 80, 120];  % Renewable Generation Forecast (MW)
    Param.MarketPrice = [30, 40, 50, 60]; % Market Price / Tariff ($/MWh)
    Param.NV = [50, 100, 150, 200, 250];               % Node voltages 
    Param.NE = {2, 3; 5, 7; 8, 2; 3, 9; 6, 6};         % Node connections
    Param.ND = [0, 4, 5, 0, 0; 4, 0, 0, 6, 0; ...
               5, 0, 0, 3, 7; 0, 6, 3, 0, 2; ...
               0, 0, 7, 2, 0];                        % Distance matrix   
    save Param Param
end
%% Optimization for Power Flow
an = 0;
if an == 1
    load Param
    Nodes = [5, 10, 15, 20, 25];
    for a = 1:5     % Number of Nodes
        Npop = 10;   % Population size
        Ch_len = Param.NV;   % No the connections
        xmin = 1.*ones(Npop,Ch_len);    % Minimum bound
        xmax = Nodes(a).*ones(Npop,Ch_len);    % Maximum bound
        initsol = xmin + (xmax-xmin).*rand(Npop,Ch_len);     % Initial Solution
        fname = 'Objfun';          % Function name(calling objective fuction)
        itermax = 100;
        
        %  Algorithms
        disp('PSO')
        [bestfit,fitness,bestsol,time] = PSO(initsol,fname,xmin,xmax,itermax);
        Pso(a).bf = bestfit; Pso(a).fit = fitness; Pso(a).bs = bestsol; Pso(a).ct = time;
        save Pso Pso
        
        disp('DHOA')
        [bestfit,fitness,bestsol,time] = DHOA(initsol,fname,xmin,xmax,itermax);
        Dhoa(a).bf = bestfit; Dhoa(a).fit = fitness; Dhoa(a).bs = bestsol; Dhoa(a).ct = time;
        save Dhoa Dhoa
        
        disp('MPA')
        [bestfit,fitness,bestsol,time] = MPA(initsol,fname,xmin,xmax,itermax);
        Mpa(a).bf = bestfit; Mpa(a).fit = fitness; Mpa(a).bs = bestsol; Mpa(a).ct = time;
        save Mpa Mpa
        
        disp('WWO')
        [bestfit,fitness,bestsol,time] = WWO(initsol,fname,xmin,xmax,itermax);
        Wwo(a).bf = bestfit; Wwo(a).fit = fitness; Wwo(a).bs = bestsol; Wwo(a).ct = time;
        save Wwo Wwo
        
        disp('PROPOSED')
        [bestfit,fitness,bestsol,time] = PROPOSED(initsol,fname,xmin,xmax,itermax);
        Prop(a).bf = bestfit; Prop(a).fit = fitness; Prop(a).bs = bestsol; Prop(a).ct = time;
        save Prop Prop
    end
end

plot_Results()
end
