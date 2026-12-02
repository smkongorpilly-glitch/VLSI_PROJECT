* Post-layout D Flip-Flop subcircuit extracted directly from Magic: project_d_flipflop.ext
* Requires .option scale=0.09u in the top-level netlist.
* Positive-edge triggered Master-Slave Transmission-Gate DFF
* Preserves all 20 extracted MOSFETs (W=10/20, L=2, exact AD/PD/AS/PS) and
* all extracted node/well/inter-node parasitic capacitances from project_d_flipflop.ext.

.subckt DFF_PL D CLK Q QB vdd gnd

* --- Extracted NMOS (W=10, L=2) ---
MN1  QB   Q    gnd gnd CMOSN W=10 L=2 AD=60  PD=32 AS=420 PS=164
MN2  SF   Q    gnd gnd CMOSN W=10 L=2 AD=200 PD=80 AS=0   PS=0
MN3  Q    S    gnd gnd CMOSN W=10 L=2 AD=80  PD=36 AS=0   PS=0
MN4  S    CLKB SF  gnd CMOSN W=10 L=2 AD=240 PD=68 AS=0   PS=0
MN5  QM   CLK  S   gnd CMOSN W=10 L=2 AD=220 PD=84 AS=0   PS=0
MN6  MF   QM   gnd gnd CMOSN W=10 L=2 AD=200 PD=80 AS=0   PS=0
MN7  QM   M    gnd gnd CMOSN W=10 L=2 AD=0   PD=0  AS=0   PS=0
MN8  M    CLK  MF  gnd CMOSN W=10 L=2 AD=240 PD=68 AS=0   PS=0
MN9  D    CLKB M   gnd CMOSN W=10 L=2 AD=140 PD=48 AS=0   PS=0
MN10 CLKB CLK  gnd gnd CMOSN W=10 L=2 AD=60  PD=32 AS=0   PS=0

* --- Extracted PMOS (W=20, L=2) ---
MP1  QB   Q    vdd vdd CMOSP W=20 L=2 AD=120 PD=52  AS=840 PS=244
MP2  SF   Q    vdd vdd CMOSP W=20 L=2 AD=400 PD=120 AS=0   PS=0
MP3  Q    S    vdd vdd CMOSP W=20 L=2 AD=160 PD=56  AS=0   PS=0
MP4  S    CLK  SF  vdd CMOSP W=20 L=2 AD=480 PD=88  AS=0   PS=0
MP5  QM   CLKB S   vdd CMOSP W=20 L=2 AD=440 PD=124 AS=0   PS=0
MP6  MF   QM   vdd vdd CMOSP W=20 L=2 AD=400 PD=120 AS=0   PS=0
MP7  QM   M    vdd vdd CMOSP W=20 L=2 AD=0   PD=0   AS=0   PS=0
MP8  M    CLKB MF  vdd CMOSP W=20 L=2 AD=480 PD=88  AS=0   PS=0
MP9  D    CLK  M   vdd CMOSP W=20 L=2 AD=280 PD=68  AS=0   PS=0
MP10 CLKB CLK  vdd vdd CMOSP W=20 L=2 AD=120 PD=52  AS=0   PS=0

* --- Extracted node-to-substrate & well capacitances ---
CN_QB   QB   gnd 0.217f
CN_SF   SF   gnd 0.718f
CN_MF   MF   gnd 0.649f
CN_D    D    gnd 0.522f
CN_Q    Q    gnd 1.334f
CN_S    S    gnd 0.951f
CN_QM   QM   gnd 0.958f
CN_M    M    gnd 0.951f
CN_CLKB CLKB gnd 1.946f
CN_CLK  CLK  gnd 1.748f

CW_QB   QB   vdd 0.077f
CW_SF   SF   vdd 0.291f
CW_MF   MF   vdd 0.153f
CW_D    D    vdd 0.077f
CW_Q    Q    vdd 0.206f
CW_S    S    vdd 0.121f
CW_QM   QM   vdd 0.218f
CW_M    M    vdd 0.121f
CW_CLKB CLKB vdd 0.263f
CW_CLK  CLK  vdd 0.972f

* --- Extracted inter-node coupling capacitances ---
CC1  Q    S    0.276f
CC2  QM   CLKB 0.300f
CC3  M    QM   0.276f
CC4  M    CLKB 0.487f
CC5  SF   S    0.124f
CC6  Q    SF   0.837f
CC7  QM   CLK  0.176f
CC8  CLK  CLKB 1.200f
CC9  M    CLK  0.164f
CC10 QB   Q    0.271f
CC11 MF   QM   1.313f
CC12 MF   CLKB 0.171f
CC13 M    MF   0.124f
CC14 S    CLKB 0.216f
CC15 MF   CLK  0.377f
CC16 CLK  S    0.415f
CC17 D    CLKB 0.716f
CC18 SF   CLKB 0.124f
CC19 D    CLK  0.215f

.ends DFF_PL
