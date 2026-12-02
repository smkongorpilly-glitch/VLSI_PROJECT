.subckt HALF_ADDER A B SUM CARRY vdd gnd

XXOR1 A B SUM vdd gnd XOR2

XAND1 A B CARRY vdd gnd AND2

.ends HALF_ADDER
