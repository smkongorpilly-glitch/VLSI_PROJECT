
* ==========================================
* 2-INPUT CMOS OR GATE
* Implementation: NOR + Inverter
* ==========================================

.subckt OR2 a b y vdd gnd

* ------------------------------------------
* NOR stage
* NMOS parallel network
* ------------------------------------------

M1 nor_out a gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M2 nor_out b gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

* ------------------------------------------
* NOR stage
* PMOS series network
* ------------------------------------------

M3 nor_out a n1 vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

M4 n1 b vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* ------------------------------------------
* Output inverter
* ------------------------------------------

M5 y nor_out gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M6 y nor_out vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

.ends OR2
