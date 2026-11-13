`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.11.2026 11:43:18
// Design Name: 
// Module Name: aifes_mac_accel_tb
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

module aifes_mac_accel_tb;

    reg clk = 0;
    reg resetn = 0;

    always #5 clk = ~clk;

    // ==========================================
    // AXI4-Lite Write Interface
    // ==========================================

    reg [4:0] awaddr = 0;
    reg awvalid = 0;
    wire awready;

    reg [31:0] wdata = 0;
    reg [3:0] wstrb = 4'hF;
    reg wvalid = 0;
    wire wready;

    wire [1:0] bresp;
    wire bvalid;
    reg bready = 0;

    // ==========================================
    // AXI4-Lite Read Interface
    // ==========================================

    reg [4:0] araddr = 0;
    reg arvalid = 0;
    wire arready;

    wire [31:0] rdata;
    wire [1:0] rresp;
    wire rvalid;
    reg rready = 0;

    // ==========================================
    // AXI-Stream Interface
    // ==========================================

    wire [31:0] a_data, b_data, c_data;
    wire a_valid, b_valid, c_valid;

    reg a_ready = 1;
    reg b_ready = 1;
    reg c_ready = 1;

    reg [31:0] result_data = 0;
    reg result_valid = 0;
    wire result_ready;

    integer errors = 0;

    // ==========================================
    // DUT : Complete Accelerator IP
    // ==========================================

    aifes_mac_accel dut (

        .s00_axi_aclk(clk),
        .s00_axi_aresetn(resetn),

        .s00_axi_awaddr(awaddr),
        .s00_axi_awprot(3'b000),
        .s00_axi_awvalid(awvalid),
        .s00_axi_awready(awready),

        .s00_axi_wdata(wdata),
        .s00_axi_wstrb(wstrb),
        .s00_axi_wvalid(wvalid),
        .s00_axi_wready(wready),

        .s00_axi_bresp(bresp),
        .s00_axi_bvalid(bvalid),
        .s00_axi_bready(bready),

        .s00_axi_araddr(araddr),
        .s00_axi_arprot(3'b000),
        .s00_axi_arvalid(arvalid),
        .s00_axi_arready(arready),

        .s00_axi_rdata(rdata),
        .s00_axi_rresp(rresp),
        .s00_axi_rvalid(rvalid),
        .s00_axi_rready(rready),

        .m_axis_a_tdata(a_data),
        .m_axis_a_tvalid(a_valid),
        .m_axis_a_tready(a_ready),

        .m_axis_b_tdata(b_data),
        .m_axis_b_tvalid(b_valid),
        .m_axis_b_tready(b_ready),

        .m_axis_c_tdata(c_data),
        .m_axis_c_tvalid(c_valid),
        .m_axis_c_tready(c_ready),

        .s_axis_result_tdata(result_data),
        .s_axis_result_tvalid(result_valid),
        .s_axis_result_tready(result_ready)
    );

    // ==========================================
    // AXI Write Task
    //
    // mode = 0 : AW and W simultaneously
    // mode = 1 : AW before W
    // mode = 2 : W before AW
    //
    // Each VALID remains asserted until
    // its corresponding READY handshake.
    // ==========================================

    task axi_write_mode;
        input [4:0] addr;
        input [31:0] data;
        input integer mode;

        integer cycles;
        reg aw_done;
        reg w_done;
        reg response_seen;
        reg transaction_ok;

        begin : write_transaction

            aw_done = 0;
            w_done = 0;
            response_seen = 0;
            transaction_ok = 1;

            @(negedge clk);

            awaddr = addr;
            wdata = data;
            wstrb = 4'hF;

            awvalid = 0;
            wvalid = 0;
            bready = 0;

            if (mode == 0) begin
                $display("WRITE NORMAL addr=%h", addr);
                awvalid = 1;
                wvalid = 1;
            end
            else if (mode == 1) begin
                $display("WRITE ADDRESS FIRST addr=%h", addr);
                awvalid = 1;
            end
            else begin
                $display("WRITE DATA FIRST addr=%h", addr);
                wvalid = 1;
            end

            // ----------------------------------
            // First channel handshake
            // ----------------------------------

            cycles = 0;

            begin : first_handshake
                while (1) begin

                    @(posedge clk);

                    if (awvalid && awready)
                        aw_done = 1;

                    if (wvalid && wready)
                        w_done = 1;

                    @(negedge clk);

                    if (aw_done)
                        awvalid = 0;

                    if (w_done)
                        wvalid = 0;

                    cycles = cycles + 1;

                    if (mode == 0) begin
                        if (aw_done && w_done)
                            disable first_handshake;
                    end
                    else if (mode == 1) begin
                        if (aw_done)
                            disable first_handshake;
                    end
                    else begin
                        if (w_done)
                            disable first_handshake;
                    end

                    if (cycles >= 50) begin
                        $display("FAIL: First handshake timeout");
                        errors = errors + 1;
                        transaction_ok = 0;
                        disable first_handshake;
                    end

                end
            end

            if (!transaction_ok)
                disable write_transaction;

            // ----------------------------------
            // Delay between AW and W
            // ----------------------------------

            if (mode != 0) begin

                repeat (4) @(negedge clk);

                if (mode == 1)
                    wvalid = 1;
                else
                    awvalid = 1;

                cycles = 0;

                begin : second_handshake
                    while (!aw_done || !w_done) begin

                        @(posedge clk);

                        if (awvalid && awready)
                            aw_done = 1;

                        if (wvalid && wready)
                            w_done = 1;

                        @(negedge clk);

                        if (aw_done)
                            awvalid = 0;

                        if (w_done)
                            wvalid = 0;

                        cycles = cycles + 1;

                        if (cycles >= 50) begin
                            $display("FAIL: Second handshake timeout");
                            errors = errors + 1;
                            transaction_ok = 0;
                            disable second_handshake;
                        end

                    end
                end
            end

            if (!transaction_ok)
                disable write_transaction;

            // ----------------------------------
            // Wait for AXI write response
            // ----------------------------------

            cycles = 0;

            begin : response_wait
                while (cycles < 50) begin

                    @(negedge clk);

                    if (bvalid) begin
                        response_seen = 1;
                        disable response_wait;
                    end

                    cycles = cycles + 1;

                end
            end

            if (!response_seen) begin
                $display("FAIL: BVALID timeout addr=%h", addr);
                errors = errors + 1;
                disable write_transaction;
            end

            if (bresp !== 2'b00) begin
                $display("FAIL: BRESP=%b addr=%h",
                         bresp, addr);
                errors = errors + 1;
            end
            else begin
                $display("PASS WRITE addr=%h data=%h",
                         addr, data);
            end

            // Consume B response
            bready = 1;

            @(negedge clk);
            bready = 0;

        end
    endtask

    // ==========================================
    // AXI Read and Check Task
    // ==========================================

    task axi_read_check;
        input [4:0] addr;
        input [31:0] expected;

        reg [31:0] received;
        integer cycles;
        reg handshake_seen;
        reg response_seen;

        begin : read_transaction

            @(negedge clk);

            araddr = addr;
            arvalid = 1;
            rready = 0;

            cycles = 0;
            handshake_seen = 0;

            begin : read_address_wait
                while (cycles < 50) begin

                    @(posedge clk);

                    if (arvalid && arready)
                        handshake_seen = 1;

                    @(negedge clk);

                    if (handshake_seen) begin
                        arvalid = 0;
                        disable read_address_wait;
                    end

                    cycles = cycles + 1;

                end
            end

            if (!handshake_seen) begin
                $display("FAIL: ARREADY timeout");
                errors = errors + 1;
                arvalid = 0;
                disable read_transaction;
            end

            // Wait for read response
            cycles = 0;
            response_seen = 0;

            begin : read_response_wait
                while (cycles < 50) begin

                    @(negedge clk);

                    if (rvalid) begin
                        response_seen = 1;
                        disable read_response_wait;
                    end

                    cycles = cycles + 1;

                end
            end

            if (!response_seen) begin
                $display("FAIL: RVALID timeout");
                errors = errors + 1;
                disable read_transaction;
            end

            received = rdata;

            if (rresp !== 2'b00) begin
                $display("FAIL: RRESP=%b", rresp);
                errors = errors + 1;
            end

            if (received !== expected) begin

                $display(
                    "FAIL READ addr=%h got=%h expected=%h",
                    addr, received, expected
                );

                errors = errors + 1;

            end
            else begin

                $display(
                    "PASS READ addr=%h data=%h",
                    addr, received
                );

            end

            // Consume read response
            rready = 1;

            @(negedge clk);
            rready = 0;

        end
    endtask

    // ==========================================
    // Fake Floating-Point Result
    //
    // A = 2.0
    // B = 3.0
    // C = 4.0
    //
    // Expected result = 10.0
    // IEEE754 = 0x41200000
    // ==========================================

    initial begin

        wait(resetn);
        wait(result_ready);

        repeat (3) @(negedge clk);

        result_data = 32'h41200000;
        result_valid = 1;

        @(negedge clk);
        result_valid = 0;

    end

    // ==========================================
    // Main Test Scenario
    // ==========================================

    initial begin

        repeat (5) @(negedge clk);
        resetn = 1;

        // ----------------------------------
        // TEST 1: Normal AXI Writes
        // ----------------------------------

        $display("");
        $display("===== TEST 1: NORMAL WRITES =====");

        axi_write_mode(
            5'h00, 32'h40000000, 0
        );

        axi_write_mode(
            5'h04, 32'h40400000, 0
        );

        axi_write_mode(
            5'h08, 32'h40800000, 0
        );

        // Read back operands
        axi_read_check(
            5'h00, 32'h40000000
        );

        axi_read_check(
            5'h04, 32'h40400000
        );

        axi_read_check(
            5'h08, 32'h40800000
        );

        // ----------------------------------
        // TEST 2: MAC Start
        // ----------------------------------

        $display("");
        $display("===== TEST 2: MAC EXECUTION =====");

        axi_write_mode(
            5'h10, 32'h00000001, 0
        );

        wait(result_ready);
        wait(!result_ready);

        axi_read_check(
            5'h0C, 32'h41200000
        );

        axi_read_check(
            5'h14, 32'h00000001
        );

        // Clear START
        axi_write_mode(
            5'h10, 32'h00000000, 0
        );

        // ----------------------------------
        // TEST 3: Address Before Data
        // ----------------------------------

        $display("");
        $display("===== TEST 3: ADDRESS FIRST =====");

        axi_write_mode(
            5'h00, 32'h3F800000, 1
        );

        axi_read_check(
            5'h00, 32'h3F800000
        );

        // ----------------------------------
        // TEST 4: Data Before Address
        // ----------------------------------

        $display("");
        $display("===== TEST 4: DATA FIRST =====");

        axi_write_mode(
            5'h04, 32'h40000000, 2
        );

        axi_read_check(
            5'h04, 32'h40000000
        );

        // ----------------------------------
        // Final Result
        // ----------------------------------

        $display("");
        $display("===== FINAL RESULT =====");

        if (errors == 0)
            $display("TEST PASSED: Complete IP");
        else
            $display("TEST FAILED: %0d errors", errors);

        #50;
        $finish;

    end

    // ==========================================
    // Global Timeout
    // ==========================================

    initial begin

        #100000;

        $display("TEST FAILED: Global Timeout");
        $finish;

    end

endmodule
