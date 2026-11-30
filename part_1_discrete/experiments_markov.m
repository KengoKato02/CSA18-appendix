% PART 1 — DISCRETE MARKOV CHAIN
% Builds a transition matrix and explores its long-run behaviour.
% Includes matrix powers and a stationary-distribution calculation.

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
P_chapman_10 = P_val^10

[ V, D ] = eig(P_val);
V
D

pi = V( :, 1 );
pi_normalized = pi / sum( pi ) % Just normalize

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Use the left side for representing the steady state
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 
% [ V_left, D_left ] = eig(P_val');
% V_left
% D_left
% 
% pi = V_left( :, 1 );
% pi_normalized = pi / sum( pi ) % Just normalize

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Convergence Analysis
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Attempt over increasing powers to see convergence
P_2 = P_val * P_val;     % P^2
P_4 = P_2 * P_2;         % P^4
P_8 = P_4 * P_4;         % P^8
P_16 = P_8 * P_8;        % P^16
P_32 = P_16 * P_16;      % P^32
P_64 = P_32 * P_32;      % P^64
P_128 = P_64 * P_64;     % P^128
