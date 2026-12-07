function [] = Conv_PlotResults()

load Fitness

No_of_Nodes = [50, 100, 150, 200, 250];

for n = 1 : 5
    for j = 1 : 5 % For all algorithms
        Value = Fit{1, n};
        val(j, :) = statistical_Analysis(Value(j, :));
    end

    disp('Statistical Analysis :')
    fprintf('Number of Hours : %d\n ', No_of_Nodes(n));
    ln = {'BEST', 'WORST', 'MEAN', 'MEDIAN', 'STANDARD DEVIATION'};
    T = table(val(1, :)', val(2, :)', val(3, :)', val(4, :)', val(5, :)', 'Rownames', ln);
    T.Properties.VariableNames = {'PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO'};
    disp(T)

    Value = Fit{1, n};
    figure,
    plot(Value(1, :), '-d', 'Color', [0.3010 0.7450 0.9330], 'LineWidth', 2, 'MarkerIndices', 1:10:length(Value(1, :)))
    hold on;
    plot(Value(2, :), '-d', 'Color', [1 0 0], 'LineWidth', 2, 'MarkerIndices', 1:10:length(Value(2, :)))
    plot(Value(3, :), '-d', 'Color', [0.4660 0.6740 0.1880], 'LineWidth', 2, 'MarkerIndices', 1:10:length(Value(3, :)))
    plot(Value(4, :), '-d', 'Color', [0.9290 0.6940 0.1250], 'LineWidth', 2, 'MarkerIndices', 1:10:length(Value(4, :)))
    plot(Value(5, :), '-d', 'Color', 'k', 'LineWidth', 2, 'MarkerIndices', 1:10:length(Value(5, :)))

    set(gca, 'fontsize', 20);
    xlabel('No. of Iterations', 'fontsize', 16);
    ylabel('Cost Function', 'fontsize', 16);
    h = legend('PSO', 'DHOA', 'MPA', 'WWO', 'AH-MPWWO');
    set(h, 'fontsize', 12, 'Location', 'Best')

    print('-dtiff', '-r300', ['.\Results\', 'Convergence-Hours', num2str(n)])
end

end





function[a] = statistical_Analysis(val)
a(1) = min(val);
a(2) = max(val);
a(3) = mean(val);
a(4) = median(val);
a(5) = std(val);
end