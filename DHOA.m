
% Deer Hunting Optimization Algorithm (DHOA)
function [Best_score, Convergence_curve, Best_pos, time] = DHOA(Positions, fobj, lb, ub, T_max)

[SearchAgents_no, dim] = size(Positions);

lb = lb .* ones(1, dim);
ub = ub .* ones(1, dim);

% Initialize positions
Positions = initialization(SearchAgents_no, dim, ub, lb);

% Initialize best solution
Best_pos = zeros(1, dim);
Best_score = inf;

% Initialize convergence curve
Convergence_curve = zeros(1, T_max);

% DHOA parameters
w = 0.7;
alpha = 0.5;
beta = 0.5;

t = 0;

tic;

while t < T_max

    % Evaluate fitness
    for i = 1:SearchAgents_no

        % Boundary handling
        Positions(i,:) = max(Positions(i,:), lb);
        Positions(i,:) = min(Positions(i,:), ub);

        fitness = fobj(Positions(i,:));

        % Update best deer
        if fitness < Best_score
            Best_score = fitness;
            Best_pos = Positions(i,:);
        end

    end

    % Update deer positions
    for i = 1:SearchAgents_no

        r1 = rand(1, dim);
        r2 = rand(1, dim);
        r3 = rand(1, dim);

        % Deer movement
        direction = Best_pos - Positions(i,:);

        % Hunting and escape behavior
        if rand < 0.5

            Positions(i,:) = Positions(i,:) ...
                + alpha .* r1 .* direction ...
                + beta .* r2 .* (ub - lb) .* (2*r3 - 1);

        else

            Positions(i,:) = Positions(i,:) ...
                + w .* rand(1, dim) .* direction ...
                - beta .* r2 .* (Positions(i,:) - Best_pos);

        end

        % Boundary control
        Positions(i,:) = max(Positions(i,:), lb);
        Positions(i,:) = min(Positions(i,:), ub);

    end

    % Update iteration
    t = t + 1;

    Convergence_curve(t) = Best_score;

end

time = toc;

end
