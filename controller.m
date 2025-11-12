load bench_ABCD.mat

Q = diag([1 0 .1 1 0 .1])*4e5;
R = eye(2);

Klqr = lqr(A,B,Q,R);