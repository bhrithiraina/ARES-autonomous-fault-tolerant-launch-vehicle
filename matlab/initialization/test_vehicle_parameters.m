%% ARES Vehicle Parameter Test

clear;
clc;

vehicle = ares_vehicle_parameters();

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES VEHICLE PARAMETER TEST\n');
fprintf('============================================\n');

fprintf('Initial mass       : %.1f kg\n', ...
    vehicle.mass.initial);

fprintf('Propellant mass    : %.1f kg\n', ...
    vehicle.mass.propellant);

fprintf('Vehicle length     : %.1f m\n', ...
    vehicle.geometry.length);

fprintf('Vehicle diameter   : %.1f m\n', ...
    vehicle.geometry.diameter);

fprintf('Maximum thrust     : %.1f kN\n', ...
    vehicle.propulsion.maxThrust / 1000);

fprintf('Specific impulse   : %.1f s\n', ...
    vehicle.propulsion.Isp);

fprintf('Initial T/W        : %.3f\n', ...
    vehicle.propulsion.initialTWR);

fprintf('Mass flow          : %.2f kg/s\n', ...
    vehicle.propulsion.maxMassFlow);

fprintf('Approx. burn time  : %.2f s\n', ...
    vehicle.propulsion.approxBurnTime);

fprintf('TVC limit          : +/- %.1f deg\n', ...
    vehicle.tvc.maxDeflectionDeg);

fprintf('============================================\n');
fprintf('PARAMETER TEST COMPLETE\n');
fprintf('============================================\n');