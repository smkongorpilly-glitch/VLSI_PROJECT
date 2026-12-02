.include "models.sp"
.include "gates.sp"
.include "cla4.sp"

* Supply
VDD vdd 0 DC 1.8

* Inputs: A0 is the fastest-changing bit.
* Each input toggles at twice the period of the previous input.
VA0 A0 0 PULSE(0 1.8 1n 10p 10p 1n 2n)
VA1 A1 0 PULSE(0 1.8 1n 10p 10p 2n 4n)
VA2 A2 0 PULSE(0 1.8 1n 10p 10p 4n 8n)
VA3 A3 0 PULSE(0 1.8 1n 10p 10p 8n 16n)

VB0 B0 0 PULSE(0 1.8 1n 10p 10p 16n 32n)
VB1 B1 0 PULSE(0 1.8 1n 10p 10p 32n 64n)
VB2 B2 0 PULSE(0 1.8 1n 10p 10p 64n 128n)
VB3 B3 0 PULSE(0 1.8 1n 10p 10p 128n 256n)

VCIN Cin 0 PULSE(0 1.8 1n 10p 10p 256n 512n)

* Device under test
XDUT A0 A1 A2 A3 B0 B1 B2 B3 Cin S0 S1 S2 S3 Cout vdd 0 CLA4

.control
tran 10p 1025n
wrdata exhaustive_results.txt v(A0) v(A1) v(A2) v(A3) v(B0) v(B1) v(B2) v(B3) v(Cin) v(S0) v(S1) v(S2) v(S3) v(Cout)
quit
.endc

.end