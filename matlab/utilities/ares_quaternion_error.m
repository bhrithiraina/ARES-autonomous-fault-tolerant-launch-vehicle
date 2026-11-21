function errorVector = ares_quaternion_error( ...
    targetQuaternion, currentQuaternion)

% ARES_QUATERNION_ERROR
%
% Calculates shortest rotational error in the
% current body frame.
%
% Scalar-first Hamilton quaternion convention.

targetQuaternion = targetQuaternion(:);
currentQuaternion = currentQuaternion(:);

if numel(targetQuaternion) ~= 4 || ...
        numel(currentQuaternion) ~= 4
    error('Both quaternions must contain 4 components.');
end

% Normalize both quaternions
targetQuaternion = targetQuaternion / norm(targetQuaternion);
currentQuaternion = currentQuaternion / norm(currentQuaternion);

% Calculate body-frame relative orientation
errorQuaternion = ares_quaternion_multiply( ...
    ares_quaternion_conjugate(currentQuaternion), ...
    targetQuaternion);

% Select shortest rotation
if errorQuaternion(1) < 0
    errorQuaternion = -errorQuaternion;
end

% Convert to rotation-error vector
vectorPart = errorQuaternion(2:4);
scalarPart = errorQuaternion(1);

vectorNorm = norm(vectorPart);

if vectorNorm < 1e-12
    errorVector = 2 * vectorPart;
else
    angle = 2 * atan2(vectorNorm, scalarPart);
    errorVector = angle * vectorPart / vectorNorm;
end

end