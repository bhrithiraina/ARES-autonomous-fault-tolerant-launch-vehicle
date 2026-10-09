function [faultDetected, counter] = ...
    ares_tvc_persistence_detector( ...
    residual, threshold, requiredSamples, counter)

if nargin < 4 || isempty(counter)
    counter = 0;
end

if threshold < 0
    error('Threshold must be non-negative.');
end

if requiredSamples < 1 || ...
        requiredSamples ~= floor(requiredSamples)
    error('requiredSamples must be a positive integer.');
end

if any(abs(residual(:)) > threshold)
    counter = counter + 1;
else
    counter = 0;
end

faultDetected = counter >= requiredSamples;

end