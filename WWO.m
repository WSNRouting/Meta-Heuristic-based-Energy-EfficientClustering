
% Water Wave Optimization Algorithm (WWO)
function [Best_score, Convergence_curve, Best_pos, time] = WWO(Positions, fobj, lb, ub, T_max)

[SearchAgents_no, dim] = size(Positions);

lb = lb .* ones(1, dim);
ub = ub .* ones(1, dim);

% WWO parameters
hMax = 6;
alpha = 0.001;
beta = 0.001;

% Initialize positions
Positions = initialization(SearchAgents_no, dim, ub, lb);

% Initialize wave heights
Height = hMax * ones(SearchAgents_no, 1);

% Initialize fitness values
Fitness = inf(SearchAgents_no, 1);

% Initialize global best
Best_pos = zeros(1, dim);
Best_score = inf;

% Convergence curve
Convergence_curve = zeros(1, T_max);

tic;

for t = 1:T_max

    % Evaluate fitness
    for i = 1:SearchAgents_no

        Positions(i,:) = max(Positions(i,:), lb);
        Positions(i,:) = min(Positions(i,:), ub);

        Fitness(i) = fobj(Positions(i,:));

        if Fitness(i) < Best_score
            Best_score = Fitness(i);
            Best_pos = Positions(i,:);
        end

    end

    % Wave propagation
    for i = 1:SearchAgents_no

        newPos = Positions(i,:);

        % Propagation
        for j = 1:dim

            newPos(j) = Positions(i,j) ...
                + (2*rand()-1) * alpha * (ub(j)-lb(j));

        end

        newPos = max(newPos, lb);
        newPos = min(newPos, ub);

        newFitness = fobj(newPos);

        if newFitness < Fitness(i)

            Positions(i,:) = newPos;
            Fitness(i) = newFitness;

            if newFitness < Best_score
                Best_score = newFitness;
                Best_pos = newPos;
            end

        else

            Height(i) = Height(i) - 1;

            % Refraction
            if Height(i) == 0

                Positions(i,:) = Best_pos ...
                    + randn(1,dim) .* (ub-lb) .* beta;

                Positions(i,:) = max(Positions(i,:), lb);
                Positions(i,:) = min(Positions(i,:), ub);

                Fitness(i) = fobj(Positions(i,:));

                Height(i) = hMax;

                if Fitness(i) < Best_score
                    Best_score = Fitness(i);
                    Best_pos = Positions(i,:);
                end

            end

        end

    end

    % Update wavelength
    alpha = alpha * 0.99;

    % Update convergence curve
    Convergence_curve(t) = Best_score;

end

time = toc;

end
