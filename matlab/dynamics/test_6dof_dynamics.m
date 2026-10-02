%% ARES 6-DOF Dynamics Test
%
% Day 6:
% Gravity and body-to-NED frame transformation

clear;
clc;


%% ARES project root

projectRoot = fileparts(fileparts(fileparts(mfilename('fullpath'))));

addpath(genpath(fullfile(projectRoot,'matlab')));


%% Load vehicle parameters

vehicle = ares_vehicle_parameters();


%% Initial state

x0 = ares_state_definition();


%% TEST 1
% DCM at zero attitude

C = ares_body_to_ned_dcm(0,0,0);

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES DAY 6 DYNAMICS TEST\n');
fprintf('============================================\n');

fprintf('\nTEST 1: DCM AT ZERO ATTITUDE\n');

disp(C);


%% TEST 2
% DCM orthogonality

orthogonality_error = norm(C*C' - eye(3));

fprintf('DCM orthogonality error = %.6e\n', ...
    orthogonality_error);


%% TEST 3
% Gravity

g_ned = ares_gravity();

fprintf('\nTEST 3: GRAVITY\n');

fprintf('North gravity = %.4f m/s^2\n', g_ned(1));
fprintf('East gravity  = %.4f m/s^2\n', g_ned(2));
fprintf('Down gravity  = %.4f m/s^2\n', g_ned(3));


%% TEST 4
% 6-DOF dynamics with gravity

dx0 = ares_6dof_rhs(x0,vehicle);

fprintf('\nTEST 4: 6-DOF DYNAMICS WITH GRAVITY\n');

fprintf('u_dot = %.4f m/s^2\n', dx0(4));
fprintf('v_dot = %.4f m/s^2\n', dx0(5));
fprintf('w_dot = %.4f m/s^2\n', dx0(6));


%% TEST 5
% Pitched vehicle

x_test = zeros(13,1);
x_test(13) = vehicle.mass.initial;

x_test(8) = deg2rad(30);

dx_test = ares_6dof_rhs(x_test,vehicle);

fprintf('\nTEST 5: 30 DEGREE PITCH\n');

fprintf('u_dot = %.4f m/s^2\n', dx_test(4));
fprintf('v_dot = %.4f m/s^2\n', dx_test(5));
fprintf('w_dot = %.4f m/s^2\n', dx_test(6));


%% TEST 6
% Body velocity transformation

V_body = [100;0;0];

C = ares_body_to_ned_dcm(0,deg2rad(30),0);

V_ned = C*V_body;

fprintf('\nTEST 6: BODY TO NED VELOCITY\n');

fprintf('North velocity = %.4f m/s\n', V_ned(1));
fprintf('East velocity  = %.4f m/s\n', V_ned(2));
fprintf('Down velocity  = %.4f m/s\n', V_ned(3));


%% Finish

fprintf('\n');
fprintf('============================================\n');
fprintf('DAY 6 TEST COMPLETE\n');
fprintf('============================================\n');