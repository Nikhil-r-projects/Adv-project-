// ============================================================================
// File: rtl/arith/mod_mul.sv
// Module: mod_mul
// Author: Person 2 — Modular Arithmetic Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   High-Performance Modular Multiplier modulo Q = 3329.
//   Computes result = (a * b) mod Q using hardware Barrett Reduction.
//
// Hardware Architecture:
//   - Instantiates production barrett_reduce module.
//   - Intermediate product: 12-bit x 12-bit = 24-bit product.
//   - Exactly 1 clock cycle registered latency (matches Person 1 frozen interface).
//   - Synthesizes directly into FPGA DSP48E1 slices without division/modulo.
//   - Constant-time execution with valid_in / valid_out handshake.
// ============================================================================

`timescale 1ns / 1ps

module mod_mul #(
    parameter int Q     = 3329,
    parameter int WIDTH = 12
)(
    input  logic                 clk,
    input  logic                 rst,
    input  logic                 valid_in,
    input  logic [WIDTH-1:0]     a,
    input  logic [WIDTH-1:0]     b,
    output logic                 valid_out,
    output logic [WIDTH-1:0]     result
);

    // 24-bit intermediate product
    logic [2*WIDTH-1:0] prod_comb;
    logic [WIDTH-1:0]   reduced_comb;

    // Multiplication
    assign prod_comb = a * b;

    // Fast Division-Free Barrett Reduction Instance
    barrett_reduce #(
        .Q         (Q),
        .K         (24),
        .M         (5039),
        .IN_WIDTH  (2*WIDTH),
        .OUT_WIDTH (WIDTH),
        .REGISTERED(1'b0) // Combinational reduction, registered at module output
    ) u_barrett (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in),
        .p_in     (prod_comb),
        .valid_out(),
        .r_out    (reduced_comb)
    );

    // 1-Cycle Registered Output Stage
    always_ff @(posedge clk) begin
        if (rst) begin
            valid_out <= 1'b0;
            result    <= '0;
        end else begin
            valid_out <= valid_in;
            if (valid_in) begin
                result <= reduced_comb;
            end else begin
                result <= '0;
            end
        end
    end

endmodule
