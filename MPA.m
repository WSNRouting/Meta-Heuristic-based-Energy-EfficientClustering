
% Marine Predators Algorithm (MPA)
function [Best_score, Convergence_curve, Best_pos, time] = MPA(Positions, fobj, lb, ub, T_max)

[SearchAgents_no, dim] = size(Positions);

lb = lb .* ones(1, dim);
ub = ub .* ones(1, dim);

% Initialize positions
Positions = initialization(SearchAgents_no, dim, ub, lb);

% Initialize best solution
Best_pos = zeros(1, dim);
Best_score = inf;

% Convergence curve
Convergence_curve = zeros(1, T_max);

% MPA parameters
P = 0.5;
FADs = 0.2;
CF = 0.2;

% Elite matrix
Elite = zeros(SearchAgents_no, dim);

t = 0;

tic;

while t < T_max

    % Evaluate fitness
    for i = 1:SearchAgents_no

        % Boundary handling
        Positions(i,:) = max(Positions(i,:), lb);
        Positions(i,:) = min(Positions(i,:), ub);

        fitness = fobj(Positions(i,:));

        % Update best solution
        if fitness < Best_score
            Best_score = fitness;
            Best_pos = Positions(i,:);
        end

    end

    % Construct elite matrix
    Elite = repmat(Best_pos, SearchAgents_no, 1);

    % Time-dependent parameter
    CF = (1 - t/T_max)^(2*t/T_max);

    % Brownian and Levy motions
    RB = randn(SearchAgents_no, dim);
    RL = 0.05 * levy(dim, SearchAgents_no, 1.5);

    % Update positions
    for i = 1:SearchAgents_no

        if t < T_max/3

            % Phase 1: High velocity ratio
            R = rand(1, dim);

            Stepsize = RB(i,:) .* (Elite(i,:) - RB(i,:) .* Positions(i,:));

            Positions(i,:) = Positions(i,:) + P .* R .* Stepsize;

        elseif t < 2*T_max/3

            % Phase 2: Unit velocity ratio
            if i <= SearchAgents_no/2

                Stepsize = RL(i,:) .* (Elite(i,:) - RL(i,:) .* Positions(i,:));

                Positions(i,:) = Positions(i,:) + P .* rand(1, dim) .* Stepsize;

            else

                Stepsize = RB(i,:) .* (RB(i,:) .* Elite(i,:) - Positions(i,:));

                Positions(i,:) = Elite(i,:) + P .* CF .* Stepsize;

            end

        else

            % Phase 3: Low velocity ratio
            Stepsize = RL(i,:) .* (RL(i,:) .* Elite(i,:) - Positions(i,:));

            Positions(i,:) = Elite(i,:) + P .* CF .* Stepsize;

        end

    end

    % Apply FADs effect
    if rand < FADs

        U = rand(SearchAgents_no, dim) < FADs;

        Positions = Positions + CF .* ...
            (repmat(lb, SearchAgents_no, 1) + rand(SearchAgents_no, dim) .* ...
            (repmat(ub-lb, SearchAgents_no, 1))) .* U;

    else

        r = rand();

        Positions = Positions + ...
            (FADs * (1-r) + r) .* ...
            (Positions(randperm(SearchAgents_no),:) - Positions(randperm(SearchAgents_no),:));

    end

    % Boundary control
    Positions = max(Positions, repmat(lb, SearchAgents_no, 1));
    Positions = min(Positions, repmat(ub, SearchAgents_no, 1));

    % Update iteration
    t = t + 1;

    Convergence_curve(t) = Best_score;

end

time = toc;

end

% Levy flight function
function L = levy(d, n, beta)

num = gamma(1+beta) * sin(pi*beta/2);
den = gamma((1+beta)/2) * beta * 2^((beta-1)/2);

sigma = (num/den)^(1/beta);

u = randn(n,d) * sigma;
v = randn(n,d);

L = u ./ (abs(v).^(1/beta));

end
