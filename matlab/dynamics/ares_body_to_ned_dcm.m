
function C_bn = ares_body_to_ned_dcm(quaternion)
% ARES_BODY_TO_NED_DCM
%
% Calculates the body-to-NED direction cosine matrix
% using a scalar-first Hamilton quaternion.
%
% Input:
%   quaternion : [q0; q1; q2; q3]
%
% Output:
%   C_bn       : Body-to-NED rotation matrix
%
% Frames:
%   Body = X forward, Y right, Z down
%   NED  = North, East, Down

%% Validate quaternion

if numel(quaternion) ~= 4
    error('Quaternion must contain exactly 4 components.');
end

quaternion = quaternion(:);

qNorm = norm(quaternion);

if qNorm < eps
    error('Quaternion magnitude must be non-zero.');
end

%% Normalize quaternion

quaternion = quaternion / qNorm;

q0 = quaternion(1);
q1 = quaternion(2);
q2 = quaternion(3);
q3 = quaternion(4);

%% Body-to-NED rotation matrix

C_bn = [
    1-2*(q2^2+q3^2), 2*(q1*q2-q0*q3), 2*(q1*q3+q0*q2);
    2*(q1*q2+q0*q3), 1-2*(q1^2+q3^2), 2*(q2*q3-q0*q1);
    2*(q1*q3-q0*q2), 2*(q2*q3+q0*q1), 1-2*(q1^2+q2^2)
    ];

end
