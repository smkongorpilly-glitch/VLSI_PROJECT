
* ==========================================================
* POSITIVE EDGE TRIGGERED D FLIP-FLOP
* STATIC CMOS MASTER-SLAVE TRANSMISSION GATE DESIGN
*
* Inputs  : D, CLK
* Outputs : Q, QB
* ==========================================================

.subckt DFF D CLK Q QB vdd gnd

* ==========================================================
* 1. CLOCK INVERTER
* ==========================================================

M1 CLKB CLK gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M2 CLKB CLK vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* ==========================================================
* 2. MASTER LATCH
* Transparent when CLK = 0
* ==========================================================

* Input transmission gate
M3 X CLKB D gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M4 X CLK D vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* First inverter
M5 XM X gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M6 XM X vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* Second inverter
M7 QM XM gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M8 QM XM vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* Feedback transmission gate
M9 X CLK QM gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M10 X CLKB QM vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* ==========================================================
* 3. SLAVE LATCH
* Transparent when CLK = 1
* ==========================================================

* Input transmission gate
M11 Y CLK QM gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M12 Y CLKB QM vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* First inverter
M13 YS Y gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M14 YS Y vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* Second inverter
M15 Q YS gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M16 Q YS vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* Feedback transmission gate
M17 Y CLKB Q gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M18 Y CLK Q vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

* ==========================================================
* 4. COMPLEMENTARY OUTPUT
* ==========================================================

M19 QB Q gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M20 QB Q vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

.ends DFF
