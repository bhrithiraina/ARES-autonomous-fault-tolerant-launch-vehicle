\# Atmosphere and Aerodynamic Drag



\## 1. Purpose



This stage introduces a preliminary atmospheric model and aerodynamic drag

into the ARES 6-DOF launch vehicle simulation.



The objective is to move from a gravity + propulsion-only model toward a

more realistic flight dynamics model in which atmospheric effects influence

vehicle acceleration.



\---



\## 2. Atmospheric Model



ARES currently uses a simplified exponential atmosphere model.



The atmospheric density is calculated as:



rho = rho0 \* exp(-h / H)



where:



\- rho0 = 1.225 kg/m^3

\- h = altitude above the reference level \[m]

\- H = 8500 m, atmospheric scale height



Altitude is obtained from the NED position convention:



h = -z



because the Down axis is positive in the NED coordinate system.



The model is implemented in:



matlab/environment/ares\_atmosphere.m



\---



\## 3. Aerodynamic Reference Properties



The preliminary ARES reference vehicle uses:



\- Reference area = 2.5447 m^2

\- Drag coefficient, Cd = 0.5



The reference area is calculated from the vehicle diameter:



A = pi \* r^2



with:



\- Diameter = 1.8 m

\- Radius = 0.9 m



These values are preliminary and will be replaced or refined as the

aerodynamic model becomes more detailed.



\---



\## 4. Dynamic Pressure



Dynamic pressure is calculated using:



q = 0.5 \* rho \* V^2



where:



\- rho = atmospheric density \[kg/m^3]

\- V = vehicle airspeed \[m/s]

\- q = dynamic pressure \[Pa]



The current model assumes a stationary atmosphere, so vehicle velocity is

used as the aerodynamic velocity.



\---



\## 5. Drag Model



Aerodynamic drag magnitude is calculated using:



D = q \* Cd \* A



The drag force acts opposite to the velocity vector:



F\_drag = -D \* V / |V|



For zero velocity, the drag force is explicitly set to zero to avoid

division by zero.



The model is implemented in:



matlab/aerodynamics/ares\_drag.m



\---



\## 6. Integration with 6-DOF Dynamics



The aerodynamic drag force is transformed and included directly in the

body-frame force balance.



The total external force is currently:



F\_body = F\_gravity + F\_thrust + F\_drag



The translational dynamics therefore become:



V\_dot = F\_body / m - omega x V



The drag model does not currently generate an aerodynamic moment.



\---



\## 7. Validation Tests



\### 7.1 Zero velocity



For:



V = \[0; 0; 0] m/s



the model produces:



\- Dynamic pressure = 0 Pa

\- Drag magnitude = 0 N

\- Drag force = \[0; 0; 0] N



Result: PASS



\### 7.2 Axial velocity



For:



V = \[100; 0; 0] m/s



at sea level:



\- Dynamic pressure = 6125 Pa

\- Drag magnitude = approximately 7793 N

\- Drag force acts in the negative X direction



Result: PASS



\### 7.3 Non-axis-aligned velocity



For:



V = \[100; 50; 0] m/s



the model produced a drag vector with both X and Y components,

opposing the velocity vector.



Result: PASS



\---



\## 8. Integrated Flight Test



The basic vertical launch scenario was simulated for 30 seconds.



\### Without aerodynamic drag



Previously obtained result:



\- Final mass = 17195.78 kg

\- Final body-X velocity = 150.13 m/s



\### With aerodynamic drag



Updated result:



\- Final mass = 17195.78 kg

\- Final body-X velocity = 143.01 m/s



The reduction in velocity demonstrates that aerodynamic drag is now

affecting the vehicle dynamics.



The unchanged final mass is expected because the current propulsion model

determines mass flow independently of aerodynamic drag.



\---



\## 9. Aerodynamic Behavior Observed



During the 30-second simulation:



\- Atmospheric density decreased with altitude.

\- Dynamic pressure increased as vehicle velocity increased.

\- Drag force increased with dynamic pressure.

\- Drag remained opposite to the direction of motion.



The relationship:



D = q \* Cd \* A



means that, with constant Cd and reference area, drag follows the

dynamic-pressure trend.



\---



\## 10. Current Model Limitations



The present aerodynamic model is intentionally preliminary.



It currently assumes:



\- Constant drag coefficient

\- Constant reference area

\- Exponential atmosphere

\- Stationary atmosphere

\- No wind

\- No angle-of-attack effects

\- No lift

\- No aerodynamic moments

\- No Mach-dependent aerodynamic coefficients



These limitations will be addressed in later development stages.



\---



\## 11. Status



Atmospheric density model: VALIDATED



Aerodynamic drag model: VALIDATED



Drag integration into 6-DOF dynamics: VALIDATED



Integrated vertical launch test: PASSED



The next aerodynamic refinement will introduce higher-fidelity

aerodynamic behavior, including Mach-dependent effects.

