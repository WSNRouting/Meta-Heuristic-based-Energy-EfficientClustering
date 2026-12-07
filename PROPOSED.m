
% Adaptive Hybridized Marine Predators with Water Wave Optimization
% (AH-MPWWO)

function [Best_score, Convergence_curve, Best_pos, time] = PROPOSED(Positions, fobj, lb, ub, T_max)

[SearchAgents_no, dim] = size(Positions);

lb = lb .* ones(1, dim);
ub = ub .* ones(1, dim);

% MPA parameters
P = 0.5;
FADs = 0.2;

% WWO parameters
hMax = 6;
lambda = 0.01;

% Initialize positions
Positions = initialization(SearchAgents_no, dim, ub, lb);

% Initialize wave heights
Height = hMax * ones(SearchAgents_no, 1);

% Initialize fitness
Fitness = inf(SearchAgents_no, 1);

% Initialize best solution
Best_pos = zeros(1, dim);
Best_score = inf;

% Convergence curve
Convergence_curve = zeros(1, T_max);

tic;

for t = 1:T_max

    % Evaluate population
    for i = 1:SearchAgents_no

        Positions(i,:) = max(Positions(i,:), lb);
        Positions(i,:) = min(Positions(i,:), ub);

        Fitness(i) = fobj(Positions(i,:));

        if Fitness(i) < Best_score
            Best_score = Fitness(i);
            Best_pos = Positions(i,:);
        end

    end

    % Adaptive control parameters
    progress = t / T_max;

    CF = (1 - progress)^(2 * progress);

    w = 1 - progress;

    alpha = 0.5 * (1 - progress) + 0.05;

    % Elite matrix
    Elite = repmat(Best_pos, SearchAgents_no, 1);

    % Brownian and Levy motions
    RB = randn(SearchAgents_no, dim);
    RL = 0.05 * levy(dim, SearchAgents_no, 1.5);

    % MPA exploration and exploitation
    for i = 1:SearchAgents_no

        if progress < 1/3

            % Brownian movement
            Stepsize = RB(i,:) .* ...
                (Elite(i,:) - RB(i,:) .* Positions(i,:));

            Positions(i,:) = Positions(i,:) + ...
                P * rand(1,dim) .* Stepsize;

        elseif progress < 2/3

            if i <= SearchAgents_no/2

                % Levy movement
                Stepsize = RL(i,:) .* ...
                    (Elite(i,:) - RL(i,:) .* Positions(i,:));

                Positions(i,:) = Positions(i,:) + ...
                    P * rand(1,dim) .* Stepsize;

            else

                % Brownian exploitation
                Stepsize = RB(i,:) .* ...
                    (RB(i,:) .* Elite(i,:) - Positions(i,:));

                Positions(i,:) = Elite(i,:) + ...
                    P * CF .* Stepsize;

            end

        else

            % Final exploitation phase
            Stepsize = RL(i,:) .* ...
                (RL(i,:) .* Elite(i,:) - Positions(i,:));

            Positions(i,:) = Elite(i,:) + ...
                P * CF .* Stepsize;

        end

    end

    % Water Wave Optimization
    for i = 1:SearchAgents_no

        % Wave propagation
        newPos = Positions(i,:);

        for j = 1:dim

            newPos(j) = Positions(i,j) + ...
                (2*rand()-1) * lambda * (ub(j)-lb(j));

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

            % Wave height reduction
            Height(i) = Height(i) - 1;

            % Wave refraction
            if Height(i) <= 0

                Positions(i,:) = Best_pos + ...
                    alpha * randn(1,dim) .* (ub-lb);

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

    % Adaptive wavelength update
    lambda = lambda * (1 - 0.5 * progress);

    % FADs effect
    if rand < FADs

        U = rand(SearchAgents_no, dim) < FADs;

        Positions = Positions + ...
            w * (repmat(lb, SearchAgents_no, 1) + ...
            rand(SearchAgents_no, dim) .* ...
            repmat(ub-lb, SearchAgents_no, 1)) .* U;

    else

        idx1 = randperm(SearchAgents_no);
        idx2 = randperm(SearchAgents_no);

        Positions = Positions + ...
            FADs * (1-rand()) .* ...
            (Positions(idx1,:) - Positions(idx2,:));

    end

    % Boundary control
    Positions = max(Positions, repmat(lb, SearchAgents_no, 1));
    Positions = min(Positions, repmat(ub, SearchAgents_no, 1));

    % Update convergence curve
    Convergence_curve(t) = Best_score;

end

time = toc;

end

% Levy Flight Function
function L = levy(d, n, beta)

num = gamma(1+beta) * sin(pi*beta/2);

den = gamma((1+beta)/2) * beta * ...
    2^((beta-1)/2);

sigma = (num/den)^(1/beta);

u = randn(n,d) * sigma;
v = randn(n,d);

L = u ./ (abs(v).^(1/beta));

end
