
% Particle Swarm Optimization Algorithm (PSO)
function [Best_score, Convergence_curve, Best_pos, time] = PSO(Positions, fobj, lb, ub, T_max)

[SearchAgents_no, dim] = size(Positions);

lb = lb .* ones(1, dim);
ub = ub .* ones(1, dim);

% PSO parameters
w = 0.7;       % Inertia weight
c1 = 1.5;      % Cognitive coefficient
c2 = 1.5;      % Social coefficient

% Velocity limits
vMax = 0.2 * (ub - lb);
vMin = -vMax;

% Initialize positions
Positions = initialization(SearchAgents_no, dim, ub, lb);

% Initialize velocities
Velocity = zeros(SearchAgents_no, dim);

% Initialize personal best
PBest_pos = Positions;
PBest_score = inf(SearchAgents_no, 1);

% Initialize global best
Best_pos = zeros(1, dim);
Best_score = inf;

% Convergence curve
Convergence_curve = zeros(1, T_max);

t = 0;

tic;

while t < T_max

    % Evaluate fitness
    for i = 1:SearchAgents_no

        % Boundary handling
        Positions(i,:) = max(Positions(i,:), lb);
        Positions(i,:) = min(Positions(i,:), ub);

        fitness = fobj(Positions(i,:));

        % Update personal best
        if fitness < PBest_score(i)
            PBest_score(i) = fitness;
            PBest_pos(i,:) = Positions(i,:);
        end

        % Update global best
        if fitness < Best_score
            Best_score = fitness;
            Best_pos = Positions(i,:);
        end

    end

    % Update particle positions and velocities
    for i = 1:SearchAgents_no

        r1 = rand(1, dim);
        r2 = rand(1, dim);

        % Velocity update
        Velocity(i,:) = w * Velocity(i,:) ...
            + c1 * r1 .* (PBest_pos(i,:) - Positions(i,:)) ...
            + c2 * r2 .* (Best_pos - Positions(i,:));

        % Velocity boundary control
        Velocity(i,:) = max(Velocity(i,:), vMin);
        Velocity(i,:) = min(Velocity(i,:), vMax);

        % Position update
        Positions(i,:) = Positions(i,:) + Velocity(i,:);

        % Position boundary control
        Positions(i,:) = max(Positions(i,:), lb);
        Positions(i,:) = min(Positions(i,:), ub);

    end

    t = t + 1;

    Convergence_curve(t) = Best_score;

end

time = toc;

end
