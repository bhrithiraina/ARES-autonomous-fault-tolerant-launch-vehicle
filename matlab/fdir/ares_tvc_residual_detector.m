function [faultDetected, residual] = ...
    ares_tvc_residual_detector( ...
    commandedDeflection, actualDeflection, threshold)

commandedDeflection = commandedDeflection(:);
actualDeflection = actualDeflection(:);

if numel(commandedDeflection) ~= 2 || ...
        numel(actualDeflection) ~= 2
    error('TVC deflections must contain pitch and yaw.');
end

if threshold < 0
    error('Threshold must be non-negative.');
end

residual = commandedDeflection - actualDeflection;

faultDetected = any(abs(residual) > threshold);

end