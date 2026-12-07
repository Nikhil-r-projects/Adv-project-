// ============================================================================
// File: rtl/ntt/butterfly.sv
// Module: butterfly
// Author: Person 1 — NTT Architecture Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Configurable radix-2 butterfly supporting both transforms of FIPS 203:
//
//   mode = 0 : Cooley-Tukey (CT) butterfly, forward NTT (Algorithm 9)
//       t     = (b_in * zeta_in) mod Q
//       a_out = (a_in + t) mod Q
//       b_out = (a_in - t) mod Q
//
//   mode = 1 : Gentleman-Sande (GS) butterfly, inverse NTT (Algorithm 10)
//       a_out = (a_in + b_in) * s  mod Q      (s = 3303 if scale_en else 1)
//       b_out = (b_in - a_in) * zeta_in mod Q
//     The final 128^-1 = 3303 scaling of Algorithm 10 is folded into the last
//     INTT stage: the controller asserts scale_en and supplies zeta*3303 as
//     zeta_in, so no extra pass over memory is needed.
//
// Submodules Instantiated:
//   - mod_mul: Modular multiplier (Person 2 interface)
//   - mod_add: Modular adder      (Person 2 interface)
//   - mod_sub: Modular subtractor (Person 2 interface)
//
// Timing & Latency:
//   - Assumes mod_mul has 1 clock cycle latency (valid_in -> valid_out = 1 cycle).
//   - Pipelining: a_in is delayed by 1 clock cycle to align with mod_mul output t.
//   - Both modes have the same latency, so the controller schedule is shared.
//   - Parameter REGISTER_OUTPUT:
//       0: Combinational add/sub after multiplier (total latency = 1 cycle).
//       1: Registered add/sub outputs (total latency = 2 cycles).
//   - valid_out pulses high when a_out and b_out are valid.
//
// Reset / Control Convention:
//   - Synchronous active-high reset (rst).
// ============================================================================

`timescale 1ns / 1ps

module butterfly #(
    parameter int Q               = 3329,
    parameter int WIDTH           = 12,
    parameter bit REGISTER_OUTPUT = 1'b0
)(
    input  logic                 clk,
    input  logic                 rst,

    input  logic                 valid_in,
    input  logic [WIDTH-1:0]     a_in,
    input  logic [WIDTH-1:0]     b_in,
    input  logic [WIDTH-1:0]     zeta_in,
    input  logic                 mode,      // 0 = CT (NTT), 1 = GS (INTT)
    input  logic                 scale_en,  // GS only: multiply a_out by 128^-1

    output logic                 valid_out,
    output logic [WIDTH-1:0]     a_out,
    output logic [WIDTH-1:0]     b_out
);

    // ------------------------------------------------------------------------
    // Internal Signals & Pipeline Registers
    // ------------------------------------------------------------------------
    logic [WIDTH-1:0] a_pipe;
    logic             mul_valid_out;
    logic [WIDTH-1:0] t_mul;

    logic [WIDTH-1:0] add_res;
    logic [WIDTH-1:0] sub_res;
    logic             add_valid_out;
    logic             sub_valid_out;

    // Gentleman-Sande (inverse) pre-multiply stage
    localparam logic [WIDTH-1:0] N_INV = WIDTH'(3303); // 128^-1 mod 3329
    logic [WIDTH-1:0] gs_sum;      // a_in + b_in
    logic [WIDTH-1:0] gs_diff;     // b_in - a_in
    logic [WIDTH-1:0] mul_a_op;    // multiplier operand (b_in or gs_diff)
    logic [WIDTH-1:0] gs_a_mul;    // (a_in + b_in) * {1 | 3303}
    logic             mode_pipe;

    // Delay a_in and mode by 1 clock cycle to match mod_mul latency
    always_ff @(posedge clk) begin
        if (rst) begin
            a_pipe    <= '0;
            mode_pipe <= 1'b0;
        end else if (valid_in) begin
            a_pipe    <= a_in;
            mode_pipe <= mode;
        end
    end

    mod_add #(
        .Q    (Q),
        .WIDTH(WIDTH)
    ) u_gs_add (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in),
        .a        (a_in),
        .b        (b_in),
        .valid_out(),
        .result   (gs_sum)
    );

    mod_sub #(
        .Q    (Q),
        .WIDTH(WIDTH)
    ) u_gs_sub (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in),
        .a        (b_in),
        .b        (a_in),
        .valid_out(),
        .result   (gs_diff)
    );

    assign mul_a_op = mode ? gs_diff : b_in;

    // ------------------------------------------------------------------------
    // Modular Multiplier Instance:
    //   CT: t = (b_in * zeta_in) mod Q
    //   GS: b_out = ((b_in - a_in) * zeta_in) mod Q
    // ------------------------------------------------------------------------
    mod_mul #(
        .Q    (Q),
        .WIDTH(WIDTH)
    ) u_mod_mul (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in),
        .a        (mul_a_op),
        .b        (zeta_in),
        .valid_out(mul_valid_out),
        .result   (t_mul)
    );

    // ------------------------------------------------------------------------
    // Scaling Multiplier (GS only): a_out = (a_in + b_in) * {1 | 128^-1} mod Q
    // ------------------------------------------------------------------------
    mod_mul #(
        .Q    (Q),
        .WIDTH(WIDTH)
    ) u_scale_mul (
        .clk      (clk),
        .rst      (rst),
        .valid_in (valid_in & mode),
        .a        (gs_sum),
        .b        (scale_en ? N_INV : WIDTH'(1)),
        .valid_out(),
        .result   (gs_a_mul)
    );

    // ------------------------------------------------------------------------
    // Modular Adder Instance: a_out = (a_pipe + t_mul) mod Q
    // ------------------------------------------------------------------------
    mod_add #(
        .Q    (Q),
        .WIDTH(WIDTH)
    ) u_mod_add (
        .clk      (clk),
        .rst      (rst),
        .valid_in (mul_valid_out),
        .a        (a_pipe),
        .b        (t_mul),
        .valid_out(add_valid_out),
        .result   (add_res)
    );

    // ------------------------------------------------------------------------
    // Modular Subtractor Instance: b_out = (a_pipe - t_mul) mod Q
    // ------------------------------------------------------------------------
    mod_sub #(
        .Q    (Q),
        .WIDTH(WIDTH)
    ) u_mod_sub (
        .clk      (clk),
        .rst      (rst),
        .valid_in (mul_valid_out),
        .a        (a_pipe),
        .b        (t_mul),
        .valid_out(sub_valid_out),
        .result   (sub_res)
    );

    // ------------------------------------------------------------------------
    // Mode Output Mux
    // ------------------------------------------------------------------------
    logic [WIDTH-1:0] a_res;
    logic [WIDTH-1:0] b_res;
    assign a_res = mode_pipe ? gs_a_mul : add_res;
    assign b_res = mode_pipe ? t_mul    : sub_res;

    // ------------------------------------------------------------------------
    // Output Stage Selection
    // ------------------------------------------------------------------------
    generate
        if (REGISTER_OUTPUT) begin : g_reg_out
            always_ff @(posedge clk) begin
                if (rst) begin
                    valid_out <= 1'b0;
                    a_out     <= '0;
                    b_out     <= '0;
                end else begin
                    valid_out <= mul_valid_out;
                    if (mul_valid_out) begin
                        a_out <= a_res;
                        b_out <= b_res;
                    end
                end
            end
        end else begin : g_comb_out
            assign valid_out = mul_valid_out;
            assign a_out     = a_res;
            assign b_out     = b_res;
        end
    endgenerate

endmodule
