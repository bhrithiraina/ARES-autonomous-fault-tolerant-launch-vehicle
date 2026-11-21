function q = ares_quaternion_multiply(q1, q2)

% ARES_QUATERNION_MULTIPLY
%
% Hamilton quaternion multiplication.
% Scalar-first convention:
% q = [q0; q1; q2; q3]

q1 = q1(:);
q2 = q2(:);

q = [
    q1(1)*q2(1) - dot(q1(2:4),q2(2:4));

    q1(1)*q2(2:4) + ...
    q2(1)*q1(2:4) + ...
    cross(q1(2:4),q2(2:4))
    ];

end