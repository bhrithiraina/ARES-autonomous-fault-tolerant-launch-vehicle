\# Early TVC Fault Detection



\## Objective



Detect a thrust-vector-control (TVC) actuator fault before it causes major vehicle attitude divergence.



\## Method



Compare commanded and actual actuator deflections:



$$

r\_{\\mathrm{TVC}}=\\delta\_{\\mathrm{commanded}}-\\delta\_{\\mathrm{actual}}

$$



A possible fault is indicated when either pitch or yaw residual exceeds the threshold.



\## Persistence Logic



\* Residual threshold: 0.5°

\* Required consecutive samples: 5

\* Sampling rate: 100 Hz

\* Sampling interval: 0.01 s



Persistence reduces the chance that a single brief residual spike triggers an alarm.



\## Simulation Result



\* Stuck pitch deflection: +3°

\* Early residual detection time: 0.0400 s

\* Divergence detection time: 5.1657 s

\* Detection lead time: 5.1257 s



\## Interpretation



Residual-based detection identifies the simulated actuator mismatch before the pitch reaches the divergence threshold. The result is idealized because sensor noise, actuator dynamics, and measurement delays are not yet modeled.



\## Current Limitations



This is an early-detection simulation, not a validated flight-qualified fault-detection system. Future work should test noise, actuator lag, intermittent faults, and threshold sensitivity.



\## Key Learning



Residual detection identifies a mismatch; persistence rejects brief spikes; divergence analysis measures the later vehicle response.



