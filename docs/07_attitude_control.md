\# 07 — Attitude Control and Closed-Loop Simulation



\## Objective



Implement and test a Proportional-Derivative (PD) attitude controller for the ARES launch vehicle using Thrust Vector Control (TVC).



\## Controller



The PD controller calculates pitch and yaw commands using attitude error and angular-rate feedback.



$$

u = K\_p e + K\_d \\dot e

$$



The controller commands are limited by the maximum TVC deflection of ±5°.



\## Closed-Loop Integration



The attitude controller is connected to the 6DOF vehicle dynamics through `ares\_attitude\_closed\_loop\_rhs.m`. MATLAB's `ode45` solver is used to simulate the vehicle's attitude response.



\## Simulation Conditions



\* Initial pitch error: 2°

\* Initial yaw error: 2°

\* Target pitch: 0°

\* Target yaw: 0°

\* Throttle command: 0.5

\* Simulation duration: 10 seconds

\* Pitch and yaw proportional gains: 2

\* Pitch and yaw derivative gains: 1

\* Settling tolerance: ±0.05°



\## Performance Results



| Parameter            |     Pitch |       Yaw |

| -------------------- | --------: | --------: |

| Overshoot            |   0.2367° |   0.2362° |

| Overshoot percentage |  11.8369% |  11.8120% |

| Settling time        |  2.5658 s |  2.5658 s |

| Final error          | 0.000005° | 0.000005° |



\## Conclusion



The closed-loop simulation demonstrates that the PD controller can correct initial pitch and yaw disturbances through TVC. Both attitude errors converge towards their target values, with approximately 2.57 seconds settling time and 11.8% overshoot under the tested conditions.



These results validate the initial controller implementation. Further testing is required under different disturbances, vehicle conditions and flight scenarios.



