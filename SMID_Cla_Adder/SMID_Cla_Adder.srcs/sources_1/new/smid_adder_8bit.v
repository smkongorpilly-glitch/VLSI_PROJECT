`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.11.2026 17:03:33
// Design Name: 
// Module Name: smid_adder_8bit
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


module simd_adder_8bit(
input [7:0] A,
input [7:0] B,
input CIN,
input SIMD_MODE,
output [7:0] SUM,
output COUT,
output COUT_L0
    );
    wire [3:0] sum_lower;
    wire[3:0] sum_upper;
    wire carry_lower;
    wire carry_upper_in;
    assign carry_upper_in=carry_lower &(~SIMD_MODE);
    cla_4bit CLA_LOWER(
    .A(A[3:0]),
    .B(B[3:0]),
    .CIN(CIN),
    .SUM(sum_lower),
    .COUT(carry_lower)
    );
    cla_4bit CLA_UPPER(
    .A(A[7:4]),
    .B(B[7:4]),
    .CIN(carry_upper_in),
    .SUM(sum_upper),
    .COUT(COUT)
    );
    assign SUM={sum_upper,sum_lower};
    assign COUT_L0=carry_lower;
    
endmodule
