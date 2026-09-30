\# ARES Guidance and Control



\## 1. Guidance and Control Architecture



ARES uses a layered guidance and control architecture.



The current vertical-flight control chain is:



State

→ Guidance

→ Desired Acceleration

→ Drag Compensation

→ Throttle

→ 6DOF Dynamics



\---



\## 2. Altitude and Velocity Guidance



The guidance system calculates a desired acceleration using altitude and

vertical-velocity errors.



The control law is:



a\_cmd = K\_h(h\_target - h) + K\_v(v\_target - v)



where:



\- h\_target = desired altitude

\- h = current altitude

\- v\_target = desired vertical velocity

\- v = current vertical velocity

\- K\_h = altitude gain

\- K\_v = velocity gain



The desired acceleration is then passed to the control layer.



\---



\## 3. Acceleration-to-Throttle Conversion



The controller converts the desired acceleration into the thrust required

to overcome gravity.



Without aerodynamic drag:



T\_required = m(a\_cmd + g)



The corresponding throttle command is:



throttle = T\_required / T\_max



The throttle command is limited to the range 0 to 1.



\---



\## 4. Drag Compensation



The aerodynamic model calculates the current drag force.



The controller now accounts for this drag when calculating required thrust:



T\_required = m(a\_cmd + g) + D



Therefore:



throttle = T\_required / T\_max



This allows the controller to compensate for aerodynamic resistance.



\---



\## 5. Closed-Loop Vertical Flight



The drag-compensated controller was integrated into the closed-loop

vertical-flight simulation.



Validation results:



\- Target altitude: 100 m

\- Final altitude: 104.17 m

\- Final vertical velocity: 0.14 m/s

\- Final mass: 18095.45 kg

\- Automated validation tests: PASSED



The small altitude difference is expected from the current simple

proportional guidance law and is not treated as a failure because the

vehicle reaches a near-hover condition within the defined validation

limits.



\---



\## 6. Current Limitation



The current controller uses the total aerodynamic drag magnitude for

drag compensation.



This is appropriate for the current near-vertical flight case.



For a full 6DOF trajectory, aerodynamic forces will need to be resolved

into the appropriate flight-direction components before being used by

the controller.



Future control development will address attitude, thrust-vector

control, actuator limits, and more realistic trajectory guidance.

