
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_N={10*LAMBDA}
.param width_P={20*LAMBDA}

.global gnd vdd


.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_N={10*LAMBDA}
.param width_P={20*LAMBDA}
.subckt NAND2 A B Y VDD GND

* NMOS pull-down network
* Two NMOS transistors connected in series

M1 nand_internal A GND GND CMOSN W={WN} L={LMIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN}
+ AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}

M2 Y B nand_internal GND CMOSN W={WN} L={LMIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN}
+ AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}


* PMOS pull-up network
* Two PMOS transistors connected in parallel

M3 Y A VDD VDD CMOSP W={WP} L={LMIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP}
+ AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}

M4 Y B VDD VDD CMOSP W={WP} L={LMIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP}
+ AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}

.ends NAND2
