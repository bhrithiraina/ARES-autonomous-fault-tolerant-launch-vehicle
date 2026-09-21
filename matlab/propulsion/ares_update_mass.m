function newMass = ares_update_mass(currentMass, massFlow, dt, dryMass)
% ARES_UPDATE_MASS
%
% Updates vehicle mass after one simulation time step.
%
% Inputs:
%   currentMass : Current vehicle mass [kg]
%   massFlow    : Propellant consumption rate [kg/s]
%   dt          : Simulation time step [s]
%   dryMass     : Minimum vehicle mass [kg]
%
% Output:
%   newMass     : Updated vehicle mass [kg]

%% Calculate mass after propellant consumption
newMass = currentMass - massFlow * dt;

%% Prevent mass from falling below dry mass
newMass = max(newMass, dryMass);

end