
`timescale 1 ns / 1 ps

	module aifes_mac_accel #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface S00_AXI
		parameter integer C_S00_AXI_DATA_WIDTH	= 32,
		parameter integer C_S00_AXI_ADDR_WIDTH	= 5
	)
	(
		// Users to add ports here
        
        output wire [31:0] m_axis_a_tdata,
        output wire        m_axis_a_tvalid,
        input  wire        m_axis_a_tready,
        
        // Operande B
        output wire [31:0] m_axis_b_tdata,
        output wire        m_axis_b_tvalid,
        input  wire        m_axis_b_tready,
        
        // Operande C (accumulateur)
        output wire [31:0] m_axis_c_tdata,
        output wire        m_axis_c_tvalid,
        input  wire        m_axis_c_tready,
        
        // Resultat du calcul
        input  wire [31:0] s_axis_result_tdata,
        input  wire        s_axis_result_tvalid,
        output wire        s_axis_result_tready,
        
		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface S00_AXI
		input wire  s00_axi_aclk,
		input wire  s00_axi_aresetn,
		input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr,
		input wire [2 : 0] s00_axi_awprot,
		input wire  s00_axi_awvalid,
		output wire  s00_axi_awready,
		input wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata,
		input wire [(C_S00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb,
		input wire  s00_axi_wvalid,
		output wire  s00_axi_wready,
		output wire [1 : 0] s00_axi_bresp,
		output wire  s00_axi_bvalid,
		input wire  s00_axi_bready,
		input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr,
		input wire [2 : 0] s00_axi_arprot,
		input wire  s00_axi_arvalid,
		output wire  s00_axi_arready,
		output wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata,
		output wire [1 : 0] s00_axi_rresp,
		output wire  s00_axi_rvalid,
		input wire  s00_axi_rready
	);
	
	wire [31:0] operand_a;
    wire [31:0] operand_b;
    wire [31:0] operand_c;
    
    wire [31:0] mac_result;
    wire mac_done;
    wire start_cmd;
        
// Instantiation of Axi Bus Interface S00_AXI
	aifes_mac_accel_slave_lite_v1_0_S00_AXI # ( 
		.C_S_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
		.C_S_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH)
	) aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst (
		.S_AXI_ACLK(s00_axi_aclk),
		.S_AXI_ARESETN(s00_axi_aresetn),
		.S_AXI_AWADDR(s00_axi_awaddr),
		.S_AXI_AWPROT(s00_axi_awprot),
		.S_AXI_AWVALID(s00_axi_awvalid),
		.S_AXI_AWREADY(s00_axi_awready),
		.S_AXI_WDATA(s00_axi_wdata),
		.S_AXI_WSTRB(s00_axi_wstrb),
		.S_AXI_WVALID(s00_axi_wvalid),
		.S_AXI_WREADY(s00_axi_wready),
		.S_AXI_BRESP(s00_axi_bresp),
		.S_AXI_BVALID(s00_axi_bvalid),
		.S_AXI_BREADY(s00_axi_bready),
		.S_AXI_ARADDR(s00_axi_araddr),
		.S_AXI_ARPROT(s00_axi_arprot),
		.S_AXI_ARVALID(s00_axi_arvalid),
		.S_AXI_ARREADY(s00_axi_arready),
		.S_AXI_RDATA(s00_axi_rdata),
		.S_AXI_RRESP(s00_axi_rresp),
		.S_AXI_RVALID(s00_axi_rvalid),
		.S_AXI_RREADY(s00_axi_rready),
        .operand_a(operand_a),
        .operand_b(operand_b),
        .operand_c(operand_c),
        .start_cmd(start_cmd),
        .mac_result(mac_result),
        .mac_done(mac_done)
	);

	// Add user logic here

    controller controller_inst (
        .clk(s00_axi_aclk),
        .resetn(s00_axi_aresetn),
        .operand_a(operand_a),
        .operand_b(operand_b),
        .operand_c(operand_c),
        .start(start_cmd),
        .result(mac_result),
        .done(mac_done),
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

	// User logic ends

	endmodule
