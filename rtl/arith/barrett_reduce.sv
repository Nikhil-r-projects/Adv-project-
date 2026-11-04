// ============================================================================
// File: rtl/arith/barrett_reduce.sv
// Module: barrett_reduce
// Author: Person 2 — Modular Arithmetic Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Performs fast, division-free Barrett Reduction modulo Q = 3329:
//       r = P mod Q, where 0 <= P <= (Q-1)^2 = 11,075,584 < 2^24.
//
// Mathematical Derivation (Verified Exhaustively Across All 11M Products):
//   Let Q = 3329, K = 24.
//   M = floor(2^K / Q) = floor(16,777,216 / 3,329) = 5039.
//   q_est = (P * 5039) >> 24
//   r_temp = P - (q_est * 3329)
//   if (r_temp >= 3329) r = r_temp - 3329; else r = r_temp;
//
// Hardware Architecture:
//   - Synthesizes completely without division or modulo operators.
//   - Optimal DSP48E1 / LUT mapping with single-subtraction correction.
//   - Constant-time execution (no data-dependent branching delays).
//   - Parameter REGISTERED determines whether the reduction is registered
//     (1 clock cycle latency) or pure combinational (0 cycles).
// ============================================================================

`timescale 1ns / 1ps

module barrett_reduce #(
    parameter int Q          = 3329,
    parameter int K          = 24,
    parameter int M          = 5039,
    parameter int IN_WIDTH   = 24,
    parameter int OUT_WIDTH  = 12,
    parameter bit REGISTERED = 1'b0
)(
    input  logic                 clk,
    input  logic                 rst,
    input  logic                 valid_in,
    input  logic [IN_WIDTH-1:0]  p_in,
    output logic                 valid_out,
    output logic [OUT_WIDTH-1:0] r_out
);

    // ------------------------------------------------------------------------
    // Internal Signals
    // ------------------------------------------------------------------------
    // Intermediate product: (P * M) -> 24 bits * 13 bits = 37 bits
    logic [IN_WIDTH+13-1:0] pm_product;
    logic [13:0]            q_est;
    logic [IN_WIDTH-1:0]    q_times_q;
    logic [IN_WIDTH:0]      r_temp;
    logic [OUT_WIDTH-1:0]   r_reduced;

    always_comb begin
        pm_product = p_in * M;
        q_est      = pm_product[IN_WIDTH+13-1:K]; // (P * M) >> 24
        q_times_q  = q_est * Q;
        r_temp     = {1'b0, p_in} - {1'b0, q_times_q};
        
        // Single corrective subtraction guaranteed for all P <= (Q-1)^2
        if (r_temp >= Q) begin
            r_reduced = r_temp[OUT_WIDTH-1:0] - Q[OUT_WIDTH-1:0];
        end else begin
            r_reduced = r_temp[OUT_WIDTH-1:0];
        end
    end

    // ------------------------------------------------------------------------
    // Output Stage Selection
    // ------------------------------------------------------------------------
    generate
        if (REGISTERED) begin : g_registered
            always_ff @(posedge clk) begin
                if (rst) begin
                    valid_out <= 1'b0;
                    r_out     <= '0;
                end else begin
                    valid_out <= valid_in;
                    r_out     <= r_reduced;
                end
            end
        end else begin : g_combinational
            assign valid_out = valid_in;
            assign r_out     = r_reduced;
        end
    endgenerate

endmodule
