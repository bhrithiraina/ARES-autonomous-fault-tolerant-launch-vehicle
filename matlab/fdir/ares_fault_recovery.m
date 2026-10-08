function [recoveryMode, pitchCommand, yawCommand] = ...
    ares_fault_recovery( ...
    faultDetected, faultType, ...
    actualPitchDeflection, normalYawCommand)

% ARES_FAULT_RECOVERY
%
% Provides a basic fault-accommodation response after FDIR.
%
% Inputs:
% faultDetected         - true if a fault is detected
% faultType             - isolated fault classification
% actualPitchDeflection - actual stuck pitch deflection (rad)
% normalYawCommand      - normal yaw TVC command (rad)
%
% Outputs:
% recoveryMode          - recovery strategy being used
% pitchCommand           - pitch command sent to the actuator
% yawCommand             - yaw command sent to the actuator

%% Default: normal operation

recoveryMode = 'normal';
pitchCommand = 0;
yawCommand = normalYawCommand;

%% Fault recovery logic

if faultDetected

    switch lower(char(faultType))

        case {'positive pitch tvc stuck', ...
                'negative pitch tvc stuck'}

            % The pitch actuator cannot follow commands.
            % Hold the known actual/stuck pitch position.
            pitchCommand = actualPitchDeflection;

            % Keep the healthy yaw actuator operational.
            yawCommand = normalYawCommand;

            recoveryMode = 'pitch actuator accommodation';

        otherwise

            % Unknown fault: enter a safe fallback mode.
            pitchCommand = actualPitchDeflection;
            yawCommand = 0;

            recoveryMode = 'safe fallback';

    end

end

end