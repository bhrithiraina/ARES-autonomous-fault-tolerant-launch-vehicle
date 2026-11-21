function qConjugate = ares_quaternion_conjugate(q)

% ARES_QUATERNION_CONJUGATE
%
% Calculates the conjugate of a scalar-first quaternion.
% q = [q0; q1; q2; q3]

q = q(:);

if numel(q) ~= 4
    error('Quaternion must contain exactly 4 components.');
end

qConjugate = [
    q(1);
    -q(2:4)
    ];

end