.title tb_cla4
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_N={10*LAMBDA}
.param width_P={20*LAMBDA}
.param L={2*LAMBDA}

.include "TSMC_180nm.txt"
.include "inv.sp"
.include "xor.sp"
.include "and.sp"
.include "or.sp"
.include "cla_4bit.sp"

.global gnd vdd

VDD vdd 0 {SUPPLY}

VA0 A0 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 1.8 60n 1.8 60.1n 1.8 80n 1.8 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 0 180n 0 180.1n 1.8 200n 1.8)
VA1 A1 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 0 60n 0 60.1n 1.8 80n 1.8 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 0 180n 0 180.1n 1.8 200n 1.8)
VA2 A2 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 1.8 60n 1.8 60.1n 1.8 80n 1.8 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 0 180n 0 180.1n 1.8 200n 1.8)
VA3 A3 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 0 60n 0 60.1n 0 80n 0 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 1.8 140n 1.8 140.1n 1.8 160n 1.8 160.1n 0 180n 0 180.1n 1.8 200n 1.8)

VB0 B0 0 PWL(0 0 20n 0 20.1n 1.8 40n 1.8 40.1n 1.8 60n 1.8 60.1n 1.8 80n 1.8 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 0 160n 0 160.1n 1.8 180n 1.8 180.1n 1.8 200n 1.8)
VB1 B1 0 PWL(0 0 20n 0 20.1n 0 40n 0 40.1n 1.8 60n 1.8 60.1n 0 80n 0 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 0 160n 0 160.1n 0 180n 0 180.1n 1.8 200n 1.8)
VB2 B2 0 PWL(0 0 20n 0 20.1n 0 40n 0 40.1n 0 60n 0 60.1n 0 80n 0 80.1n 1.8 100n 1.8 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 0 160n 0 160.1n 1.8 180n 1.8 180.1n 1.8 200n 1.8)
VB3 B3 0 PWL(0 0 20n 0 20.1n 0 40n 0 40.1n 0 60n 0 60.1n 0 80n 0 80.1n 0 100n 0 100.1n 1.8 120n 1.8 120.1n 0 140n 0 140.1n 1.8 160n 1.8 160.1n 0 180n 0 180.1n 1.8 200n 1.8)

VCin Cin 0 PWL(0 0 120n 0 120.1n 1.8 140n 1.8 140.1n 0 160n 0 160.1n 1.8 200n 1.8)

XCLA A0 A1 A2 A3 B0 B1 B2 B3 Cin S0 S1 S2 S3 Cout vdd 0 CLA4

XLS0 S0 S0_ld vdd 0 INV
XLS1 S1 S1_ld vdd 0 INV
XLS2 S2 S2_ld vdd 0 INV
XLS3 S3 S3_ld vdd 0 INV
XLC4 Cout Cout_ld vdd 0 INV

.control
set curplottitle=CLA4-Functional-10-Cases
tran 50p 200n

let i = 1
foreach t 18n 38n 58n 78n 98n 118n 138n 158n 178n 198n
  echo "----- case $&i at $t -----"
  meas tran s0_$&i   FIND v(S0)   AT=$t
  meas tran s1_$&i   FIND v(S1)   AT=$t
  meas tran s2_$&i   FIND v(S2)   AT=$t
  meas tran s3_$&i   FIND v(S3)   AT=$t
  meas tran cout_$&i FIND v(Cout) AT=$t
  let i = i + 1
end

plot v(A0)+4 v(B0)+2 v(Cin) v(S0)-2 v(S1)-4 v(S2)-6 v(S3)-8 v(Cout)-10
.endc
.end
