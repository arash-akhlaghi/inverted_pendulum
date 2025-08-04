clc;clear;close all;
%%
% Part 1: Define the system parameters and matrices
ms = 0.91;           % Mass of the system (kg)
mp = 0.06;           % Mass of pendulum (kg)
l = 0.2;             % Length of the pendulum (m)
Ap = 1.8e-4;         % Area (m^2)
V0 = 9e-5;           % Initial volume (m^3)
pS = 10;             % Pressure (N/m^2)
p0 = 1;              % Initial pressure (N/m^2)
Kp = 3.9e-6;         % Pressure coefficient (N/m^2)
K0 = 62.1;           % Constant (N/m)
w = 28;              % Natural frequency (rad/s)
zita = 0.68;         % Damping ratio
Td = 37;             % Torque constant (N·m)
FS = 31.2;           % Static friction force (N)
FC = 14.5;           % Coulomb friction force (N)
b = 26;              % Friction coefficient (N·s/m)
g = 9.8;             % Gravitational acceleration (m/s^2)

% State-space matrices
A = [0 1 0 0 0 0; 
    0 (-4*b/(4*ms+mp)) (-3*mp*g)/(4*ms+mp) 0 4/(4*ms+mp) 4*Td/(4*ms+mp);
    0 0 0 1 0 0;
    0 (3*b/(l*(4*ms+mp))) (3*g*(ms+mp)/(l*(4*ms+mp))) 0 (-3/(l*(4*ms+mp))) 0;
    0 0 0 0 0 1;
    0 0 0 0 (-(w)^2) (-2*zita*w)];

B = [0 0 0 0 0 K0*w^2]';

C = [1 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 1 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 1 0;
     0 0 0 0 0 0];

D = zeros(size(C,1), size(B,2));  % Zero D matrix

%%
% Part 2: Transfer function representation
% Convert state-space to transfer function
[num, den] = ss2tf(A, B, C, D);

% Select one output (e.g., first output)
output_index1 = 1;  % Index of the desired output
G1 = tf(num(output_index1, :), den);
G1

output_index2 = 2;  % Index of the desired output
G2 = tf(num(output_index2, :), den);
G2

output_index3 = 3;  % Index of the desired output
G3 = tf(num(output_index3, :), den);
G3

output_index4 = 4;  % Index of the desired output
G4 = tf(num(output_index4, :), den);
G4

output_index5 = 5;  % Index of the desired output
G5 = tf(num(output_index5, :), den);
G5

output_index6 = 6;  % Index of the desired output
G6 = tf(num(output_index6, :), den);
G6

%%

%G1
% zero(G1)
% pole(G1)
figure(1)
pzmap(G1)

%G3
% zero(G3)
% pole(G3)
figure(2)
pzmap(G3)

%G5
% zero(G5)
% pole(G5)
figure(3)
pzmap(G5)

%% align value 

eigenvalues = eig(A);

%KOMAK!

%% pole and zero cancelation
s = tf('s');
simpG1 = (s+28.1746)*(s^2 + 38.08*s +783.99839)*G1;


simpG3 = (s+28.1746)*(s^2 + 38.08*s +783.99839)*G3;
%simpG5 = (s^2 + 38.08*s +783.99839)*G5;

%G1
% zero(simpG1)
% pole(simpG1)
figure(1)
title('G1');
pzmap(simpG1)

%G3
% zero(simpG3)
% pole(simpG3)
figure(2)
title('G3');
pzmap(simpG3)

%G5
% zero(simpG5)
% pole(simpG5)
%figure(3)
%pzmap(simpG5)

%%
closeloopG1 = G1/(G1+1)
simpH1 = feedback(simpG1,1)
figure;
subplot(2,1,1);
step(closeloopG1)
subplot(2,1,2);
step(simpH1)
%%
closeloopG3 = G3/(G3+1)
simpH3 = feedback(simpG3,1)

figure;
subplot(2,1,1);
step(closeloopG3)
subplot(2,1,2);
step(simpH3)
%%
closeloopG5 = feedback(G5,1)

figure;
step(closeloopG5)

%% Bode 
% Plot the Bode plot for the selected output
figure;
bode(G1);
title(['Bode Plot for Output ', num2str(output_index1)]);
grid on;

figure;
bode(G3);
title(['Bode Plot for Output ', num2str(output_index3)]);
grid on;

figure;
bode(G5);
title(['Bode Plot for Output ', num2str(output_index5)]);
grid on;

%% Nyquist 
% Plot the Nyquist plot for the selected output
figure;
nyquist(G1);
title(['Nyquist Plot for Output ', num2str(output_index3)]);
grid on;

figure;
nyquist(G3);
title(['Nyquist Plot for Output ', num2str(output_index3)]);
grid on;

figure;
nyquist(G5);
title(['Nyquist Plot for Output ', num2str(output_index5)]);
grid on;


%% root locus
% Plot the Root Locus plot for the selected output
figure;
rlocus(G1);
title(['Root Locus Plot for Output ', num2str(output_index1)]);

figure;
rlocus(G3);
title(['Root Locus Plot for Output ', num2str(output_index3)]);

figure;
rlocus(G5);
title(['Root Locus Plot for Output ', num2str(output_index5)]);
%% 11 & 12
Kp =0.0015776;
Ki =0.006903;
Kd =9.069e-05;
c11 = pid(Kp,Ki,Kd);
G321 = G3 * c11;

figure(1);
subplot(3,1,1);
rlocus(G321); %open-loop
subplot(3,1,2);
H32 = feedback(G321,1); %close-loop
step(H32) 
subplot(3,1,3);
rlocus(H32); %close-loop
%% 12
figure(3);
subplot(2,1,1);
pzmap(G321);
subplot(2,1,2);
nyquist(G321);

figure(2);
bode(G321);
title(['Bode Plot for Output ', num2str(output_index1)]);
grid on;
%% 13
Kp =0.0018565;
Ki =0.012494;
Kd =6.8963e-05;
c13 = pid(Kp,Ki,Kd);
G323 = G3 * c13;

figure(1);
subplot(3,1,1);
rlocus(G323);
subplot(3,1,2);
H32 = feedback(G323,1);
step(H32)
subplot(3,1,3);
rlocus(H32);


