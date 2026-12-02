.title tb_or
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_N={10*LAMBDA}
.param width_P={20*LAMBDA}
.param L={2*LAMBDA}

.include "TSMC_180nm.txt"
.include "or.sp"

.global gnd vdd

VDD vdd 0 {SUPPLY}
VA a 0 PWL(
+ 0n 0
+ 10n 0
+ 10.1n 0
+ 20n 0
+ 20.1n 1.8
+ 30n 1.8
+ 30.1n 1.8
+ 40n 1.8
)

VB b 0 PWL(
+ 0n 0
+ 10n 0
+ 10.1n 1.8
+ 20n 1.8
+ 20.1n 0
+ 30n 0
+ 30.1n 1.8
+ 40n 1.8
)

XOR1 a b y vdd 0 OR2

.control
tran 50p 40n
plot v(a) v(b) v(y)
meas tran Y00 FIND v(y) AT=5n
meas tran Y01 FIND v(y) AT=15n
meas tran Y10 FIND v(y) AT=25n
meas tran Y11 FIND v(y) AT=35n
meas tran A00 FIND v(a) AT=5n
meas tran B00 FIND v(b) AT=5n

meas tran A01 FIND v(a) AT=15n
meas tran B01 FIND v(b) AT=15n

meas tran A10 FIND v(a) AT=25n
meas tran B10 FIND v(b) AT=25n

meas tran A11 FIND v(a) AT=35n
meas tran B11 FIND v(b) AT=35n
.endc

.end
