function [faultDetected, faultType] = ...
    ares_fdir_pipeline(divergenceTime, divergenceRate)

% ARES_FDIR_PIPELINE
%
% Combines fault detection and fault isolation.
%
% Inputs:
% divergenceTime - time to reach +/-90 deg pitch
% divergenceRate - pitch rate at divergence threshold
%
% Outputs:
% faultDetected - true if a fault is detected
% faultType     - isolated fault classification

%% Fault detection

[faultDetected, detectionType] = ...
    ares_fault_detector( ...
    divergenceTime, divergenceRate);

%% Fault isolation

if faultDetected

    faultType = ares_fault_isolator(divergenceRate);

else

    faultType = detectionType;

end

end