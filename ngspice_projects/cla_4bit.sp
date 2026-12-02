
* ==========================================================
* 4-BIT CARRY LOOK-AHEAD ADDER (CLA4)
* Logic style: Static CMOS
* Carry implementation: AND-OR Sum of Products
*
* Inputs : A0-A3, B0-B3, Cin
* Outputs: S0-S3, Cout
* Supply : vdd, gnd
* ==========================================================

.subckt CLA4 A0 A1 A2 A3 B0 B1 B2 B3 Cin S0 S1 S2 S3 Cout vdd gnd

* ----------------------------------------------------------
* 1. PROPAGATE GENERATION
* Pi = Ai XOR Bi
* ----------------------------------------------------------

XXP0 A0 B0 P0 vdd gnd XOR2
XXP1 A1 B1 P1 vdd gnd XOR2
XXP2 A2 B2 P2 vdd gnd XOR2
XXP3 A3 B3 P3 vdd gnd XOR2

* ----------------------------------------------------------
* 2. GENERATE GENERATION
* Gi = Ai AND Bi
* ----------------------------------------------------------

XXG0 A0 B0 G0 vdd gnd AND2
XXG1 A1 B1 G1 vdd gnd AND2
XXG2 A2 B2 G2 vdd gnd AND2
XXG3 A3 B3 G3 vdd gnd AND2

* ----------------------------------------------------------
* 3. CARRY GENERATION
* ----------------------------------------------------------

* C1 = G0 + P0*Cin

XAC10 P0 Cin T10 vdd gnd AND2
XOC10 G0 T10 C1 vdd gnd OR2


* C2 = G1 + P1*G0 + P1*P0*Cin

XAC21 P1 G0 T21 vdd gnd AND2

XAC22 P1 P0 T22A vdd gnd AND2
XAC23 T22A Cin T22 vdd gnd AND2

XOC21 G1 T21 T21B vdd gnd OR2
XOC22 T21B T22 C2 vdd gnd OR2


* C3 = G2 + P2*G1 + P2*P1*G0
*      + P2*P1*P0*Cin

XAC31 P2 G1 T31 vdd gnd AND2

XAC32 P2 P1 T32A vdd gnd AND2
XAC33 T32A G0 T32 vdd gnd AND2

XAC34 T32A P0 T33A vdd gnd AND2
XAC35 T33A Cin T33 vdd gnd AND2

XOC31 G2 T31 T31B vdd gnd OR2
XOC32 T31B T32 T32B vdd gnd OR2
XOC33 T32B T33 C3 vdd gnd OR2


* C4 = G3 + P3*G2 + P3*P2*G1
*      + P3*P2*P1*G0
*      + P3*P2*P1*P0*Cin

XAC41 P3 G2 T41 vdd gnd AND2

XAC42 P3 P2 T42A vdd gnd AND2
XAC43 T42A G1 T42 vdd gnd AND2

XAC44 T42A P1 T43A vdd gnd AND2
XAC45 T43A G0 T43 vdd gnd AND2

XAC46 T43A P0 T44A vdd gnd AND2
XAC47 T44A Cin T44 vdd gnd AND2

XOC41 G3 T41 T41B vdd gnd OR2
XOC42 T41B T42 T42B vdd gnd OR2
XOC43 T42B T43 T43B vdd gnd OR2

* Final carry connected directly to Cout
XOC44 T43B T44 Cout vdd gnd OR2


* ----------------------------------------------------------
* 4. SUM GENERATION
* Si = Pi XOR Ci
* ----------------------------------------------------------

XXS0 P0 Cin S0 vdd gnd XOR2
XXS1 P1 C1  S1 vdd gnd XOR2
XXS2 P2 C2  S2 vdd gnd XOR2
XXS3 P3 C3  S3 vdd gnd XOR2

.ends CLA4

* ==========================================================
