\# TVC Noise Robustness and False-Alarm Testing



\## 1. Objective



Evaluate whether the Thrust Vector Control (TVC) fault detector can reject sensor noise and brief residual spikes while detecting persistent actuator faults.



\## 2. Detection Method



The detector compares commanded and actual TVC deflections to calculate the residual:



$$

r = \\delta\_{\\text{commanded}}-\\delta\_{\\text{actual}}

$$



A residual threshold of \*\*0.5°\*\* is used. A fault is declared only when the residual exceeds the threshold for \*\*five consecutive samples\*\*.



\## 3. Test Configuration



\* Residual threshold: 0.5°

\* Required consecutive samples: 5

\* Random noise standard deviation: 0.15°

\* Random seed: 2026 for the false-alarm test

\* False-alarm test: 100 trials, 1,000 samples per trial



\## 4. Test Results



\* Small noise did not trigger a fault.

\* A brief residual spike was rejected.

\* Four consecutive fault samples did not trigger detection.

\* The fifth consecutive fault sample triggered detection.

\* Persistent faults were detected in the random-noise test at sample 5.

\* False alarms: 0 out of 100 trials.

\* Observed false-alarm rate: 0%.



\## 5. Conclusion



The tests demonstrate that persistence filtering rejects the tested brief disturbances and detects persistent residuals under the simulated noise conditions. The false-alarm result is encouraging but does not guarantee zero false alarms in all operating conditions.



\## 6. Limitations and Future Work



The tests use simplified simulated residuals. Further testing should evaluate different noise levels, sensor bias, actuator lag, intermittent faults, detection delay, and fault-detection reliability across repeated trials.



