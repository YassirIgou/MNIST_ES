
`timescale 1 ns / 1 ps

	module aifes_mac_accel_slave_lite_v1_0_S00_AXI #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line

		// Width of S_AXI data bus
		parameter integer C_S_AXI_DATA_WIDTH	= 32,
		// Width of S_AXI address bus
		parameter integer C_S_AXI_ADDR_WIDTH	= 5
	)
	(
		// Users to add ports here

        output wire [31:0] operand_a,
        output wire [31:0] operand_b,
        output wire [31:0] operand_c,
        
        output wire start_cmd,
        
        input wire [31:0] mac_result,
        input wire mac_done,
        
		// User ports ends
		// Do not modify the ports beyond this line

		// Global Clock Signal
		input wire  S_AXI_ACLK,
		// Global Reset Signal. This Signal is Active LOW
		input wire  S_AXI_ARESETN,
		// Write address (issued by master, acceped by Slave)
		input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
		// Write channel Protection type. This signal indicates the
    		// privilege and security level of the transaction, and whether
    		// the transaction is a data access or an instruction access.
		input wire [2 : 0] S_AXI_AWPROT,
		// Write address valid. This signal indicates that the master signaling
    		// valid write address and control information.
		input wire  S_AXI_AWVALID,
		// Write address ready. This signal indicates that the slave is ready
    		// to accept an address and associated control signals.
		output wire  S_AXI_AWREADY,
		// Write data (issued by master, acceped by Slave) 
		input wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
		// Write strobes. This signal indicates which byte lanes hold
    		// valid data. There is one write strobe bit for each eight
    		// bits of the write data bus.    
		input wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
		// Write valid. This signal indicates that valid write
    		// data and strobes are available.
		input wire  S_AXI_WVALID,
		// Write ready. This signal indicates that the slave
    		// can accept the write data.
		output wire  S_AXI_WREADY,
		// Write response. This signal indicates the status
    		// of the write transaction.
		output wire [1 : 0] S_AXI_BRESP,
		// Write response valid. This signal indicates that the channel
    		// is signaling a valid write response.
		output wire  S_AXI_BVALID,
		// Response ready. This signal indicates that the master
    		// can accept a write response.
		input wire  S_AXI_BREADY,
		// Read address (issued by master, acceped by Slave)
		input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
		// Protection type. This signal indicates the privilege
    		// and security level of the transaction, and whether the
    		// transaction is a data access or an instruction access.
		input wire [2 : 0] S_AXI_ARPROT,
		// Read address valid. This signal indicates that the channel
    		// is signaling valid read address and control information.
		input wire  S_AXI_ARVALID,
		// Read address ready. This signal indicates that the slave is
    		// ready to accept an address and associated control signals.
		output wire  S_AXI_ARREADY,
		// Read data (issued by slave)
		output wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
		// Read response. This signal indicates the status of the
    		// read transfer.
		output wire [1 : 0] S_AXI_RRESP,
		// Read valid. This signal indicates that the channel is
    		// signaling the required read data.
		output wire  S_AXI_RVALID,
		// Read ready. This signal indicates that the master can
    		// accept the read data and response information.
		input wire  S_AXI_RREADY
	);


    // AXI4-Lite: independent AW and W buffering, one outstanding write.
    reg [C_S_AXI_ADDR_WIDTH-1:0] awaddr_hold;
    reg aw_pending;
    reg [C_S_AXI_DATA_WIDTH-1:0] wdata_hold;
    reg [(C_S_AXI_DATA_WIDTH/8)-1:0] wstrb_hold;
    reg w_pending;
    reg bvalid_reg;

    reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg0;
    reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg1;
    reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg2;
    reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg4;

    // Read response data must remain stable under R-channel backpressure.
    reg [C_S_AXI_DATA_WIDTH-1:0] rdata_reg;
    reg rvalid_reg;
    integer byte_index;

    assign S_AXI_AWREADY = !aw_pending && !bvalid_reg;
    assign S_AXI_WREADY  = !w_pending  && !bvalid_reg;
    assign S_AXI_BVALID  = bvalid_reg;
    assign S_AXI_BRESP   = 2'b00;  // OKAY

    assign S_AXI_ARREADY = !rvalid_reg;
    assign S_AXI_RVALID  = rvalid_reg;
    assign S_AXI_RRESP   = 2'b00;  // OKAY
    assign S_AXI_RDATA   = rdata_reg;

    assign operand_a = slv_reg0;
    assign operand_b = slv_reg1;
    assign operand_c = slv_reg2;
    assign start_cmd = slv_reg4[0];

    // Each channel is accepted independently; registers are updated
    // only after BOTH address and data have been captured.
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            awaddr_hold <= {C_S_AXI_ADDR_WIDTH{1'b0}};
            aw_pending  <= 1'b0;
            wdata_hold  <= {C_S_AXI_DATA_WIDTH{1'b0}};
            wstrb_hold  <= {(C_S_AXI_DATA_WIDTH/8){1'b0}};
            w_pending   <= 1'b0;
            bvalid_reg  <= 1'b0;
            slv_reg0    <= {C_S_AXI_DATA_WIDTH{1'b0}};
            slv_reg1    <= {C_S_AXI_DATA_WIDTH{1'b0}};
            slv_reg2    <= {C_S_AXI_DATA_WIDTH{1'b0}};
            slv_reg4    <= {C_S_AXI_DATA_WIDTH{1'b0}};
        end else begin
            if (S_AXI_AWVALID && S_AXI_AWREADY) begin
                awaddr_hold <= S_AXI_AWADDR;
                aw_pending  <= 1'b1;
            end

            if (S_AXI_WVALID && S_AXI_WREADY) begin
                wdata_hold <= S_AXI_WDATA;
                wstrb_hold <= S_AXI_WSTRB;
                w_pending  <= 1'b1;
            end

            if (aw_pending && w_pending && !bvalid_reg) begin
                case (awaddr_hold[C_S_AXI_ADDR_WIDTH-1:2])
                    0: for (byte_index=0; byte_index<C_S_AXI_DATA_WIDTH/8; byte_index=byte_index+1)
                           if (wstrb_hold[byte_index])
                               slv_reg0[byte_index*8 +: 8] <= wdata_hold[byte_index*8 +: 8];
                    1: for (byte_index=0; byte_index<C_S_AXI_DATA_WIDTH/8; byte_index=byte_index+1)
                           if (wstrb_hold[byte_index])
                               slv_reg1[byte_index*8 +: 8] <= wdata_hold[byte_index*8 +: 8];
                    2: for (byte_index=0; byte_index<C_S_AXI_DATA_WIDTH/8; byte_index=byte_index+1)
                           if (wstrb_hold[byte_index])
                               slv_reg2[byte_index*8 +: 8] <= wdata_hold[byte_index*8 +: 8];
                    4: for (byte_index=0; byte_index<C_S_AXI_DATA_WIDTH/8; byte_index=byte_index+1)
                           if (wstrb_hold[byte_index])
                               slv_reg4[byte_index*8 +: 8] <= wdata_hold[byte_index*8 +: 8];
                    default: begin end // read-only or unmapped: ignore writes
                endcase
                aw_pending <= 1'b0;
                w_pending  <= 1'b0;
                bvalid_reg <= 1'b1;
            end else if (bvalid_reg && S_AXI_BREADY) begin
                bvalid_reg <= 1'b0;
            end
        end
    end

    // One outstanding read; snapshot data at AR handshake.
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            rvalid_reg <= 1'b0;
            rdata_reg  <= {C_S_AXI_DATA_WIDTH{1'b0}};
        end else begin
            if (S_AXI_ARVALID && S_AXI_ARREADY) begin
                case (S_AXI_ARADDR[C_S_AXI_ADDR_WIDTH-1:2])
                    0: rdata_reg <= slv_reg0;
                    1: rdata_reg <= slv_reg1;
                    2: rdata_reg <= slv_reg2;
                    3: rdata_reg <= mac_result;
                    4: rdata_reg <= slv_reg4;
                    5: rdata_reg <= {{(C_S_AXI_DATA_WIDTH-1){1'b0}}, mac_done};
                    default: rdata_reg <= {C_S_AXI_DATA_WIDTH{1'b0}};
                endcase
                rvalid_reg <= 1'b1;
            end else if (rvalid_reg && S_AXI_RREADY) begin
                rvalid_reg <= 1'b0;
            end
        end
    end

endmodule
