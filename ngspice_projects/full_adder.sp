.subckt FULL_ADDER A B Cin SUM COUT vdd gnd
XXOR1 A B P vdd gnd XOR2
XXOR2 P Cin SUM vdd gnd XOR2

* AND gates for carry generation
XAND1 A B C1 vdd gnd AND2
XAND2 P Cin C2 vdd gnd AND2

* OR gate for final carry
XOR1 C1 C2 COUT vdd gnd OR2

.ends FULL_ADDER
