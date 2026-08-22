\# ARES — Mission Requirements



\*\*Document:\*\* 02\_mission\_requirements  

\*\*Project:\*\* ARES — Autonomous Fault-Tolerant Launch Vehicle  

\*\*Status:\*\* Draft — Week 1  

\*\*Revision:\*\* 0.1



\---



\# 1. Mission Definition



ARES is a nonlinear 6-DOF simulation of an autonomous launch

vehicle performing a controlled ascent mission.



The primary objective is to investigate whether a launch vehicle

can detect, isolate, and accommodate selected onboard faults while

maintaining acceptable flight performance and controllability.



The project is a simulation study and does not represent a

flight-certified vehicle.



\---



\# 2. Mission Type



The reference mission is a suborbital ascent mission.



The vehicle will:



1\. Begin from a launch-pad initial condition.

2\. Perform powered vertical ascent.

3\. Transition toward a commanded flight path.

4\. Continue powered ascent.

5\. Experience nominal or fault-injected operation.

6\. Detect and isolate selected faults.

7\. Reconfigure the control system when required.

8\. Continue the mission in nominal or degraded mode.

9\. Terminate the simulation at the defined mission endpoint.



\---



\# 3. Reference Mission Parameters



| Parameter | Initial Value | Unit |

|---|---:|---|

| Launch altitude | 0 | m |

| Launch latitude | 0 | deg |

| Launch longitude | 0 | deg |

| Initial horizontal velocity | 0 | m/s |

| Initial vertical velocity | 0 | m/s |

| Reference mission altitude | 30,000 | m |

| Reference mission duration | 180 | s |

| Atmospheric model | Standard atmosphere | — |

| Gravity model | Variable with altitude | — |

| Wind | Initially zero | m/s |



These values define the initial simulation baseline and may be

changed later through documented design studies.



\---



\# 4. Flight Phases



The reference mission is divided into the following phases.



\## Phase 1 — Pre-launch



The vehicle is initialized at the launch point.



Expected condition:



\- Position initialized

\- Velocity initialized

\- Attitude initialized

\- Angular rates initialized

\- Propellant state initialized

\- Sensors initialized

\- Guidance initialized

\- Control system initialized



\---



\## Phase 2 — Vertical Rise



The vehicle begins powered ascent while maintaining the initial

attitude command.



Primary objectives:



\- Maintain controllability

\- Establish positive vertical velocity

\- Avoid excessive attitude deviation



\---



\## Phase 3 — Pitch-Over / Gravity-Turn Transition



The vehicle begins transitioning from near-vertical flight toward

the commanded ascent trajectory.



Primary objectives:



\- Follow the commanded attitude/flight-path profile

\- Maintain acceptable angle of attack

\- Avoid excessive dynamic pressure

\- Maintain control authority



\---



\## Phase 4 — Powered Ascent



The vehicle continues powered flight toward the reference mission

altitude.



Primary objectives:



\- Track the guidance command

\- Maintain attitude stability

\- Manage aerodynamic loads

\- Maintain acceptable propulsion performance



\---



\## Phase 5 — Fault Management



Selected faults may be injected during flight.



The autonomous system must attempt to:



1\. Detect the fault

2\. Isolate the faulty subsystem or signal

3\. Determine the appropriate response

4\. Reconfigure the control system where possible

5\. Continue the mission or enter a defined degraded mode



\---



\## Phase 6 — Mission Termination



The simulation terminates when the defined mission endpoint is

reached or when a predefined unrecoverable condition occurs.



\---



\# 5. Mission Success Criteria



A nominal mission is considered successful when:



1\. The vehicle remains controllable throughout the mission.

2\. The commanded trajectory is followed within defined limits.

3\. Attitude errors remain within acceptable bounds.

4\. No numerical instability occurs.

5\. The vehicle reaches the reference mission endpoint.



A fault-tolerant mission is considered successful when:



1\. A fault is detected within the required detection time.

2\. The fault is correctly isolated where possible.

3\. The controller remains stable after fault accommodation.

4\. Vehicle performance remains within degraded-mode limits.

5\. The vehicle reaches the mission endpoint or a predefined safe

&#x20;  termination condition.



\---



\# 6. Fault-Tolerance Objective



ARES will investigate fault tolerance against selected failures

in the following categories:



\### Sensor faults



Examples:



\- Bias

\- Scale-factor error

\- Constant-output fault

\- Noise increase

\- Intermittent measurement



\### Actuator faults



Examples:



\- Reduced control authority

\- Actuator bias

\- Actuator saturation

\- Actuator stuck condition



\### Propulsion-related faults



Examples:



\- Thrust reduction

\- Thrust asymmetry

\- Thrust-command tracking error



The initial project will focus on a limited number of representative

faults before expanding the fault library.



\---



\# 7. Autonomous Architecture



The intended high-level architecture is:



Sensors

&#x20;   ↓

Navigation / State Estimation

&#x20;   ↓

Fault Detection and Isolation

&#x20;   ↓

Guidance

&#x20;   ↓

Flight Controller

&#x20;   ↓

Actuator Allocation

&#x20;   ↓

Vehicle Dynamics

&#x20;   ↓

Sensors



Fault information will also be supplied to the FDIR system.



\---



\# 8. Simulation Fidelity



ARES will ultimately use a nonlinear 6-DOF rigid-body vehicle model.



The simulation will include, where appropriate:



\- Translational dynamics

\- Rotational dynamics

\- Gravity

\- Atmospheric properties

\- Aerodynamic forces

\- Aerodynamic moments

\- Propulsion

\- Thrust-vector control

\- Sensor models

\- Actuator models

\- Navigation/state estimation

\- Guidance

\- Flight control

\- Fault injection

\- Fault detection and isolation



Development will initially use simplified models before progressing

to the complete nonlinear simulation.



\---



\# 9. Initial Simulation Assumptions



The first baseline simulation will assume:



\- Rigid vehicle

\- Symmetric nominal vehicle geometry

\- Zero wind

\- Standard atmosphere

\- Nominal sensor operation

\- Nominal actuator operation

\- Nominal propulsion

\- No structural flexibility

\- No sloshing dynamics

\- No hardware-in-the-loop

\- No real flight hardware



These assumptions may be relaxed in later project phases.



\---



\# 10. Requirement Philosophy



All major vehicle and simulation parameters shall have a documented

source, derivation, assumption, or engineering justification.



Arbitrary values should not be used without documentation.



\---



\# 11. Current Development Status



| Item | Status |

|---|---|

| Mission concept | Defined |

| Flight phases | Defined |

| Initial mission altitude | Defined |

| Fault-tolerance objective | Defined |

| 6-DOF model | Not implemented |

| Vehicle parameters | Not finalized |

| Aerodynamic model | Not implemented |

| Propulsion model | Not implemented |

| Guidance | Not implemented |

| Control | Not implemented |

| FDIR | Not implemented |

| Monte Carlo analysis | Not implemented |



\---



\# 12. Next Step



The next engineering task is to define the reference vehicle and

derive its physical parameters.



This includes:



\- Vehicle dimensions

\- Mass properties

\- Propellant mass

\- Thrust

\- Specific impulse

\- Center of gravity

\- Moments of inertia

\- Engine location

\- Thrust-vector-control geometry

\- Expected operating envelope

