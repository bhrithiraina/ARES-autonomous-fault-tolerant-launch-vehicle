
%% ARES QUATERNION-BASED 6-DOF DYNAMICS TEST

clear;
clc;

%% Project setup

projectRoot = fileparts(fileparts(fileparts(mfilename('fullpath'))));
addpath(genpath(fullfile(projectRoot,'matlab')));

vehicle = ares_vehicle_parameters();

fprintf('\n============================================\n');
fprintf('ARES QUATERNION 6-DOF TEST\n');
fprintf('============================================\n');

%% TEST 1: Identity quaternion

q_identity = [1; 0; 0; 0];

C = ares_body_to_ned_dcm(q_identity);

fprintf('\nTEST 1: IDENTITY QUATERNION\n');
disp(C);

fprintf('Identity error = %.6e\n', ...
    norm(C-eye(3)));

%% TEST 2: Vertical launch orientation

x0 = ares_state_definition();

q0 = x0(7:10);
C_vertical = ares_body_to_ned_dcm(q0);

fprintf('\nTEST 2: VERTICAL LAUNCH ORIENTATION\n');

fprintf('Quaternion norm = %.8f\n', norm(q0));
fprintf('Orthogonality error = %.6e\n', ...
    norm(C_vertical*C_vertical' - eye(3)));
fprintf('Determinant = %.6f\n', det(C_vertical));

disp('Body X-axis in NED:');
disp(C_vertical(:,1));

%% TEST 3: Gravity in vertical body frame

dx0 = ares_6dof_rhs(x0,vehicle);

fprintf('\nTEST 3: VERTICAL GRAVITY\n');

fprintf('u_dot = %.4f m/s^2\n', dx0(4));
fprintf('v_dot = %.4f m/s^2\n', dx0(5));
fprintf('w_dot = %.4f m/s^2\n', dx0(6));

%% TEST 4: 30-degree pitch orientation

x_test = zeros(14,1);

x_test(7:10) = [
    cos(deg2rad(15));
    0;
    sin(deg2rad(15));
    0
];

x_test(14) = vehicle.mass.initial;

dx_test = ares_6dof_rhs(x_test,vehicle);

fprintf('\nTEST 4: 30-DEGREE PITCH\n');

fprintf('u_dot = %.4f m/s^2\n', dx_test(4));
fprintf('v_dot = %.4f m/s^2\n', dx_test(5));
fprintf('w_dot = %.4f m/s^2\n', dx_test(6));

%% TEST 5: Body-to-NED velocity transformation

V_body = [100; 0; 0];

q_30 = [
    cos(deg2rad(15));
    0;
    sin(deg2rad(15));
    0
];

C_30 = ares_body_to_ned_dcm(q_30);

V_ned = C_30 * V_body;

fprintf('\nTEST 5: BODY TO NED VELOCITY\n');

fprintf('North velocity = %.4f m/s\n', V_ned(1));
fprintf('East velocity  = %.4f m/s\n', V_ned(2));
fprintf('Down velocity  = %.4f m/s\n', V_ned(3));

%% TEST 6: State derivative dimensions

dx = ares_6dof_rhs(x0,vehicle,1.0);

fprintf('\nTEST 6: STATE DIMENSIONS\n');

fprintf('State count = %d\n', length(x0));
fprintf('Derivative count = %d\n', length(dx));

%% Finish

fprintf('\n============================================\n');
fprintf('QUATERNION 6-DOF TEST COMPLETE\n');
fprintf('============================================\n');
