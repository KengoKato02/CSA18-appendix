% @brief Experiments Document for my Final Assignment
% @author KATO Kengo
% @date 2026-10-16

% Probability matrix
syms p q r 
P_sym = [
    [ 1-p, p, 0, 0, 0 ];
    [ q, 1-p, p, 0, 0 ];
    [ 0, q, r, p, 0 ];
    [ 0, 0, q, r, p ];
    [ 0, 0, 0, q, 1-q ];
    ];

P_val = eval( subs( P_sym, [ p, q, r ], [ 0.6, 0.1, 0.3 ] ) );

[ V, D ] = eig( P_val );
D
V
% V( :, 4 )
% Normalized eigenvector for convergence state
v = V( :, 5 ) / sum( V( :, 5 ) )

