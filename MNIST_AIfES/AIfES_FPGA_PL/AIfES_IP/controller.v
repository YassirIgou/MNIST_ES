`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.11.2026 11:16:42
// Design Name: 
// Module Name: controller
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

module controller (
    input  wire        clk,
    input  wire        resetn,

    input  wire        start,
    input  wire [31:0] operand_a,
    input  wire [31:0] operand_b,
    input  wire [31:0] operand_c,

    output reg  [31:0] result,
    output reg         done,

    output wire [31:0] m_axis_a_tdata,
    output wire        m_axis_a_tvalid,
    input  wire        m_axis_a_tready,

    output wire [31:0] m_axis_b_tdata,
    output wire        m_axis_b_tvalid,
    input  wire        m_axis_b_tready,

    output wire [31:0] m_axis_c_tdata,
    output wire        m_axis_c_tvalid,
    input  wire        m_axis_c_tready,

    input  wire [31:0] s_axis_result_tdata,
    input  wire        s_axis_result_tvalid,
    output wire        s_axis_result_tready
);

    localparam IDLE = 2'd0;
    localparam SEND = 2'd1;
    localparam WAIT_RESULT = 2'd2;
    localparam DONE = 2'd3;

    reg [1:0] state;

    reg [31:0] a_latched;
    reg [31:0] b_latched;
    reg [31:0] c_latched;

    reg a_sent;
    reg b_sent;
    reg c_sent;

    assign m_axis_a_tdata = a_latched;
    assign m_axis_b_tdata = b_latched;
    assign m_axis_c_tdata = c_latched;

    assign m_axis_a_tvalid = (state == SEND) && !a_sent;
    assign m_axis_b_tvalid = (state == SEND) && !b_sent;
    assign m_axis_c_tvalid = (state == SEND) && !c_sent;

    assign s_axis_result_tready = (state == WAIT_RESULT);

    wire a_transfer = m_axis_a_tvalid && m_axis_a_tready;
    wire b_transfer = m_axis_b_tvalid && m_axis_b_tready;
    wire c_transfer = m_axis_c_tvalid && m_axis_c_tready;

    always @(posedge clk) begin
        if (!resetn) begin
            state <= IDLE;
            a_sent <= 1'b0;
            b_sent <= 1'b0;
            c_sent <= 1'b0;
            a_latched <= 32'd0;
            b_latched <= 32'd0;
            c_latched <= 32'd0;
            result <= 32'd0;
            done <= 1'b0;
        end
        else begin
            case (state)

                IDLE: begin
                    if (start) begin
                        a_latched <= operand_a;
                        b_latched <= operand_b;
                        c_latched <= operand_c;
                        a_sent <= 1'b0;
                        b_sent <= 1'b0;
                        c_sent <= 1'b0;
                        done <= 1'b0;
                        state <= SEND;
                    end
                end

                SEND: begin
                    if (a_transfer)
                        a_sent <= 1'b1;

                    if (b_transfer)
                        b_sent <= 1'b1;

                    if (c_transfer)
                        c_sent <= 1'b1;

                    if ((a_sent || a_transfer) &&
                        (b_sent || b_transfer) &&
                        (c_sent || c_transfer))
                        state <= WAIT_RESULT;
                end

                WAIT_RESULT: begin
                    if (s_axis_result_tvalid &&
                        s_axis_result_tready) begin
                        result <= s_axis_result_tdata;
                        done <= 1'b1;
                        state <= DONE;
                    end
                end

                DONE: begin
                    if (!start)
                        state <= IDLE;
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule
