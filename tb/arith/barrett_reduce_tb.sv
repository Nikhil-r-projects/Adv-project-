// ============================================================================
// File: tb/arith/barrett_reduce_tb.sv
// Testbench: barrett_reduce_tb
// Author: Person 2 — Modular Arithmetic Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Self-checking unit testbench for barrett_reduce.sv.
//   Verifies exact reduction r = P mod 3329 across:
//     - P = 0, 1, 2, Q-1, Q, Q+1, 2Q, 3Q
//     - Upper boundary P = (Q-1)^2 = 11,075,584
//     - 500+ randomized products with automatic scoreboard PASS/FAIL.
// ============================================================================

`timescale 1ns / 1ps

module barrett_reduce_tb;

    localparam int Q         = 3329;
    localparam int IN_WIDTH  = 24;
    localparam int OUT_WIDTH = 12;

    logic                 clk;
    logic                 rst;
    logic                 valid_in;
    logic [IN_WIDTH-1:0]  p_in;
    logic                 valid_out;
    logic [OUT_WIDTH-1:0] r_out;

    int pass_count  = 0;
    int error_count = 0;

    // Instantiate DUT (Combinational configuration)
    barrett_reduce #(
        .Q         (Q),
        .K         (24),
        .M         (5039),
        .IN_WIDTH  (IN_WIDTH),
        .OUT_WIDTH (OUT_WIDTH),
        .REGISTERED(1'b0)
    ) dut (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in),
        .p_in     (p_in),
        .valid_out(valid_out),
        .r_out    (r_out)
    );

    task automatic check_barrett(input [IN_WIDTH-1:0] test_p, input string test_name);
        logic [OUT_WIDTH-1:0] expected_r;
        expected_r = (test_p % Q);
        
        p_in     = test_p;
        valid_in = 1'b1;
        #5; // combinational settle

        if (r_out !== expected_r) begin
            $display("[FAIL] %s: P=%0d -> Got %0d, Expected %0d", test_name, test_p, r_out, expected_r);
            error_count++;
        end else begin
            pass_count++;
        end
    endtask

    initial begin
        $display("==================================================");
        $display("Starting barrett_reduce_tb verification...");
        $display("==================================================");

        clk      = 1'b0;
        rst      = 1'b0;
        valid_in = 1'b0;
        p_in     = '0;
        #10;

        // Specific test cases
        check_barrett(24'd0, "TC1: Zero");
        check_barrett(24'd1, "TC2: Identity 1");
        check_barrett(24'd3328, "TC3: Q - 1");
        check_barrett(24'd3329, "TC4: Modulus Q");
        check_barrett(24'd3330, "TC5: Q + 1");
        check_barrett(24'd6658, "TC6: 2 * Q");
        check_barrett(24'd9987, "TC7: 3 * Q");
        check_barrett(24'd11075584, "TC8: Max Product (Q-1)^2");

        // 500 Random cases
        for (int i = 0; i < 500; i++) begin
            logic [IN_WIDTH-1:0] rand_p;
            rand_p = $urandom_range(0, 11075584);
            check_barrett(rand_p, $sformatf("TC_RAND_%0d", i));
        end

        $display("==================================================");
        $display("barrett_reduce_tb Summary: Passed=%0d, Failed=%0d", pass_count, error_count);
        $display("==================================================");

        if (error_count == 0) begin
            $display(">> BARRETT REDUCTION TEST PASSED <<");
        end else begin
            $display(">> BARRETT REDUCTION TEST FAILED <<");
            $fatal(1, "Errors detected in barrett_reduce!");
        end
        $finish;
    end

endmodule
