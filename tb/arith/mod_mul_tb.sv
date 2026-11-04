// ============================================================================
// File: tb/arith/mod_mul_tb.sv
// Testbench: mod_mul_tb
// Author: Person 2 — Modular Arithmetic Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Self-checking unit testbench for mod_mul.sv with Barrett reduction.
//   Verifies 1-clock-cycle registered latency, edge boundaries,
//   and 500 randomized product cases against integer reference (a*b) % Q.
// ============================================================================

`timescale 1ns / 1ps

module mod_mul_tb;

    localparam int Q     = 3329;
    localparam int WIDTH = 12;
    localparam time CLK_PERIOD = 10ns;

    logic             clk;
    logic             rst;
    logic             valid_in;
    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             valid_out;
    logic [WIDTH-1:0] result;

    int pass_count  = 0;
    int error_count = 0;

    // Instantiate production mod_mul
    mod_mul #(
        .Q    (Q),
        .WIDTH(WIDTH)
    ) dut (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in),
        .a        (a),
        .b        (b),
        .valid_out(valid_out),
        .result   (result)
    );

    initial begin
        clk = 1'b0;
        forever #(CLK_PERIOD / 2) clk = ~clk;
    end

    task automatic check_mul(input [WIDTH-1:0] val_a, input [WIDTH-1:0] val_b, input string test_name);
        logic [WIDTH-1:0] expected_res;
        expected_res = ((longint'(val_a) * longint'(val_b)) % Q);

        @(posedge clk);
        valid_in <= 1'b1;
        a        <= val_a;
        b        <= val_b;

        @(posedge clk);
        valid_in <= 1'b0;
        a        <= '0;
        b        <= '0;

        #1; // inspect registered output
        if (!valid_out) begin
            $display("[FAIL] %s: valid_out not asserted!", test_name);
            error_count++;
        end else if (result !== expected_res) begin
            $display("[FAIL] %s: a=%0d, b=%0d -> Got %0d, Expected %0d",
                     test_name, val_a, val_b, result, expected_res);
            error_count++;
        end else begin
            pass_count++;
        end
    endtask

    initial begin
        $display("==================================================");
        $display("Starting mod_mul_tb verification...");
        $display("==================================================");

        rst      = 1'b1;
        valid_in = 1'b0;
        a        = '0;
        b        = '0;
        repeat (3) @(posedge clk);
        rst      = 1'b0;
        @(posedge clk);

        check_mul(12'd0, 12'd0, "TC1: Zero * Zero");
        check_mul(12'd1000, 12'd0, "TC2: Val * Zero");
        check_mul(12'd1234, 12'd1, "TC3: Identity Val * 1");
        check_mul(12'd3328, 12'd3328, "TC4: Max (Q-1)*(Q-1)");
        check_mul(12'd100, 12'd1729, "TC5: Twiddle 1729");
        check_mul(12'd2500, 12'd2580, "TC6: Twiddle 2580");

        for (int i = 0; i < 500; i++) begin
            logic [WIDTH-1:0] ra, rb;
            ra = $urandom_range(0, Q - 1);
            rb = $urandom_range(0, Q - 1);
            check_mul(ra, rb, $sformatf("TC_RAND_%0d", i));
        end

        $display("==================================================");
        $display("mod_mul_tb Summary: Passed=%0d, Failed=%0d", pass_count, error_count);
        $display("==================================================");

        if (error_count == 0) begin
            $display(">> MODULAR MULTIPLIER TEST PASSED <<");
        end else begin
            $display(">> MODULAR MULTIPLIER TEST FAILED <<");
            $fatal(1, "Errors detected in mod_mul!");
        end
        $finish;
    end

endmodule
