%% ARES 6-DOF Dynamics Test

clear;
clc;

%% Load vehicle

vehicle = ares_vehicle_parameters();


%% Initial state

x0 = ares_state_definition();


%% Test 1: Zero state

dx0 = ares_6dof_rhs(x0, vehicle);

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES 6-DOF DYNAMICS TEST\n');
fprintf('============================================\n');

fprintf('\nTest 1: Zero state\n');

fprintf('Maximum state derivative = %.6e\n', ...
    max(abs(dx0)));


%% Test 2: Forward velocity

x_test = zeros(12,1);

x_test(4) = 10;

dx_test = ares_6dof_rhs(x_test, vehicle);

fprintf('\nTest 2: Forward velocity\n');

fprintf('Forward velocity = %.2f m/s\n', ...
    x_test(4));

fprintf('Position rate = %.2f m/s\n', ...
    dx_test(1));


%% Test 3: Roll rate

x_test = zeros(12,1);

x_test(10) = 0.1;

dx_test = ares_6dof_rhs(x_test, vehicle);

fprintf('\nTest 3: Roll rate\n');

fprintf('Roll rate = %.3f rad/s\n', ...
    x_test(10));

fprintf('Roll angle rate = %.3f rad/s\n', ...
    dx_test(7));


%% Complete

fprintf('\n');
fprintf('============================================\n');
fprintf('6-DOF TEST COMPLETE\n');
fprintf('========s====================================\n');