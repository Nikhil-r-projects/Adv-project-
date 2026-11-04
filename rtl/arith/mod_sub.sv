// ============================================================================
// File: rtl/arith/mod_sub.sv
// Module: mod_sub
// Author: Person 2 — Modular Arithmetic Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Modular Subtractor modulo Q = 3329.
//   Computes result = (a - b) mod Q for 0 <= a, b < Q.
//
// Mathematical Operation:
//   if (a >= b) result = a - b
//   else        result = (a + Q) - b
//   Result is strictly in [0, Q-1] with zero negative underflows.
//
// Timing & Latency:
//   - Combinational (0-cycle latency) when REGISTERED = 0.
//   - Registered (1-cycle latency) when REGISTERED = 1.
// ============================================================================

`timescale 1ns / 1ps

module mod_sub #(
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

    logic [WIDTH:0]   diff_add_q;
    logic [WIDTH-1:0] diff_direct;
    logic [WIDTH-1:0] res_comb;

    always_comb begin
        diff_direct = a - b;
        diff_add_q  = ({1'b0, a} + Q) - {1'b0, b};
        res_comb    = (a >= b) ? diff_direct : diff_add_q[WIDTH-1:0];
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
