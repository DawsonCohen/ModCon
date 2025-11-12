step_size = 0.001;

T = 67e-6;

Gf = 1; % rad / m
Dm = 1.245;
zeta_x = 0.9;
zeta_y = 0.9;
omega_x = 5655;
omega_y = 5184;
Gmx = 52.4e-3;
Gmy = 52.4e-3;
Ax = -2e-2;
Ay = -2e-2;

Vsupply = 10;

A = [
    -1/T Gf*Dm/T 0 0 0 0;
    0 0 1 0 0 0;
    0 -omega_x^2 -2*zeta_x*omega_x 0 Ax*omega_x^2 Ax*2*zeta_x*omega_x;
    0 0 0 -1/T Gf*Dm/T 0;
    0 0 0 0 0 1;
    0 Ax*omega_y^2 Ax*2*zeta_y*omega_y 0 -omega_y^2 -2*zeta_y*omega_y;
];
% A = [
%     -1/T 2*Gf*Dm/T 0 0 0 0;
%     0 0 1 0 0 0;
%     0 -omega_x^2 -2*zeta_x*omega_x 0 0 0;
%     0 0 0 -1/T 2*Gf*Dm/T 0;
%     0 0 0 0 0 1;
%     0 0 0 0 -omega_y^2 -2*zeta_y*omega_y;
% ];

% A = [
%     -1/T 2*Gfy*Dm/T 0 0 0 0;
%     0 0 1 0 0 0;
%     0 -omega_x^2 -2*zeta_x*omega_x 0 Ax*omega_x^2 Ax*2*zeta_x*omega_x;
%     0 0 0 -1/T 2*Gfy*Dm/T 0;
%     0 0 0 0 0 1;
%     0 Ay*omega_y^2 Ay*2*zeta_y*omega_y 0 -omega_y^2 -2*zeta_y*omega_y;
% ];

B = [
    0 0;
    0 0;
    Gmx*omega_x^2 0;
    0 0;
    0 0;
    0 Gmy*omega_y^2;
];

C = [
    1 0 0 0 0 0;
    0 0 0 1 0 0;
];

D = zeros(2);

% C = eye(6);
% D = zeros(6,2);

sys = ss(A,B,C,D);
% sysd = c2d(sys,step_size);
% A = sysd.A;
% B = sysd.B;
% C = sysd.C;
% D = sysd.D;

bode(sys)
bandwidth(sys)

save('bench_ABCD','A','B','C','D')