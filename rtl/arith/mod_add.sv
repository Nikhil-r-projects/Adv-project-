// ============================================================================
// File: rtl/arith/mod_add.sv
// Module: mod_add
// Author: Person 2 — Modular Arithmetic Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Modular Adder modulo Q = 3329.
//   Computes result = (a + b) mod Q for 0 <= a, b < Q.
//
// Mathematical Operation:
//   sum_raw = a + b (in range [0, 2*Q - 2] = [0, 6656])
//   if (sum_raw >= Q) result = sum_raw - Q
//   else              result = sum_raw
//   Result is strictly in [0, Q-1] with zero division or modulo operators.
//
// Timing & Latency:
//   - Combinational (0-cycle latency) when REGISTERED = 0.
//   - Registered (1-cycle latency) when REGISTERED = 1.
// ============================================================================

`timescale 1ns / 1ps

module mod_add #(
    parameter int Q          = 3329,
    parameter int WIDTH      = 12,
    parameter bit REGISTERED = 1'b0
)(
    input  logic             clk,
    input  logic             rst,
    input  logic             valid_in,
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    output logic             valid_out,
    output logic [WIDTH-1:0] result
);

    logic [WIDTH:0]   sum_raw;
    logic [WIDTH-1:0] sum_sub;
    logic [WIDTH-1:0] res_comb;

    always_comb begin
        sum_raw  = {1'b0, a} + {1'b0, b};
        sum_sub  = sum_raw - Q;
        res_comb = (sum_raw >= Q) ? sum_sub : sum_raw[WIDTH-1:0];
    end

    generate
        if (REGISTERED) begin : g_reg
            always_ff @(posedge clk) begin
                if (rst) begin
                    valid_out <= 1'b0;
                    result    <= '0;
                end else begin
                    valid_out <= valid_in;
                    result    <= res_comb;
                end
            end
        end else begin : g_comb
            assign valid_out = valid_in;
            assign result    = res_comb;
        end
    endgenerate

endmodule
