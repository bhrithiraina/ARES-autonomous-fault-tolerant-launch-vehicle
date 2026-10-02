
function [actualDeflection, faultActive] = ...
    ares_tvc_actuator(commandedDeflection, fault, vehicle)

% ARES_TVC_ACTUATOR
%
% Models normal TVC actuator operation and a
% stuck-actuator fault.
%
% Inputs:
% commandedDeflection - [pitch; yaw] command (rad)
% fault               - actuator fault configuration
% vehicle             - vehicle parameters
%
% Outputs:
% actualDeflection    - [pitch; yaw] actual deflection (rad)
% faultActive         - true if the actuator fault is active

%% Convert input to column vector
commandedDeflection = commandedDeflection(:);

%% Check input dimensions
if numel(commandedDeflection) ~= 2
    error('TVC command must contain pitch and yaw.');
end

%% Apply physical deflection limits
limit = vehicle.tvc.maxDeflectionRad;

commandedDeflection = min(max( ...
    commandedDeflection, -limit), limit);

%% Default actuator operation
actualDeflection = commandedDeflection;
faultActive = false;

%% Apply actuator fault
if fault.enabled

    switch lower(char(fault.type))

        case 'stuck'

            actualDeflection = fault.stuckDeflection(:);

            if numel(actualDeflection) ~= 2
                error('Stuck deflection must contain pitch and yaw.');
            end

            % Respect physical actuator limits
            actualDeflection = min(max( ...
                actualDeflection, -limit), limit);

            faultActive = true;

        case 'none'

            % Normal actuator operation

        otherwise

            error('Unsupported TVC actuator fault type.');

    end

end

end