`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.11.2026 11:38:39
// Design Name: 
// Module Name: controller_tb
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

module controller_tb;

    reg clk = 0;
    reg resetn = 0;
    reg start = 0;

    reg [31:0] operand_a = 0;
    reg [31:0] operand_b = 0;
    reg [31:0] operand_c = 0;

    wire [31:0] result;
    wire done;

    wire [31:0] m_axis_a_tdata;
    wire m_axis_a_tvalid;
    reg  m_axis_a_tready = 1;

    wire [31:0] m_axis_b_tdata;
    wire m_axis_b_tvalid;
    reg  m_axis_b_tready = 1;

    wire [31:0] m_axis_c_tdata;
    wire m_axis_c_tvalid;
    reg  m_axis_c_tready = 1;

    reg [31:0] s_axis_result_tdata = 0;
    reg s_axis_result_tvalid = 0;
    wire s_axis_result_tready;

    always #5 clk = ~clk;

    controller dut (
        .clk(clk),
        .resetn(resetn),
        .start(start),

        .operand_a(operand_a),
        .operand_b(operand_b),
        .operand_c(operand_c),

        .result(result),
        .done(done),

        .m_axis_a_tdata(m_axis_a_tdata),
        .m_axis_a_tvalid(m_axis_a_tvalid),
        .m_axis_a_tready(m_axis_a_tready),

        .m_axis_b_tdata(m_axis_b_tdata),
        .m_axis_b_tvalid(m_axis_b_tvalid),
        .m_axis_b_tready(m_axis_b_tready),

        .m_axis_c_tdata(m_axis_c_tdata),
        .m_axis_c_tvalid(m_axis_c_tvalid),
        .m_axis_c_tready(m_axis_c_tready),

        .s_axis_result_tdata(s_axis_result_tdata),
        .s_axis_result_tvalid(s_axis_result_tvalid),
        .s_axis_result_tready(s_axis_result_tready)
    );

    initial begin
        repeat (5) @(negedge clk);
        resetn = 1;

        // A = 2.0, B = 3.0, C = 4.0
        @(negedge clk);
        operand_a = 32'h40000000;
        operand_b = 32'h40400000;
        operand_c = 32'h40800000;
        start = 1;

        // Attendre que le controleur accepte
        // les trois operandes
        wait(m_axis_a_tvalid &&
             m_axis_b_tvalid &&
             m_axis_c_tvalid);

        @(negedge clk);
        start = 0;

        wait(s_axis_result_tready);

        // Simuler le resultat du Floating-Point IP
        @(negedge clk);
        s_axis_result_tdata = 32'h41200000;
        s_axis_result_tvalid = 1;

        @(negedge clk);
        s_axis_result_tvalid = 0;

        wait(done);

        if (result == 32'h41200000)
            $display("TEST PASSED: Result = 10.0");
        else
            $display("TEST FAILED: Result incorrect");

        #20;
        $finish;
    end

    initial begin
        #10000;
        $display("TEST FAILED: Timeout");
        $finish;
    end

endmodule
