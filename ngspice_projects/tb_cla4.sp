.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_N={10*LAMBDA}
.param width_P={20*LAMBDA}
.param L={2*LAMBDA}

.include "TSMC_180nm.txt"
.include "xor.sp"
.include "and.sp"
.include "or.sp"
.include "cla_4bit.sp"

.global gnd vdd

* 10 test cases, 20 ns each, 100 ps edges
VDD vdd 0 {SUPPLY}

*        case: 1    2    3    4    5    6    7    8    9    10
* A0           0    1    1    1    0    1    1    0    0    1
VA0 A0 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 1.8 60n 1.8 60.1n 1.8 80n 1.8 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 0 180n 0 180.1n 1.8 200n 1.8)
* A1           0    1    0    1    1    1    1    0    1    1
VA1 A1 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 0 60n 0 60.1n 1.8 80n 1.8 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 1.8 180n 1.8 180.1n 1.8 200n 1.8)
* A2           0    1    1    1    0    1    1    0    1    1
VA2 A2 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 1.8 60n 1.8 60.1n 1.8 80n 1.8 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 1.8 180n 1.8 180.1n 1.8 200n 1.8)
* A3           0    1    0    0    1    1    1    1    0    1
VA3 A3 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 0 60n 0 60.1n 0 80n 0 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 1.8 160n 1.8 160.1n 0 180n 0 180.1n 1.8 200n 1.8)

* B0           0    1    1    1    1    1    0    0    1    1
VB0 B0 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 1.8 60n 1.8 60.1n 1.8 80n 1.8 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 0 160n 0 160.1n 1.8 180n 1.8 180.1n 1.8 200n 1.8)
* B1           0    0    1    0    0    1    0    0    0    1
VB1 B1 0 PWL(0 0 20n 0 20.1n 0 40n 0 40.1n 1.8 60n 1.8 60.1n 0 80n 0 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 0 160n 0 160.1n 0 180n 0 180.1n 1.8 200n 1.8)
* B2           0    0    0    0    1    1    0    0    1    1
VB2 B2 0 PWL(0 0 20n 0 20.1n 0 40n 0 40.1n 0 60n 0 60.1n 0 80n 0 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 0 160n 0 160.1n 1.8 180n 1.8 180.1n 1.8 200n 1.8)
* B3           0    0    0    0    0    1    0    1    0    1
VB3 B3 0 PWL(0 0 20n 0 20.1n 0 40n 0 40.1n 0 60n 0 60.1n 0 80n 0 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 1.8 160n 1.8 160.1n 0 180n 0 180.1n 1.8 200n 1.8)

* Cin          0    0    0    0    0    0    1    0    1    1
VCin Cin 0 PWL(0 0 120n 0 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 1.8 200n 1.8)

XCLA A0 A1 A2 A3 B0 B1 B2 B3 Cin S0 S1 S2 S3 Cout vdd 0 CLA4

CS0 S0 0 10f
CS1 S1 0 10f
CS2 S2 0 10f
CS3 S3 0 10f
CCout Cout 0 10f

.control
tran 50p 200n

* Sample each case 2 ns before it ends (outputs fully settled)
foreach t 18n 38n 58n 78n 98n 118n 138n 158n 178n 198n
  echo "----- sample at $t -----"
  meas tran s0   FIND v(S0)   AT=$t
  meas tran s1   FIND v(S1)   AT=$t
  meas tran s2   FIND v(S2)   AT=$t
  meas tran s3   FIND v(S3)   AT=$t
  meas tran cout FIND v(Cout) AT=$t
end

plot v(A0)+4 v(B0)+2 v(Cin) v(S0)-2 v(S1)-4 v(S2)-6 v(S3)-8 v(Cout)-10
.endc
.end