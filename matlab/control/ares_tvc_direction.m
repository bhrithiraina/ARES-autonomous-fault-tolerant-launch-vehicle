function thrustDirection = ares_tvc_direction( ...
    pitchCommand, yawCommand, vehicle)

% ARES_TVC_DIRECTION
%
% Converts commanded TVC pitch and yaw angles
% into a body-frame thrust direction.
%
% Body frame:
%   X = forward
%   Y = right
%   Z = down
%
% Inputs:
%   pitchCommand : TVC pitch command [rad]
%   yawCommand   : TVC yaw command [rad]
%   vehicle      : ARES vehicle parameter structure
%
% Output:
%   thrustDirection : unit thrust-direction vector

%% Limit TVC commands

pitchCommand = min(max( ...
    pitchCommand, ...
    -vehicle.tvc.maxDeflectionRad), ...
    vehicle.tvc.maxDeflectionRad);

yawCommand = min(max( ...
    yawCommand, ...
    -vehicle.tvc.maxDeflectionRad), ...
    vehicle.tvc.maxDeflectionRad);

%% Thrust direction

thrustDirection = [
    cos(pitchCommand) * cos(yawCommand);
    sin(yawCommand);
    -sin(pitchCommand)
    ];

%% Normalize

thrustDirection = ...
    thrustDirection / norm(thrustDirection);

end