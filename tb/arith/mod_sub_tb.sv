// ============================================================================
// File: tb/arith/mod_sub_tb.sv
// Testbench: mod_sub_tb
// Author: Person 2 — Modular Arithmetic Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Self-checking unit testbench for mod_sub.sv.
//   Verifies exact computation result = (a - b) mod Q across boundaries,
//   negative underflow wraparound (a < b), and 500 random cases.
// ============================================================================

`timescale 1ns / 1ps

module mod_sub_tb;

    localparam int Q     = 3329;
    localparam int WIDTH = 12;

    logic             clk;
    logic             rst;
    logic             valid_in;
    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             valid_out;
    logic [WIDTH-1:0] result;

    int pass_count  = 0;
    int error_count = 0;

    mod_sub #(
        .Q         (Q),
        .WIDTH     (WIDTH),
        .REGISTERED(1'b0)
    ) dut (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in),
        .a        (a),
        .b        (b),
        .valid_out(valid_out),
        .result   (result)
    );

    task automatic check_sub(input [WIDTH-1:0] val_a, input [WIDTH-1:0] val_b, input string test_name);
        logic [WIDTH-1:0] expected_res;
        expected_res = (val_a >= val_b) ? (val_a - val_b) : (val_a + Q - val_b);

        a        = val_a;
        b        = val_b;
        valid_in = 1'b1;
        #5;

        if (result !== expected_res) begin
            $display("[FAIL] %s: a=%0d, b=%0d -> Got %0d, Expected %0d",
                     test_name, val_a, val_b, result, expected_res);
            error_count++;
        end else begin
            pass_count++;
        end
    endtask

    initial begin
        $display("==================================================");
        $display("Starting mod_sub_tb verification...");
        $display("==================================================");

        clk      = 1'b0;
        rst      = 1'b0;
        valid_in = 1'b0;
        a        = '0;
        b        = '0;
        #10;

        check_sub(12'd0, 12'd0, "TC1: Zero - Zero");
        check_sub(12'd500, 12'd0, "TC2: Positive non-zero");
        check_sub(12'd500, 12'd500, "TC3: Equal operands");
        check_sub(12'd100, 12'd500, "TC4: Negative underflow wraparound (100 - 500)");
        check_sub(12'd0, 12'd1, "TC5: 0 - 1 -> Q-1");
        check_sub(12'd0, 12'd3328, "TC6: 0 - (Q-1) -> 1");
        check_sub(12'd3328, 12'd0, "TC7: (Q-1) - 0 -> Q-1");

        for (int i = 0; i < 500; i++) begin
            logic [WIDTH-1:0] ra, rb;
            ra = $urandom_range(0, Q - 1);
            rb = $urandom_range(0, Q - 1);
            check_sub(ra, rb, $sformatf("TC_RAND_%0d", i));
        end

        $display("==================================================");
        $display("mod_sub_tb Summary: Passed=%0d, Failed=%0d", pass_count, error_count);
        $display("==================================================");

        if (error_count == 0) begin
            $display(">> MODULAR SUBTRACTOR TEST PASSED <<");
        end else begin
            $display(">> MODULAR SUBTRACTOR TEST FAILED <<");
            $fatal(1, "Errors detected in mod_sub!");
        end
        $finish;
    end

endmodule
