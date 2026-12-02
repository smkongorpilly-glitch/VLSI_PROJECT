
.subckt MUX2X1 A B S Y vdd gnd

* Select inverter
MSN SB S gnd gnd CMOSN W={width_N} L={L}
MSP SB S vdd vdd CMOSP W={width_P} L={L}

* Transmission gate A: enabled when S=0
MNA Y SB A gnd CMOSN W={width_N} L={L}
MPA Y S A vdd CMOSP W={width_P} L={L}

* Transmission gate B: enabled when S=1
MNB Y S B gnd CMOSN W={width_N} L={L}
MPB Y SB B vdd CMOSP W={width_P} L={L}

.ends MUX2X1
