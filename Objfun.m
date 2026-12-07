function [fit] = Objfun(soln)
    % Objective Function for Multi-Metric Minimization
    % Globals: param, bestsol
    global param bestsol
    for j = 1:size(soln,1)
        param.pilot_Power = bestsol(1);
        % Generate a decomposed signal from current solution (simulation)
        % Replace with your actual system or DL model output
        signal_decomposed = soln(j,:) .* rand(1, size(soln,2)); 
        DL_output = 0.9 * signal_decomposed + 0.1 * randn(size(signal_decomposed));

        SNR = [5,10,15,20,25];      % Example SNR levels
        Power = 1;                   % Transmission power
        B_max = 1;                   % Normalized bandwidth

        capacity = B_max * log(1 + abs(signal_decomposed));
        sum_rate = sum(log(1 + SNR .* Power));

        % 1. Power Consumption
        Power_Consumption = mean(abs(signal_decomposed).^2, 'all');

        % 2. Utility Payments (energy-based cost)
        Energy_Price = 0.1;
        Utility_Payments = Energy_Price * Power_Consumption;

        % 3. Time-of-Use (TOU) Pricing
        TOU_Factors = [1.0, 1.5, 0.8];  % Morning / Peak / Night
        time_slot = mod(j,3) + 1;
        TOU_Pricing = Utility_Payments * TOU_Factors(time_slot);

        % 4. PADR (Power Allocation Deviation Ratio)
        PADR = abs(param.pilot_Power - mean(SNR)) / mean(SNR);

        % 5. Cost (inverse throughput efficiency)
        Cost = mean(1 ./ (1 + capacity), 'all');

        % 6. Discomfort (signal mismatch)
        Discomfort = mean(abs(signal_decomposed - DL_output), 'all');

        % 7. Energy Consumption (based on power usage)
        Energy_Consumption = Power_Consumption * 0.001;  % assume 1ms

        % 8. Residual Energy (remaining storage)
        Initial_Energy = 1;
        Residual_Energy = max(Initial_Energy - Energy_Consumption, 0);
        
        % Fitness = Cost + PADR + Discomfort + Utility + Power + TOU + Energy - Residual
        fit(j) = Cost + PADR + Discomfort;
    end
end
