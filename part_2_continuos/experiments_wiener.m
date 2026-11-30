% PART 2 — WIENER PROCESS EXPERIMENTS
% Simulates and plots repeated sample paths over time.
% Each path is built from right, stationary, and left steps.

% @brief Experiments Document for my Final Assignment
% @author KATO Kengo
% @date 2026-11-29

p = 0.6;   % Move right
r = 0.3;   % Stay the same
q = 0.1;   % Move left

M = 100;   % Simulation runs
N = 100;   % Time-steps

figure;
hold on;

% Begin the simulation for this run
for i = 1:M 
    position = zeros(1, N + 1);  % Starting position = 0
    
    % Loop over each step time-step
    for t = 1:N 
        random_variable = rand(); % Define random variable [0, 1]

        if random_variable <= p
            step = 1;       % Move right
        elseif random_variable <= p + r
            step = 0;       % Stay in same place
        else
            step = -1;      % Move left
        end

        position(t + 1) = position(t) + step; % Update position from outcome
    end

    plot(0:N, position); % Plot this simulation as line
end

xlabel('Time step');
ylabel('Position');
title('100 random walks, 100 time steps each');
xlim([0 N]);
hold off;
