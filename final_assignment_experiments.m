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
P_pow = P_val^10

[ V, D ] = eig( P_val );
D
V
% V( :, 4 )
% Normalized eigenvector for convergence state
v = V( :, 5 ) / sum( V( :, 5 ) )

