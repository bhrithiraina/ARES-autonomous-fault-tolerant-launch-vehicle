\# ARES — Reference Vehicle Definition



\*\*Document:\*\* 03\_reference\_vehicle  

\*\*Project:\*\* ARES — Autonomous Fault-Tolerant Launch Vehicle  

\*\*Status:\*\* Preliminary  

\*\*Revision:\*\* 0.1



\---



\# 1. Vehicle Concept



ARES uses a fictional single-stage liquid-propellant launch vehicle

as its initial reference plant.



The vehicle is intended for nonlinear 6-DOF simulation and

investigation of autonomous fault detection, isolation, and

fault-tolerant flight control.



\---



\# 2. Preliminary Vehicle Parameters



| Parameter | Value | Unit |

|---|---:|---|

| Initial mass | 20,000 | kg |

| Propellant mass | 14,000 | kg |

| Dry/residual vehicle mass | 6,000 | kg |

| Length | 18 | m |

| Diameter | 1.8 | m |

| Reference CG location | 10.0 | m |

| Maximum nominal thrust | 275 | kN |

| Specific impulse | 300 | s |

| Maximum TVC deflection | ±5 | deg |

| Propellant fraction | 0.70 | — |



\---



\# 3. Mass Budget



| Component | Mass (kg) |

|---|---:|

| Propellant | 14,000 |

| Structure | 2,500 |

| Propulsion system | 1,200 |

| Avionics and sensors | 300 |

| Payload | 1,000 |

| Reserves / miscellaneous | 1,000 |

| \*\*Total\*\* | \*\*20,000\*\* |



\---



\# 4. Coordinate System



The vehicle body-fixed coordinate system is defined as:



\- +Xb points from the engine toward the nose.

\- +Yb points toward the vehicle's right.

\- +Zb completes the right-handed coordinate system.



The coordinate convention will remain fixed throughout the project.



\---



\# 5. Initial Mass Properties



The initial reference center of gravity is:



xCG = 10.0 m



measured from the engine plane toward the nose.



The initial inertia tensor is approximated using a slender-cylinder

model.



Approximate values:



Ix = 8,100 kg m^2



Iy = 540,243 kg m^2



Iz = 540,243 kg m^2



The inertia model will later be replaced by a mass-distribution

model and will vary with propellant depletion.



\---



\# 6. Propulsion



Initial maximum thrust:



Tmax = 275 kN



Specific impulse:



Isp = 300 s



Effective exhaust velocity:



ve = Isp \* g0



ve ≈ 2,942 m/s



Approximate full-thrust propellant mass-flow rate:



mdot ≈ 93.5 kg/s



Approximate full-thrust burn duration:



tb ≈ 150 s



These values are preliminary and will be refined during propulsion

model development.



\---



\# 7. Initial Thrust-to-Weight Ratio



Initial vehicle weight:



W = m0 \* g0



W ≈ 196.1 kN



Initial thrust-to-weight ratio:



T/W ≈ 1.40



Approximate initial net vertical acceleration:



a ≈ 3.92 m/s^2



before aerodynamic effects and other losses.



\---



\# 8. Thrust Vector Control



The initial propulsion system uses thrust-vector control.



Maximum commanded TVC deflection:



δTVC,max = ±5°



The lateral thrust component is approximately:



Tperp = T sin(δTVC)



At maximum thrust and maximum deflection:



Tperp ≈ 24 kN



The resulting control moment will depend on the distance between

the thrust-vector application point and the vehicle center of gravity.



\---



\# 9. Engineering Status



The parameters in this document are preliminary design assumptions.



They are not treated as final values.



Future design studies will investigate:



\- Mass sensitivity

\- Propellant fraction

\- Thrust-to-weight ratio

\- Vehicle dimensions

\- Center-of-gravity movement

\- Inertia variation

\- Propellant depletion

\- TVC authority

\- Aerodynamic stability

\- Dynamic pressure

\- Control authority



\---



\# 10. Next Step



The next task is to create a parameterized MATLAB vehicle

initialization model so that vehicle properties are defined from

one controlled parameter set rather than hard-coded throughout

the simulation.

