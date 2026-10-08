function faultType = ares_fault_isolator(divergenceRate)

% ARES_FAULT_ISOLATOR
%
% Identifies the direction of a pitch-axis TVC stuck fault
% using the pitch rate at the divergence threshold.
%
% Input:
% divergenceRate - pitch rate at +/-90 deg (deg/s)
%
% Output:
% faultType - isolated fault classification

%% Fault isolation

if isnan(divergenceRate)

    faultType = 'healthy';

elseif divergenceRate > 0

    faultType = 'negative pitch TVC stuck';

elseif divergenceRate < 0

    faultType = 'positive pitch TVC stuck';

else

    faultType = 'undetermined';

end

end