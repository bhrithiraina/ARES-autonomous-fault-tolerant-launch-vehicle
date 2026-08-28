\# ARES Coordinate Systems



\## Navigation Frame



ARES uses a North-East-Down (NED) navigation frame.



\- +X\_N = North

\- +Y\_N = East

\- +Z\_N = Down



Gravity therefore acts in the positive Z\_N direction.



\## Body Frame



The launch vehicle body frame is defined as:



\- +X\_B = Forward

\- +Y\_B = Right

\- +Z\_B = Down



\## Attitude Convention



The vehicle attitude is represented using 3-2-1 Euler angles:



\- φ = Roll

\- θ = Pitch

\- ψ = Yaw



The body-to-navigation transformation is represented using a direction cosine matrix.



\## Velocity



The 6-DOF state stores velocity in the body frame:



\[u, v, w]



while position is represented in the NED navigation frame.



Therefore:



V\_NED = C\_B^N V\_B

