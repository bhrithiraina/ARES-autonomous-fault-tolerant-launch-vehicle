function [faultDetected, faultType] = ...
    ares_fault_detector(divergenceTime, divergenceRate)

% ARES_FAULT_DETECTOR
%
% Detects whether a TVC-related attitude fault is present.
%
% Inputs:
% divergenceTime - time to reach the +/-90 deg divergence threshold
% divergenceRate - pitch rate at the divergence threshold
%
% Outputs:
% faultDetected - true if a fault is detected
% faultType     - classification of the detected condition

%% Fault detection

faultDetected = ~isnan(divergenceTime);

if faultDetected
    faultType = 'TVC attitude divergence';
else
    faultType = 'healthy';
end

end