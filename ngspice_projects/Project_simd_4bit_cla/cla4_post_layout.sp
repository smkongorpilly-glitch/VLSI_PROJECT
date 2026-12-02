* Post-layout 4-bit CLA subcircuit converted directly from Magic cla_4_bit.spice
* Requires .option scale=0.09u in the top-level netlist.
* Preserves all 276 extracted MOSFETs (W, L, AD, PD, AS, PS) and 105 extracted capacitances.
* Model mapping: nfet -> CMOSN, pfet -> CMOSP; all N-wells -> vdd; Gnd -> gnd.

.subckt CLA4_PL A0 A1 A2 A3 B0 B1 B2 B3 Cin S0 S1 S2 S3 Cout vdd gnd
M1000 sc_a_174_0 sc_a_136_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=6560 ps=3192
M1001 sc_a_494_n340 sc_a_456_n340 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1002 sc_a_392_n340 sc_a_174_n340 sc_a_392_n284 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=280 ps=68
M1003 sc_a_19_n996 sc_a_8_n624 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1004 sc_a_494_n340 sc_a_456_n340 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=14720 ps=5632
M1005 gnd sc_a_642_n1020 sc_a_690_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=90 ps=38
M1006 sc_a_174_n1020 sc_a_136_n1020 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1007 sc_a_642_n1020 sc_a_494_n340 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1008 vdd P0 sc_a_328_n624 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1009 sc_a_667_n964 P3 vdd vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1010 sc_a_72_0 sc_a_46_0 sc_a_72_56 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=280 ps=68
M1011 gnd sc_a_211_n996 sc_a_200_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=140 ps=48
M1012 gnd sc_a_83_n996 sc_a_72_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=140 ps=48
M1013 sc_a_110_n1020 sc_a_72_n1020 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1014 sc_a_8_n680 P3 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1015 sc_a_19_n996 sc_a_8_n624 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1016 sc_a_402_n1020 sc_a_110_0 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1017 vdd G0 sc_a_136_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1018 gnd sc_a_302_n340 sc_a_456_n340 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=140 ps=48
M1019 sc_a_8_n624 G2 sc_a_8_n680 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1020 sc_a_328_0 sc_a_174_0 sc_a_328_56 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=280 ps=68
M1021 sc_a_456_n340 sc_a_302_n340 sc_a_456_n284 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=280 ps=68
M1022 sc_a_238_n680 sc_a_200_n624 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1023 sc_a_8_n624 P3 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1024 gnd P3 sc_a_616_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1025 vdd sc_a_494_n340 sc_a_690_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=180 ps=58
M1026 sc_a_430_0 sc_a_392_0 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1027 sc_a_136_n340 sc_a_110_n340 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1028 sc_a_200_0 P1 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1029 sc_a_8_n1020 G3 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1030 sc_a_174_n1020 sc_a_136_n1020 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1031 sc_a_200_n680 sc_a_110_n680 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1032 sc_a_136_n284 sc_a_110_n340 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1033 vdd G2 sc_a_8_n624 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1034 sc_a_72_n1020 sc_a_83_n996 sc_a_72_n964 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=280 ps=68
M1035 sc_a_238_n680 sc_a_200_n624 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1036 S3 sc_a_494_n340 sc_a_667_n1020 gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=80 ps=36
M1037 sc_a_402_n1020 sc_a_110_0 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1038 vdd P2 sc_a_496_n1020 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1039 sc_a_427_n964 P1 vdd vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1040 sc_a_200_n624 P1 sc_a_200_n680 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1041 sc_a_110_n1020 sc_a_72_n1020 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1042 sc_a_72_n964 sc_a_46_n1020 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1043 sc_a_200_n624 sc_a_110_n680 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1044 sc_a_136_0 P1 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1045 gnd sc_a_522_n1020 sc_a_570_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=90 ps=38
M1046 sc_a_366_n340 sc_a_328_n340 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1047 sc_a_570_n964 sc_a_496_n1020 S2 vdd CMOSP w=20 l=2
+  ad=180 pd=58 as=220 ps=62
M1048 sc_a_136_n1020 sc_a_147_n996 sc_a_136_n964 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=280 ps=68
M1049 sc_a_72_56 G0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1050 sc_a_366_0 sc_a_328_0 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1051 sc_a_366_n340 sc_a_328_n340 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1052 vdd P1 sc_a_200_n624 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1053 vdd sc_a_110_0 sc_a_450_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=180 ps=58
M1054 sc_a_328_n680 sc_a_238_n680 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1055 sc_a_667_n1020 P3 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1056 gnd sc_a_46_n340 sc_a_328_n340 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=140 ps=48
M1057 sc_a_136_56 P1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1058 sc_a_302_0 sc_a_264_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1059 sc_a_328_n340 sc_a_46_n340 sc_a_328_n284 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=280 ps=68
M1060 sc_a_328_n624 sc_a_238_n680 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1061 gnd P2 sc_a_496_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1062 sc_a_328_56 G1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1063 sc_a_110_n680 sc_a_72_n624 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1064 sc_a_46_n340 sc_a_8_n284 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1065 sc_a_690_n1020 sc_a_616_n1020 S3 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1066 sc_a_392_n680 sc_a_366_n680 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1067 sc_a_46_n340 sc_a_8_n284 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1068 sc_a_238_0 sc_a_200_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1069 S2 sc_a_522_n1020 sc_a_547_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1070 sc_a_8_56 P0 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1071 sc_a_456_n340 sc_a_430_n340 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1072 S2 sc_a_430_0 sc_a_547_n1020 gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=80 ps=36
M1073 sc_a_200_n1020 sc_a_174_n1020 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1074 sc_a_430_0 sc_a_392_0 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1075 sc_a_8_n340 P2 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1076 sc_a_282_n1020 Cin gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1077 Cout sc_a_200_n1020 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1078 sc_a_330_n964 sc_a_256_n1020 S0 vdd CMOSP w=20 l=2
+  ad=180 pd=58 as=220 ps=62
M1079 sc_a_456_n284 sc_a_430_n340 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1080 sc_a_110_n680 sc_a_72_n624 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1081 sc_a_8_n284 P2 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1082 sc_a_282_n1020 Cin vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1083 vdd P1 sc_a_376_n1020 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1084 sc_a_392_n624 sc_a_366_n680 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1085 sc_a_83_n996 sc_a_136_n624 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1086 sc_a_8_n284 G1 sc_a_8_n340 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1087 gnd sc_a_402_n1020 sc_a_450_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=90 ps=38
M1088 sc_a_72_n624 P2 sc_a_72_n680 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1089 vdd G1 sc_a_8_n284 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1090 sc_a_238_n340 sc_a_200_n284 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1091 sc_a_328_0 G1 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1092 sc_a_392_56 sc_a_366_0 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1093 sc_a_238_n340 sc_a_200_n284 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1094 sc_a_547_n1020 P2 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1095 sc_a_200_n340 sc_a_110_n340 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1096 sc_a_72_n680 P3 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1097 sc_a_83_n996 sc_a_136_n624 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1098 sc_a_200_56 P1 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1099 sc_a_200_n284 sc_a_110_n340 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1100 vdd P2 sc_a_72_n624 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1101 sc_a_136_n624 G1 sc_a_136_n680 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1102 sc_a_136_n964 sc_a_110_n1020 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1103 vdd P0 sc_a_200_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1104 S0 sc_a_282_n1020 sc_a_307_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1105 sc_a_264_56 Cin sc_a_264_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1106 sc_a_200_n284 P0 sc_a_200_n340 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1107 sc_a_264_n624 G0 sc_a_264_n680 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1108 sc_a_392_0 sc_a_302_0 sc_a_392_56 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1109 sc_a_110_0 sc_a_72_0 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1110 vdd P0 sc_a_200_n284 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1111 sc_a_72_n624 P3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1112 sc_a_147_n996 sc_a_264_n624 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1113 sc_a_570_n1020 sc_a_496_n1020 S2 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1114 sc_a_264_0 sc_a_238_0 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1115 gnd sc_a_46_0 sc_a_72_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=140 ps=48
M1116 vdd G1 sc_a_136_n624 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1117 gnd sc_a_19_n996 sc_a_8_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1118 sc_a_211_n996 sc_a_392_n624 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1119 sc_a_264_n680 sc_a_238_n680 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1120 sc_a_8_0 P0 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1121 S1 sc_a_110_0 sc_a_427_n1020 gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=80 ps=36
M1122 sc_a_328_n340 G2 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1123 vdd G0 sc_a_264_n624 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1124 sc_a_522_n1020 sc_a_430_0 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1125 sc_a_200_56 P0 sc_a_200_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1126 sc_a_147_n996 sc_a_264_n624 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1127 sc_a_72_n1020 sc_a_46_n1020 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1128 vdd P3 sc_a_616_n1020 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1129 sc_a_72_0 G0 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1130 sc_a_328_n284 G2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1131 sc_a_547_n964 P2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1132 sc_a_264_n624 sc_a_238_n680 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1133 gnd P1 sc_a_376_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1134 gnd sc_a_282_n1020 sc_a_330_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=90 ps=38
M1135 sc_a_211_n996 sc_a_392_n624 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1136 sc_a_8_56 Cin sc_a_8_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1137 sc_a_690_n964 sc_a_616_n1020 S3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1138 sc_a_392_n624 Cin sc_a_392_n680 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1139 sc_a_642_n1020 sc_a_494_n340 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1140 sc_a_110_n340 sc_a_72_n284 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1141 sc_a_427_n1020 P1 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1142 sc_a_110_n340 sc_a_72_n284 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1143 gnd sc_a_147_n996 sc_a_136_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=140 ps=48
M1144 vdd sc_a_430_0 sc_a_570_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1145 sc_a_392_n340 sc_a_366_n340 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1146 vdd Cin sc_a_264_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1147 sc_a_392_n284 sc_a_366_n340 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1148 sc_a_136_56 G0 sc_a_136_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1149 vdd Cin sc_a_392_n624 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1150 sc_a_46_0 sc_a_8_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1151 sc_a_46_n1020 sc_a_8_n1020 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1152 sc_a_174_n340 sc_a_136_n284 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1153 sc_a_450_n1020 sc_a_376_n1020 S1 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1154 sc_a_302_0 sc_a_264_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1155 sc_a_307_n964 P0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1156 sc_a_8_n964 G3 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1157 sc_a_174_n340 sc_a_136_n284 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1158 sc_a_72_n284 P1 sc_a_72_n340 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1159 sc_a_110_0 sc_a_72_0 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1160 vdd P1 sc_a_72_n284 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1161 S0 Cin sc_a_307_n1020 gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=80 ps=36
M1162 S3 sc_a_642_n1020 sc_a_667_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1163 sc_a_136_n680 sc_a_110_n680 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1164 sc_a_450_n964 sc_a_376_n1020 S1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1165 sc_a_72_n340 P2 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1166 sc_a_8_n1020 sc_a_19_n996 sc_a_8_n964 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1167 sc_a_72_n284 P2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1168 Cout sc_a_200_n1020 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1169 gnd sc_a_302_0 sc_a_392_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=140 ps=48
M1170 gnd P0 sc_a_256_n1020 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1171 vdd Cin sc_a_330_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1172 sc_a_136_n284 G0 sc_a_136_n340 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1173 vdd G0 sc_a_136_n284 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1174 sc_a_136_n624 sc_a_110_n680 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1175 sc_a_200_n964 sc_a_174_n1020 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1176 vdd Cin sc_a_8_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1177 sc_a_522_n1020 sc_a_430_0 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1178 sc_a_264_n284 Cin sc_a_264_n340 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1179 sc_a_302_n340 sc_a_264_n284 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1180 sc_a_307_n1020 P0 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1181 sc_a_238_0 sc_a_200_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1182 sc_a_366_n680 sc_a_328_n624 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1183 sc_a_264_56 sc_a_238_0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1184 vdd Cin sc_a_264_n284 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1185 sc_a_302_n340 sc_a_264_n284 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1186 sc_a_136_n1020 sc_a_110_n1020 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1187 sc_a_46_n1020 sc_a_8_n1020 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1188 sc_a_430_n340 sc_a_392_n340 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1189 sc_a_392_0 sc_a_366_0 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1190 sc_a_264_n340 sc_a_238_n340 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1191 sc_a_200_n1020 sc_a_211_n996 sc_a_200_n964 vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1192 sc_a_264_n284 sc_a_238_n340 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1193 sc_a_430_n340 sc_a_392_n340 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1194 sc_a_174_0 sc_a_136_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1195 sc_a_46_0 sc_a_8_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1196 sc_a_366_0 sc_a_328_0 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1197 sc_a_366_n680 sc_a_328_n624 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1198 S1 sc_a_402_n1020 sc_a_427_n964 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1199 gnd sc_a_174_0 sc_a_328_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1200 sc_a_330_n1020 sc_a_256_n1020 S0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1201 sc_a_328_n624 P0 sc_a_328_n680 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1202 gnd sc_a_174_n340 sc_a_392_n340 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1203 vdd P0 sc_a_256_n1020 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1204 pg_a_680_56 B3 pg_a_680_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1205 pg_a_603_56 A3 vdd vdd CMOSP w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1206 pg_a_626_56 pg_a_552_0 P3 vdd CMOSP w=20 l=2
+  ad=180 pd=58 as=220 ps=62
M1207 G1 pg_a_312_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1208 P1 B1 pg_a_235_0 gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=80 ps=36
M1209 P2 B2 pg_a_419_0 gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=80 ps=36
M1210 P2 pg_a_394_0 pg_a_419_56 vdd CMOSP w=20 l=2
+  ad=220 pd=62 as=160 ps=56
M1211 pg_a_26_0 B0 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1212 vdd A1 pg_a_184_0 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1213 pg_a_258_0 pg_a_184_0 P1 gnd CMOSN w=10 l=2
+  ad=90 pd=38 as=0 ps=0
M1214 G2 pg_a_496_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1215 G3 pg_a_680_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1216 vdd B3 pg_a_680_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1217 pg_a_210_0 B1 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1218 vdd B1 pg_a_312_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1219 P0 pg_a_26_0 pg_a_51_56 vdd CMOSP w=20 l=2
+  ad=220 pd=62 as=160 ps=56
M1220 vdd B2 pg_a_442_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=180 ps=58
M1221 gnd A3 pg_a_552_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1222 G3 pg_a_680_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1223 gnd A1 pg_a_184_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1224 gnd pg_a_210_0 pg_a_258_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1225 gnd A2 pg_a_368_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1226 pg_a_419_56 A2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1227 pg_a_442_56 pg_a_368_0 P2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1228 pg_a_578_0 B3 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1229 pg_a_128_56 B0 pg_a_128_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1230 pg_a_312_56 B1 pg_a_312_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=140 ps=48
M1231 pg_a_210_0 B1 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1232 vdd A3 pg_a_552_0 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1233 pg_a_312_0 A1 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1234 vdd B0 pg_a_74_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=180 ps=58
M1235 pg_a_312_56 A1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1236 pg_a_680_56 A3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1237 pg_a_496_0 A2 gnd gnd CMOSN w=10 l=2
+  ad=140 pd=48 as=0 ps=0
M1238 pg_a_603_0 A3 gnd gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1239 pg_a_680_0 A3 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1240 vdd A0 pg_a_0_0 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1241 G0 pg_a_128_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1242 gnd A0 pg_a_0_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=70 ps=34
M1243 pg_a_74_0 pg_a_0_0 P0 gnd CMOSN w=10 l=2
+  ad=90 pd=38 as=110 ps=42
M1244 P1 pg_a_210_0 pg_a_235_56 vdd CMOSP w=20 l=2
+  ad=220 pd=62 as=160 ps=56
M1245 pg_a_26_0 B0 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1246 pg_a_51_56 A0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1247 pg_a_74_56 pg_a_0_0 P0 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1248 gnd pg_a_26_0 pg_a_74_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1249 vdd B0 pg_a_128_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=280 ps=68
M1250 P3 B3 pg_a_603_0 gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1251 G1 pg_a_312_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1252 G2 pg_a_496_56 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1253 pg_a_51_0 A0 gnd gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
M1254 G0 pg_a_128_56 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1255 pg_a_442_0 pg_a_368_0 P2 gnd CMOSN w=10 l=2
+  ad=90 pd=38 as=0 ps=0
M1256 pg_a_626_0 pg_a_552_0 P3 gnd CMOSN w=10 l=2
+  ad=90 pd=38 as=0 ps=0
M1257 vdd B1 pg_a_258_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=180 ps=58
M1258 P3 pg_a_578_0 pg_a_603_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1259 pg_a_235_56 A1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1260 pg_a_394_0 B2 vdd vdd CMOSP w=20 l=2
+  ad=140 pd=54 as=0 ps=0
M1261 pg_a_578_0 B3 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1262 pg_a_258_56 pg_a_184_0 P1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1263 vdd A2 pg_a_368_0 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=140 ps=54
M1264 pg_a_394_0 B2 gnd gnd CMOSN w=10 l=2
+  ad=70 pd=34 as=0 ps=0
M1265 pg_a_496_56 A2 vdd vdd CMOSP w=20 l=2
+  ad=280 pd=68 as=0 ps=0
M1266 gnd pg_a_578_0 pg_a_626_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1267 pg_a_128_56 A0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1268 vdd B2 pg_a_496_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1269 P0 B0 pg_a_51_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1270 gnd pg_a_394_0 pg_a_442_0 gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1271 pg_a_128_0 A0 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1272 vdd B3 pg_a_626_56 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1273 pg_a_235_0 A1 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1274 pg_a_419_0 A2 gnd gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1275 pg_a_496_56 B2 pg_a_496_0 gnd CMOSN w=10 l=2
+  ad=80 pd=36 as=0 ps=0
C0 sc_a_302_n340 sc_a_238_n340 10.58f
C1 Cin G0 16.27f
C2 sc_a_110_n680 sc_a_110_n1020 7.39f
C3 P3 G0 2.08f
C4 P0 G2 8.48f
C5 vdd sc_a_110_0 4.44f
C6 sc_a_46_n1020 sc_a_110_n1020 7.42f
C7 sc_a_366_n680 sc_a_238_n680 5.41f
C8 P2 P1 30.36f
C9 P3 P2 22.47f
C10 sc_a_430_n340 sc_a_302_n340 9.47f
C11 S1 S2 3.90f
C12 P0 G3 17.09f
C13 sc_a_238_0 sc_a_302_0 9.85f
C14 A2 A3 4.32f
C15 sc_a_302_0 sc_a_366_0 9.26f
C16 B2 B3 8.88f
C17 sc_a_110_n680 sc_a_238_n340 6.28f
C18 S1 S0 4.89f
C19 sc_a_238_n680 sc_a_174_n1020 6.64f
C20 gnd B0 4.74f
C21 sc_a_110_n340 sc_a_174_n340 11.67f
C22 P3 sc_a_46_n340 6.87f
C23 Cin sc_a_430_0 2.88f
C24 sc_a_238_0 sc_a_46_n340 4.92f
C25 sc_a_238_n680 sc_a_110_n680 6.41f
C26 sc_a_46_0 P2 6.79f
C27 Cout S0 5.88f
C28 B2 B1 10.19f
C29 S2 S3 2.91f
C30 P0 P1 31.01f
C31 sc_a_174_0 sc_a_366_0 9.14f
C32 G3 G2 13.94f
C33 G1 G2 25.30f
C34 vdd G3 5.60f
C35 gnd sc_a_110_0 2.87f
C36 sc_a_366_n340 sc_a_174_n340 10.03f
C37 sc_a_110_0 sc_a_430_0 6.34f
C38 A2 A1 2.80f
C39 sc_a_430_n340 sc_a_110_n340 9.34f
C40 Cout Cin 4.21f
C41 Cin sc_a_494_n340 4.49f
C42 P3 sc_a_46_0 7.28f
C43 B0 B1 11.50f
C44 sc_a_46_n340 sc_a_366_n340 9.90f
C45 G1 G0 27.32f
C46 sc_a_174_0 sc_a_46_0 10.94f
C47 sc_a_494_n340 sc_a_430_0 2.27f
C48 S3 sc_a_46_n1020 2.29f
C49 vdd Cin 6.33f
C50 B0 A3 5.84f
C51 sc_a_174_n1020 sc_a_110_n1020 7.05f
C52 B3 gnd 8.66f
C53 A3 gnd 4.96f
C54 B2 gnd 8.91f
C55 A2 gnd 4.08f
C56 B1 gnd 9.16f
C57 A1 gnd 3.20f
C58 B0 gnd 9.42f
C59 A0 gnd 2.31f
C60 vdd gnd 23.72f
C61 S3 gnd 2.75f
C62 S2 gnd 3.18f
C63 S1 gnd 3.61f
C64 S0 gnd 4.04f
C65 Cout gnd 3.99f
C66 sc_a_174_n1020 gnd 13.09f
C67 sc_a_110_n1020 gnd 12.62f
C68 sc_a_46_n1020 gnd 12.26f
C69 G3 gnd 17.67f
C70 sc_a_211_n996 gnd 4.32f
C71 sc_a_147_n996 gnd 4.03f
C72 sc_a_83_n996 gnd 3.97f
C73 sc_a_19_n996 gnd 3.97f
C74 sc_a_366_n680 gnd 12.38f
C75 sc_a_238_n680 gnd 15.55f
C76 sc_a_110_n680 gnd 17.22f
C77 P3 gnd 14.09f
C78 sc_a_494_n340 gnd 9.98f
C79 sc_a_302_n340 gnd 11.52f
C80 sc_a_430_n340 gnd 10.84f
C81 sc_a_174_n340 gnd 12.11f
C82 sc_a_366_n340 gnd 11.09f
C83 sc_a_46_n340 gnd 12.82f
C84 G2 gnd 17.81f
C85 sc_a_238_n340 gnd 13.15f
C86 sc_a_110_n340 gnd 16.19f
C87 P2 gnd 39.35f
* C88 gnd gnd 26.02f (omitted: same-node gnd-to-Gnd cap)
C89 sc_a_430_0 gnd 13.14f
C90 sc_a_110_0 gnd 15.20f
C91 vdd gnd 16.41f
C92 sc_a_302_0 gnd 10.30f
C93 sc_a_366_0 gnd 9.85f
C94 sc_a_174_0 gnd 10.95f
C95 G1 gnd 19.81f
C96 sc_a_238_0 gnd 11.30f
C97 P1 gnd 29.18f
C98 sc_a_46_0 gnd 12.31f
C99 G0 gnd 19.89f
C100 Cin gnd 23.76f
C101 P0 gnd 28.76f
C102 vdd gnd 23.72f
C103 vdd gnd 23.72f
C104 vdd gnd 23.72f
C105 vdd gnd 23.72f
.ends CLA4_PL
