\# 04 — Atmosphere and Aerodynamics



\## 1. Overview



The ARES vehicle model uses a preliminary atmospheric and aerodynamic

model to calculate atmospheric properties, Mach number, dynamic pressure,

drag coefficient, and aerodynamic drag force.



The current model is intended for early-stage engineering simulation

and validation.



It is not a CFD or wind-tunnel-derived aerodynamic model.



\---



\## 2. Atmospheric Model



The current atmospheric model represents the standard-atmosphere

troposphere from sea level to approximately 11 km.



The model calculates:



\- Temperature

\- Pressure

\- Density

\- Speed of sound



\### 2.1 Temperature



Temperature is calculated using the linear tropospheric lapse-rate model:



T = T0 - Lh



where:



\- T0 = 288.15 K

\- L = 0.0065 K/m

\- h = altitude \[m]



The current model is valid up to approximately 11 km.



\---



\### 2.2 Pressure



Pressure is calculated using:



P = P0 (T/T0)^(g0/(LR))



where:



\- P0 = 101325 Pa

\- T0 = 288.15 K

\- g0 = 9.80665 m/s^2

\- L = 0.0065 K/m

\- R = 287.05 J/(kg K)



\---



\### 2.3 Density



Density is obtained from the ideal gas law:



rho = P/(RT)



where:



\- P = atmospheric pressure \[Pa]

\- R = specific gas constant for air \[J/(kg K)]

\- T = atmospheric temperature \[K]



\---



\### 2.4 Speed of Sound



The local speed of sound is calculated using:



a = sqrt(gamma R T)



where:



\- gamma = 1.4

\- R = 287.05 J/(kg K)

\- T = atmospheric temperature \[K]



\---



\## 3. Mach Number



Mach number is calculated from vehicle airspeed and local speed of sound:



M = V/a



where:



\- V = vehicle airspeed \[m/s]

\- a = local speed of sound \[m/s]



The current implementation uses the magnitude of the body-frame

velocity vector.



\---



\## 4. Dynamic Pressure



Dynamic pressure is calculated using:



q = 1/2 rho V^2



where:



\- rho = atmospheric density \[kg/m^3]

\- V = airspeed \[m/s]



Dynamic pressure is an important aerodynamic quantity because it

directly affects the magnitude of aerodynamic forces.



\---



\## 5. Drag Coefficient



The current drag coefficient model varies with Mach number.



The preliminary approximation is:



| Mach range | Cd model |

|------------|----------|

| M < 0.8 | 0.50 |

| 0.8 <= M < 1.2 | Linear increase from 0.50 to 0.70 |

| 1.2 <= M < 2.0 | Linear decrease from 0.70 to 0.55 |

| M >= 2.0 | 0.55 |



This model intentionally represents the increase in drag coefficient

through the transonic region and the reduction at higher Mach numbers.



These values are simplified engineering assumptions for the current

simulation and should not be interpreted as experimentally validated

ARES vehicle aerodynamic data.



\---



\## 6. Drag Force



Drag magnitude is calculated using:



D = q Cd A



where:



\- q = dynamic pressure \[Pa]

\- Cd = drag coefficient \[-]

\- A = reference area \[m^2]



The ARES reference area is currently:



A = pi r^2



with:



\- vehicle diameter = 1.8 m

\- vehicle radius = 0.9 m



Therefore:



A = 2.5447 m^2



The drag force acts opposite to the velocity vector:



F\_drag = -D V/|V|



For zero velocity, the drag force is set to zero.



\---



\## 7. Integrated Aerodynamic Model



The aerodynamic calculation chain is:



Altitude

&#x20;   ↓

Temperature

&#x20;   ↓

Pressure

&#x20;   ↓

Density

&#x20;   ↓

Speed of Sound

&#x20;   ↓

Mach Number

&#x20;   ↓

Drag Coefficient

&#x20;   ↓

Dynamic Pressure

&#x20;   ↓

Drag Force



The complete chain is implemented through:



\- `ares\_temperature.m`

\- `ares\_pressure.m`

\- `ares\_atmosphere.m`

\- `ares\_speed\_of\_sound.m`

\- `ares\_mach\_number.m`

\- `ares\_drag\_coefficient.m`

\- `ares\_drag.m`



\---



\## 8. Validation



The integrated aerodynamic model was validated using four

altitude/velocity combinations.



| Altitude | Velocity | Density | Temperature | Speed of Sound | Mach | Cd | Drag |

|----------|----------|---------|-------------|----------------|------|----|------|

| 0 m | 100.00 m/s | 1.2250 kg/m^3 | 288.15 K | 340.29 m/s | 0.2939 | 0.5000 | 7793.19 N |

| 5000 m | 272.24 m/s | 0.7361 kg/m^3 | 255.65 K | 320.53 m/s | 0.8493 | 0.5247 | 36420.54 N |

| 10000 m | 340.30 m/s | 0.4127 kg/m^3 | 223.15 K | 299.46 m/s | 1.1364 | 0.6682 | 40631.77 N |

| 11000 m | 408.36 m/s | 0.3639 kg/m^3 | 216.65 K | 295.07 m/s | 1.3840 | 0.6655 | 51386.16 N |



The integrated validation test passed all consistency checks.



Test file:



`tests/test\_integrated\_aerodynamics.m`



\---



\## 9. Current Model Limitations



The current atmospheric model is limited to the troposphere,

approximately 0–11 km.



The aerodynamic model also uses simplified assumptions:



\- Constant reference area

\- Simplified Mach-dependent Cd

\- No angle-of-attack dependence

\- No lift model

\- No side-force model

\- No wind model

\- No Reynolds-number effects

\- No CFD or experimental aerodynamic database



These limitations are intentional at this stage of development.



Future versions can introduce:



\- Layered standard atmosphere above 11 km

\- Angle-of-attack-dependent aerodynamics

\- Lift and side-force models

\- Dynamic stability derivatives

\- Wind and atmospheric disturbances

\- More realistic aerodynamic databases



\---



\## 10. Validation Status



\*\*Status: VALIDATED\*\*



The current atmosphere and aerodynamic calculation chain is

functionally integrated and passes the dedicated validation test.



This model is now ready to be used by the 6-DOF vehicle simulation.

