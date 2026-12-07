// ============================================================================
// File: tb/ntt/ntt_controller_tb.sv
// Testbench: ntt_controller_tb
// Author: Person 1 — NTT Architecture Engineer
// Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
//
// Description:
//   Self-checking verification testbench for ntt_controller.sv.
//   Runs the controller twice: forward NTT (FIPS 203 Algorithm 9) and
//   inverse NTT (FIPS 203 Algorithm 10). For each direction it verifies:
//     - Clean reset and idle state behavior
//     - Start assertion and busy flag behavior
//     - Exact progression through all 7 stages (0 to 6)
//     - Execution of all 896 butterflies without skip or duplication
//     - Exactness of all 896 (mem_addr_a, mem_addr_b, twiddle_addr) triplets
//     - 1-cycle done pulse upon completion and return to IDLE
//
//   Written in plain SystemVerilog (no unpacked structs, no fork/join_any) so
//   it runs on Icarus Verilog, Verilator and Vivado xsim alike.
// ============================================================================

`timescale 1ns / 1ps

module ntt_controller_tb;

    localparam int NUM_STAGES = 7;
    localparam int ADDR_WIDTH = 8;
    localparam int TOTAL_BF   = 896;
    localparam int TIMEOUT    = 5000;
    localparam time CLK_PERIOD = 10ns;

    logic                  clk;
    logic                  rst;
    logic                  start;
    logic                  inverse;
    logic                  busy;
    logic                  done;

    logic [ADDR_WIDTH-1:0] mem_addr_a;
    logic [ADDR_WIDTH-1:0] mem_addr_b;
    logic                  mem_we;
    logic [6:0]            twiddle_addr;

    logic                  bfly_valid_in;
    logic                  bfly_valid_out;
    logic [2:0]            stage_out;
    logic [6:0]            bfly_cnt_out;
    logic                  inverse_out;

    int error_count   = 0;
    int total_checked = 0;

    // Golden schedule of 896 butterflies (parallel arrays for tool portability)
    int g_addr_a  [TOTAL_BF];
    int g_addr_b  [TOTAL_BF];
    int g_twiddle [TOTAL_BF];
    int g_stage   [TOTAL_BF];
    int g_bfly    [TOTAL_BF];

    // Instantiate DUT
    ntt_controller #(
        .NUM_STAGES(NUM_STAGES),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) dut (
        .clk           (clk),
        .rst           (rst),
        .start         (start),
        .inverse       (inverse),
        .busy          (busy),
        .done          (done),
        .mem_addr_a    (mem_addr_a),
        .mem_addr_b    (mem_addr_b),
        .mem_we        (mem_we),
        .twiddle_addr  (twiddle_addr),
        .bfly_valid_in (bfly_valid_in),
        .bfly_valid_out(bfly_valid_out),
        .stage_out     (stage_out),
        .bfly_cnt_out  (bfly_cnt_out),
        .inverse_out   (inverse_out)
    );

    // Clock Generation
    initial begin
        clk = 1'b0;
        forever #(CLK_PERIOD / 2) clk = ~clk;
    end

    // Butterfly response model (1-cycle registered latency)
    always @(posedge clk) begin
        if (rst) bfly_valid_out <= 1'b0;
        else     bfly_valid_out <= bfly_valid_in;
    end

    // Build the FIPS 203 golden schedule
    //   inv = 0 : Algorithm 9,  len = 128 -> 2, k = 1 -> 127
    //   inv = 1 : Algorithm 10, len = 2 -> 128, k = 127 -> 1
    task automatic build_golden(input bit inv);
        int idx;
        int k;
        int len;
        idx = 0;
        k   = inv ? 127 : 1;
        for (int s = 0; s < NUM_STAGES; s++) begin
            len = inv ? (2 << s) : (128 >> s);
            for (int st = 0; st < 256; st += 2 * len) begin
                for (int j = st; j < st + len; j++) begin
                    g_addr_a[idx]  = j;
                    g_addr_b[idx]  = j + len;
                    g_twiddle[idx] = k;
                    g_stage[idx]   = s;
                    g_bfly[idx]    = idx % 128;
                    idx++;
                end
                k = inv ? k - 1 : k + 1;
            end
        end
    endtask

    // Run one full transform schedule and check every write-back
    task automatic run_schedule(input bit inv, input string label);
        int observed;
        int cycles;
        int errs_before;
        observed    = 0;
        cycles      = 0;
        errs_before = error_count;

        build_golden(inv);

        // Pulse start
        @(posedge clk);
        start   <= 1'b1;
        inverse <= inv;
        @(posedge clk);
        start   <= 1'b0;
        inverse <= ~inv;   // direction must stay latched even if the input changes
        #1;
        if (busy !== 1'b1) begin
            $display("[FAIL] %s: busy not asserted after start", label);
            error_count++;
        end
        if (inverse_out !== inv) begin
            $display("[FAIL] %s: inverse_out=%b, expected %b", label, inverse_out, inv);
            error_count++;
        end

        // Check every butterfly while its result is written back
        // (each iteration samples 1 ns after a rising edge, so no races)
        while (done !== 1'b1 && cycles <= TIMEOUT) begin
            if (mem_we === 1'b1) begin
                if (observed >= TOTAL_BF) begin
                    $display("[FAIL] %s: more than %0d write operations!", label, TOTAL_BF);
                    error_count++;
                end else if (mem_addr_a   !== g_addr_a[observed][7:0] ||
                             mem_addr_b   !== g_addr_b[observed][7:0] ||
                             twiddle_addr !== g_twiddle[observed][6:0] ||
                             stage_out    !== g_stage[observed][2:0] ||
                             bfly_cnt_out !== g_bfly[observed][6:0]) begin
                    if (error_count - errs_before < 5) begin
                        $display("[FAIL] %s: mismatch at butterfly %0d", label, observed);
                        $display("       Expected: stage=%0d bfly=%0d a=%0d b=%0d tw=%0d",
                                 g_stage[observed], g_bfly[observed], g_addr_a[observed],
                                 g_addr_b[observed], g_twiddle[observed]);
                        $display("       Observed: stage=%0d bfly=%0d a=%0d b=%0d tw=%0d",
                                 stage_out, bfly_cnt_out, mem_addr_a, mem_addr_b, twiddle_addr);
                    end
                    error_count++;
                    observed++;
                end else begin
                    observed++;
                end
            end
            @(posedge clk);
            #1;
            cycles++;
        end
        if (cycles > TIMEOUT) begin
            $display("[FATAL] %s: controller timed out", label);
            error_count++;
        end

        $display("[INFO] %s: done after %0d cycles, %0d butterflies checked", label, cycles, observed);

        // done must be a single-cycle pulse and busy must drop
        @(posedge clk);
        #1;
        if (done !== 1'b0) begin
            $display("[FAIL] %s: done did not deassert after 1 cycle", label);
            error_count++;
        end
        if (busy !== 1'b0) begin
            $display("[FAIL] %s: busy remained high after done", label);
            error_count++;
        end
        if (observed !== TOTAL_BF) begin
            $display("[FAIL] %s: expected %0d butterflies, observed %0d", label, TOTAL_BF, observed);
            error_count++;
        end
        total_checked += observed;

        if (error_count == errs_before)
            $display("[PASS] %s: all %0d butterfly address/twiddle triplets correct", label, TOTAL_BF);
    endtask

    // Main Test Sequence
    initial begin
        $display("==================================================");
        $display("Starting ntt_controller_tb verification...");
        $display("==================================================");

        rst     = 1'b1;
        start   = 1'b0;
        inverse = 1'b0;
        repeat (3) @(posedge clk);
        rst = 1'b0;
        @(posedge clk);
        #1;
        if (busy !== 1'b0 || done !== 1'b0) begin
            $display("[FAIL] Controller not in IDLE after reset! busy=%b, done=%b", busy, done);
            error_count++;
        end

        run_schedule(1'b0, "Forward NTT (Alg. 9)");
        run_schedule(1'b1, "Inverse NTT (Alg. 10)");
        run_schedule(1'b0, "Forward NTT again (mode switch back)");

        $display("==================================================");
        $display("ntt_controller_tb Summary: Butterflies = %0d/%0d, Errors = %0d",
                 total_checked, 3 * TOTAL_BF, error_count);
        $display("==================================================");

        if (error_count == 0) begin
            $display(">> NTT CONTROLLER TEST PASSED <<");
        end else begin
            $display(">> NTT CONTROLLER TEST FAILED <<");
            $fatal(1, "Controller verification encountered errors!");
        end
        $finish;
    end

endmodule
