`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.11.2026 16:28:23
// Design Name: 
// Module Name: tb_simd_adder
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



module tb_simd_adder;

    reg [7:0] A;
    reg [7:0] B;
    reg CIN;
    reg SIMD_MODE;

    wire [7:0] SUM;
    wire COUT;
    wire COUT_L0;

    reg [8:0] expected8;
    reg [4:0] expected_lo;
    reg [4:0] expected_hi;

    integer i;
    integer errors;

    // DUT instantiation
    simd_adder_8bit DUT (
        .A(A),
        .B(B),
        .CIN(CIN),
        .SIMD_MODE(SIMD_MODE),
        .SUM(SUM),
        .COUT(COUT),
        .COUT_L0(COUT_L0)
    );

    // Test normal 8-bit mode
    task test_8bit;
    begin
        SIMD_MODE = 0;

        expected8 = {1'b0,A} + {1'b0,B} + CIN;
        expected_lo =
            {1'b0,A[3:0]} + {1'b0,B[3:0]} + CIN;

        #10;

        if ({COUT,SUM} !== expected8) begin
            $display("FAIL 8-bit: A=%h B=%h CIN=%b",
                     A, B, CIN);
            errors = errors + 1;
        end
        else if (COUT_L0 !== expected_lo[4]) begin
            $display("FAIL lower carry: A=%h B=%h",
                     A, B);
            errors = errors + 1;
        end
        else begin
            $display("PASS 8-bit: A=%h B=%h CIN=%b SUM=%h COUT=%b",
                     A, B, CIN, SUM, COUT);
        end
    end
    endtask

    // Test independent 4-bit SIMD mode
    task test_4bit;
    begin
        SIMD_MODE = 1;

        expected_lo =
            {1'b0,A[3:0]} + {1'b0,B[3:0]} + CIN;

        expected_hi =
            {1'b0,A[7:4]} + {1'b0,B[7:4]};

        #10;

        if (SUM[3:0] !== expected_lo[3:0] ||
            SUM[7:4] !== expected_hi[3:0] ||
            COUT_L0 !== expected_lo[4] ||
            COUT !== expected_hi[4]) begin

            $display("FAIL SIMD: A=%h B=%h CIN=%b",
                     A, B,CIN);
            errors = errors + 1;
        end
        else begin
            $display("PASS SIMD: A=%h B=%h CIN=%b SUM=%h",
                     A, B, CIN, SUM);
        end
    end
    endtask

    initial begin

        errors = 0;

        $display("================================");
        $display("SIMD ADDER TESTBENCH STARTED");
        $display("================================");

        // Test 1: All zeros
        A = 8'h00; B = 8'h00; CIN = 0;
        test_8bit;
        test_4bit;

        // Test 2: All ones
        A = 8'hFF; B = 8'hFF; CIN = 1;
        test_8bit;
        test_4bit;

        // Test 3: Maximum carry propagation
        A = 8'hFF; B = 8'h00; CIN = 1;
        test_8bit;
        test_4bit;

        // Test 4: Alternating patterns
        A = 8'hAA; B = 8'h55; CIN = 1;
        test_8bit;
        test_4bit;

        // Test 5: Carry across block boundary
        A = 8'h0F; B = 8'h01; CIN = 0;
        test_8bit;

        // Test 6: Carry isolation in SIMD mode
        A = 8'h0F; B = 8'h01; CIN = 1;
        test_4bit;

        // Test 7: Upper block carry
        A = 8'hF0; B = 8'h10; CIN = 0;
        test_8bit;
        test_4bit;

        // Test 8: Independent carries
        A = 8'hFF; B = 8'h01; CIN = 0;
        test_4bit;

        // Test 9: Random test vectors
        for (i = 0; i < 1000; i = i + 1) begin

            A = $random;
            B = $random;
            CIN = $random;

            test_8bit;
            test_4bit;

        end

        $display("================================");
        $display("SIMULATION COMPLETED");
        $display("TOTAL ERRORS = %0d", errors);
        $display("================================");

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("SOME TESTS FAILED");

        $finish;

    end

endmodule
 