.title exhaustive_tb_4bitcla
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

VDD vdd 0 DC {SUPPLY}

VA0  A0  0 PULSE(0 1.8 0 50p 50p 10n   20n)
VA1  A1  0 PULSE(0 1.8 0 50p 50p 20n   40n)
VA2  A2  0 PULSE(0 1.8 0 50p 50p 40n   80n)
VA3  A3  0 PULSE(0 1.8 0 50p 50p 80n   160n)

VB0  B0  0 PULSE(0 1.8 0 50p 50p 160n  320n)
VB1  B1  0 PULSE(0 1.8 0 50p 50p 320n  640n)
VB2  B2  0 PULSE(0 1.8 0 50p 50p 640n  1280n)
VB3  B3  0 PULSE(0 1.8 0 50p 50p 1280n 2560n)

VCIN Cin 0 PULSE(0 1.8 0 50p 50p 2560n 5120n)

XDUT A0 A1 A2 A3 B0 B1 B2 B3 Cin S0 S1 S2 S3 Cout vdd 0 CLA4

XLS0 S0 S0_ld vdd 0 INV
XLS1 S1 S1_ld vdd 0 INV
XLS2 S2 S2_ld vdd 0 INV
XLS3 S3 S3_ld vdd 0 INV
XLC4 Cout Cout_ld vdd 0 INV

.control
set curplottitle=CLA4-Exhaustive-512-Cases
tran 500p 5120n
wrdata exhaustive_results.txt v(A0) v(A1) v(A2) v(A3) v(B0) v(B1) v(B2) v(B3) v(Cin) v(S0) v(S1) v(S2) v(S3) v(Cout)
.endc

.end
