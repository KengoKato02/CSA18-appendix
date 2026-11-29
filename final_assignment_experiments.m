% @brief Experiments Document for my Final Assignment
% @author KATO Kengo
% @date 2026-10-16

% Probability matrix
syms p q r 
P_sym = [
    [ 0, 1, 0, 0, 0 ];
    [ q, r, p, 0, 0 ];
    [ 0, q, r, p, 0 ];
    [ 0, 0, q, r, p ];
    [ 0, 0, 0, 1, 0 ];
    ];

P_val = eval( subs( P_sym, [ q, r, p ], [ 0.1, 0.3, 0.6 ] ) );

% First find for 10 steps Chapman -> P^10
P_10 = P_val^10

% Attempt over increasing values to find convergence
P_2 = P_val * P_val;
P_4 = P_2 * P_2;
P_16 = P_4 * P_4;
P_32 = P_16 * P_16;
P_64 = P_32 * P_32;
P_128 = P_64 * P_64;


[ eigenvector_matrix, diagonal_eigenvalues ] = eig( P_val );
eigenvector_matrix
diagonal_eigenvalues

pi = eigenvector_matrix( :, 1 );
pi_normalized = pi / sum( pi ) % Just normalize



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