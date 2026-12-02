.subckt MUX2 A B S Y vdd gnd

M1 Sbar S gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M2 Sbar S vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

M3 N1 A n1n gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M4 n1n Sbar gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M5 N1 A vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

M6 N1 Sbar vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

M7 N2 B n2n gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M8 n2n S gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M9 N2 B vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

M10 N2 S vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

M11 Y N1 n3n gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M12 n3n N2 gnd gnd CMOSN W={width_N} L={L}
+ AS={width_N*L} PS={2*(width_N+L)}
+ AD={width_N*L} PD={2*(width_N+L)}

M13 Y N1 vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

M14 Y N2 vdd vdd CMOSP W={width_P} L={L}
+ AS={width_P*L} PS={2*(width_P+L)}
+ AD={width_P*L} PD={2*(width_P+L)}

.ends MUX2
