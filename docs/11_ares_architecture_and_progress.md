\# ARES — Architecture and Development Status



\## 1. Project objective



ARES (Autonomous Fault-Tolerant Launch Vehicle) is a MATLAB-based launch-vehicle simulation project. Its goal is to model vehicle flight, simulate thrust-vector-control (TVC) actuator faults, detect and isolate faults, and evaluate fault-response strategies. Machine-learning-based diagnosis is a planned capability that still needs to be located or implemented and validated.



\## 2. System architecture



1\. \*\*Vehicle initialization:\*\* defines reference vehicle properties and initial conditions.

2\. \*\*Environment:\*\* models gravity, atmospheric temperature, pressure, density, and speed of sound.

3\. \*\*Propulsion:\*\* calculates thrust, mass flow, and vehicle mass depletion.

4\. \*\*Aerodynamics:\*\* calculates drag and drag coefficient.

5\. \*\*Flight dynamics:\*\* propagates the vehicle's six-degree-of-freedom motion.

6\. \*\*Guidance and control:\*\* calculates throttle commands and attitude-control commands.

7\. \*\*TVC actuator:\*\* converts commanded deflections into actual deflections and can simulate actuator faults.

8\. \*\*FDIR:\*\* detects faults, isolates fault types, and selects an accommodation response.

9\. \*\*Scenarios and tests:\*\* exercise nominal flight, attitude correction, actuator faults, detection, noise robustness, and integration.

10\. \*\*Results:\*\* stores selected simulation outputs in MATLAB `.mat` files.



\## 3. Current implementation inventory



\### Implemented components with existing tests or scenarios



\- 6-DOF dynamics and body-to-NED coordinate transformation.

\- Vehicle parameter initialization.

\- Gravity and atmospheric-property models.

\- Thrust, mass-flow, and mass-depletion models.

\- Aerodynamic drag and Mach-number calculations.

\- Guidance and acceleration-to-throttle control.

\- Attitude controller, TVC direction, actuator, and thrust moment.

\- Closed-loop attitude and vertical-flight scenarios.

\- Rule-based fault detection, fault isolation, and fault recovery.

\- Early TVC residual detection with persistence filtering.

\- TVC noise robustness and false-alarm tests.



Existing test files are evidence of test coverage, but the full suite should be rerun before declaring the current repository fully passing.



\## 4. Existing fault-detection results



The current project includes a TVC fault-severity sweep, FDIR integration scenario, residual-based early detection, persistence filtering, and noise robustness tests.



Previously recorded test conditions include a residual threshold of 0.5 degrees, five consecutive samples for persistence, and a 100 Hz sample rate. A healthy-noise test used 1,000 samples per trial and 100 trials, with zero false alarms observed under the tested noise conditions. This is an empirical result for those conditions, not proof that the detector can never produce false alarms.



The early-detection integration reported detection at approximately 0.04 seconds and attitude divergence at approximately 5.1657 seconds for one tested fault case. This integration used post-processed sampled trajectory data and idealized actuator-position information; it is not yet evidence of a complete real-time onboard FDIR system.



\## 5. Machine-learning status



No identifiable ML training or prediction implementation was found in the MATLAB source, tests, scenarios, top-level repository listing, or accessible Git history searches performed during the project review.



The existing `.mat` files contain saved simulation results, but their suitability as labelled training data has not yet been verified.



\*\*Status: not yet verified or implemented in the accessible repository.\*\*



\## 6. Simulink status



The `simulink/` directory exists, but the inspected directory listing did not show any model files in it. A Simulink implementation should therefore not be claimed as complete.



\## 7. Known limitations and validation needs



\- Verify the structure and contents of existing saved `.mat` files.

\- Rerun the relevant tests and record current results.

\- Review integration between guidance, control, propulsion, dynamics, and FDIR.

\- Verify whether the current fault-recovery strategy improves outcomes in integrated simulations.

\- Develop and evaluate ML diagnosis using properly labelled fault scenarios, with separate training and test data.

\- Evaluate false alarms, missed detections, detection delay, and classification performance across multiple fault magnitudes and noise conditions.

\- Document model assumptions and distinguish simulation demonstrations from flight-qualified systems.



\## 8. Recommended next steps



1\. Inspect the variables stored in existing `.mat` result files.

2\. Determine whether the results can support a reproducible labelled dataset.

3\. Define fault classes and generate consistent training and test scenarios if needed.

4\. Train and evaluate a baseline ML classifier.

5\. Compare ML diagnosis against rule-based FDIR on the same test scenarios.

6\. Integrate the selected method and document its limitations.

7\. Consider a public-facing results dashboard only after the simulation and evaluation workflow is reproducible.



\## 9. Repository checkpoint



This document reflects the repository inventory and previously reported test results as of the latest project review. Revalidate test results before using them as current performance claims.



