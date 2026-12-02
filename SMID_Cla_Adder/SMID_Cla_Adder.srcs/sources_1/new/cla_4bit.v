`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.11.2026 16:56:02
// Design Name: 
// Module Name: cla_4bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module cla_4bit(
input [3:0] A,
input [3:0] B,
input CIN,
output [3:0] SUM,
output COUT
    );
    wire [3:0] P;
    wire [3:0] G;
    wire C1,C2,C3,C4;
    assign P=A^B;
    assign G=A&B;
    assign C1=G[0] | (P[0] & CIN);
    assign C2=G[1] | (P[1] & G[0] )| (P[1] & P[0] & CIN);
    assign C3= G[2] | (P[2] & G[1] )| (P[2] & P[1] & G[0])| (P[2] & P[1] & P[0] & CIN);
    assign C4=G[3] | (P[3] & G[2] )| (P[3] & P[2] &G[1])|(P[3] & P[2] & P[1] & G[0]) |(P[3] & P[2] & P[1] & P[0] & CIN);
    assign SUM[0]= P[0] ^ CIN;
    assign SUM[1] = P[1] ^ C1;
    assign SUM[2] =P[2] ^ C2;
    assign SUM[3]= P[3] ^ C3;
    assign COUT=C4;
endmodule
