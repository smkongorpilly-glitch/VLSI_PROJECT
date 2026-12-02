.subckt MUX2_PL A B S Y vdd gnd
M1000 Sbar S gnd gnd CMOSN W=4 L=2 AD=20 PD=18 AS=20 PS=18
M1001 Sbar S vdd vdd CMOSP W=8 L=2 AD=40 PD=26 AS=40 PS=26
M1002 nand0_out Sbar n_and0 gnd CMOSN W=8 L=2 AD=64 PD=32 AS=120 PS=46
M1003 vdd Sbar nand0_out vdd CMOSP W=8 L=2 AD=168 PD=90 AS=120 PS=46
M1004 n_and0 A gnd gnd CMOSN W=8 L=2 AD=0 PD=0 AS=84 PS=50
M1005 nand0_out A vdd vdd CMOSP W=8 L=2 AD=0 PD=0 AS=0 PS=0
M1006 and0_out nand0_out gnd gnd CMOSN W=4 L=2 AD=40 PD=36 AS=0 PS=0
M1007 and0_out nand0_out vdd vdd CMOSP W=8 L=2 AD=80 PD=52 AS=0 PS=0
M1008 nor_out and0_out gnd gnd CMOSN W=4 L=2 AD=80 PD=48 AS=148 PS=98
M1009 nor_out and1_out p_nor vdd CMOSP W=16 L=2 AD=176 PD=54 AS=320 PS=72
M1010 p_nor and0_out vdd vdd CMOSP W=16 L=2 AD=0 PD=0 AS=224 PS=82
M1011 gnd and1_out nor_out gnd CMOSN W=4 L=2 AD=0 PD=0 AS=0 PS=0
M1012 Y nor_out vdd vdd CMOSP W=8 L=2 AD=56 PD=30 AS=0 PS=0
M1013 Y nor_out gnd gnd CMOSN W=4 L=2 AD=28 PD=22 AS=0 PS=0
M1014 nand1_out B n_and1 gnd CMOSN W=8 L=2 AD=64 PD=32 AS=120 PS=46
M1015 vdd B nand1_out vdd CMOSP W=8 L=2 AD=168 PD=90 AS=120 PS=46
M1016 n_and1 S gnd gnd CMOSN W=8 L=2 AD=0 PD=0 AS=84 PS=50
M1017 nand1_out S vdd vdd CMOSP W=8 L=2 AD=0 PD=0 AS=0 PS=0
M1018 and1_out nand1_out gnd gnd CMOSN W=4 L=2 AD=0 PD=0 AS=0 PS=0
M1019 and1_out nand1_out vdd vdd CMOSP W=8 L=2 AD=0 PD=0 AS=0 PS=0
C0 vdd gnd 2.17f
.ends MUX2_PL
