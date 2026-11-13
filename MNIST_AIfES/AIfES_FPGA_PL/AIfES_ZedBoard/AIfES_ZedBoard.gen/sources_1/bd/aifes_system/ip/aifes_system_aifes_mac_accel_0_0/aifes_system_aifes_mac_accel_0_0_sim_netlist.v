// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Sat Nov  7 12:24:25 2026
// Host        : PC_de_Yassir running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/igouz/Desktop/ISMIN/EI24_3A/FPGA/AIfES/AIfES_ZedBoard/AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ip/aifes_system_aifes_mac_accel_0_0/aifes_system_aifes_mac_accel_0_0_sim_netlist.v
// Design      : aifes_system_aifes_mac_accel_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "aifes_system_aifes_mac_accel_0_0,aifes_mac_accel,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "aifes_mac_accel,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module aifes_system_aifes_mac_accel_0_0
   (m_axis_a_tdata,
    m_axis_a_tvalid,
    m_axis_a_tready,
    m_axis_b_tdata,
    m_axis_b_tvalid,
    m_axis_b_tready,
    m_axis_c_tdata,
    m_axis_c_tvalid,
    m_axis_c_tready,
    s_axis_result_tdata,
    s_axis_result_tvalid,
    s_axis_result_tready,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_A TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_A, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]m_axis_a_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_A TVALID" *) output m_axis_a_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_A TREADY" *) input m_axis_a_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_B TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_B, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]m_axis_b_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_B TVALID" *) output m_axis_b_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_B TREADY" *) input m_axis_b_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_C TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_C, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]m_axis_c_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_C TVALID" *) output m_axis_c_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_C TREADY" *) input m_axis_c_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_RESULT TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_RESULT, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency width format long minimum {} maximum {}} value 32} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {float {sigwidth {attribs {resolve_type generated dependency fractwidth format long minimum {} maximum {}} value 24}}}}} TDATA_WIDTH 32 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_underflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value underflow} enabled {attribs {resolve_type generated dependency underflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency underflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0}}} field_overflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value overflow} enabled {attribs {resolve_type generated dependency overflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency overflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency overflow_bitoffset format long minimum {} maximum {}} value 0}}} field_invalid_op {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value invalid_op} enabled {attribs {resolve_type generated dependency invalid_op_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency invalid_op_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency invalid_op_bitoffset format long minimum {} maximum {}} value 0}}} field_div_by_zero {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value div_by_zero} enabled {attribs {resolve_type generated dependency div_by_zero_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency div_by_zero_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency div_by_zero_bitoffset format long minimum {} maximum {}} value 0}}} field_accum_input_overflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value accum_input_overflow} enabled {attribs {resolve_type generated dependency accum_input_overflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency accum_input_overflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency accum_input_overflow_bitoffset format long minimum {} maximum {}} value 0}}} field_accum_overflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value accum_overflow} enabled {attribs {resolve_type generated dependency accum_overflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency accum_overflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency accum_overflow_bitoffset format long minimum {} maximum {}} value 0}}} field_a_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value a_tuser} enabled {attribs {resolve_type generated dependency a_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency a_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency a_tuser_bitoffset format long minimum {} maximum {}} value 0}}} field_b_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value b_tuser} enabled {attribs {resolve_type generated dependency b_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency b_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency b_tuser_bitoffset format long minimum {} maximum {}} value 0}}} field_c_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value c_tuser} enabled {attribs {resolve_type generated dependency c_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency c_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency c_tuser_bitoffset format long minimum {} maximum {}} value 0}}} field_operation_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value operation_tuser} enabled {attribs {resolve_type generated dependency operation_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency operation_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency operation_tuser_bitoffset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) input [31:0]s_axis_result_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_RESULT TVALID" *) input s_axis_result_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_RESULT TREADY" *) output s_axis_result_tready;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI:M_AXIS_A:M_AXIS_B:M_AXIS_C:S_AXIS_RESULT, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 6, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s00_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [4:0]s00_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input s00_axi_rready;

  wire \<const0> ;
  wire [31:0]m_axis_a_tdata;
  wire m_axis_a_tready;
  wire m_axis_a_tvalid;
  wire [31:0]m_axis_b_tdata;
  wire m_axis_b_tready;
  wire m_axis_b_tvalid;
  wire [31:0]m_axis_c_tdata;
  wire m_axis_c_tready;
  wire m_axis_c_tvalid;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire [31:0]s_axis_result_tdata;
  wire s_axis_result_tready;
  wire s_axis_result_tvalid;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  aifes_system_aifes_mac_accel_0_0_aifes_mac_accel inst
       (.bvalid_reg_reg(s00_axi_bvalid),
        .m_axis_a_tdata(m_axis_a_tdata),
        .m_axis_a_tready(m_axis_a_tready),
        .m_axis_a_tvalid(m_axis_a_tvalid),
        .m_axis_b_tdata(m_axis_b_tdata),
        .m_axis_b_tready(m_axis_b_tready),
        .m_axis_b_tvalid(m_axis_b_tvalid),
        .m_axis_c_tdata(m_axis_c_tdata),
        .m_axis_c_tready(m_axis_c_tready),
        .m_axis_c_tvalid(m_axis_c_tvalid),
        .rvalid_reg_reg(s00_axi_rvalid),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arready(s00_axi_arready),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awready(s00_axi_awready),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wready(s00_axi_wready),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .s_axis_result_tdata(s_axis_result_tdata),
        .s_axis_result_tready(s_axis_result_tready),
        .s_axis_result_tvalid(s_axis_result_tvalid));
endmodule

(* ORIG_REF_NAME = "aifes_mac_accel" *) 
module aifes_system_aifes_mac_accel_0_0_aifes_mac_accel
   (s00_axi_awready,
    bvalid_reg_reg,
    s00_axi_wready,
    rvalid_reg_reg,
    s_axis_result_tready,
    s00_axi_rdata,
    m_axis_a_tdata,
    m_axis_b_tdata,
    m_axis_c_tdata,
    s00_axi_arready,
    m_axis_b_tvalid,
    m_axis_c_tvalid,
    m_axis_a_tvalid,
    s00_axi_arvalid,
    m_axis_a_tready,
    s_axis_result_tvalid,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_awvalid,
    s00_axi_wstrb,
    s00_axi_wdata,
    s_axis_result_tdata,
    s00_axi_wvalid,
    s00_axi_aresetn,
    m_axis_c_tready,
    m_axis_b_tready,
    s00_axi_araddr,
    s00_axi_bready,
    s00_axi_rready);
  output s00_axi_awready;
  output bvalid_reg_reg;
  output s00_axi_wready;
  output rvalid_reg_reg;
  output s_axis_result_tready;
  output [31:0]s00_axi_rdata;
  output [31:0]m_axis_a_tdata;
  output [31:0]m_axis_b_tdata;
  output [31:0]m_axis_c_tdata;
  output s00_axi_arready;
  output m_axis_b_tvalid;
  output m_axis_c_tvalid;
  output m_axis_a_tvalid;
  input s00_axi_arvalid;
  input m_axis_a_tready;
  input s_axis_result_tvalid;
  input s00_axi_aclk;
  input [2:0]s00_axi_awaddr;
  input s00_axi_awvalid;
  input [3:0]s00_axi_wstrb;
  input [31:0]s00_axi_wdata;
  input [31:0]s_axis_result_tdata;
  input s00_axi_wvalid;
  input s00_axi_aresetn;
  input m_axis_c_tready;
  input m_axis_b_tready;
  input [2:0]s00_axi_araddr;
  input s00_axi_bready;
  input s00_axi_rready;

  wire aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst_n_1;
  wire bvalid_reg_reg;
  wire done;
  wire [31:0]m_axis_a_tdata;
  wire m_axis_a_tready;
  wire m_axis_a_tvalid;
  wire [31:0]m_axis_b_tdata;
  wire m_axis_b_tready;
  wire m_axis_b_tvalid;
  wire [31:0]m_axis_c_tdata;
  wire m_axis_c_tready;
  wire m_axis_c_tvalid;
  wire [31:0]result;
  wire rvalid_reg_reg;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire [31:0]s_axis_result_tdata;
  wire s_axis_result_tready;
  wire s_axis_result_tvalid;
  wire [31:0]slv_reg0;
  wire [31:0]slv_reg1;
  wire [31:0]slv_reg2;
  wire start_cmd;

  aifes_system_aifes_mac_accel_0_0_aifes_mac_accel_slave_lite_v1_0_S00_AXI aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst
       (.Q(start_cmd),
        .SR(aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst_n_1),
        .bvalid_reg_reg_0(bvalid_reg_reg),
        .done(done),
        .\rdata_reg_reg[31]_0 (result),
        .rvalid_reg_reg_0(rvalid_reg_reg),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arready(s00_axi_arready),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awready(s00_axi_awready),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wready(s00_axi_wready),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .\slv_reg0_reg[31]_0 (slv_reg0),
        .\slv_reg1_reg[31]_0 (slv_reg1),
        .\slv_reg2_reg[31]_0 (slv_reg2));
  aifes_system_aifes_mac_accel_0_0_controller controller_inst
       (.D(slv_reg0),
        .Q(start_cmd),
        .SR(aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst_n_1),
        .\b_latched_reg[31]_0 (slv_reg1),
        .\c_latched_reg[31]_0 (slv_reg2),
        .done(done),
        .m_axis_a_tdata(m_axis_a_tdata),
        .m_axis_a_tready(m_axis_a_tready),
        .m_axis_a_tvalid(m_axis_a_tvalid),
        .m_axis_b_tdata(m_axis_b_tdata),
        .m_axis_b_tready(m_axis_b_tready),
        .m_axis_b_tvalid(m_axis_b_tvalid),
        .m_axis_c_tdata(m_axis_c_tdata),
        .m_axis_c_tready(m_axis_c_tready),
        .m_axis_c_tvalid(m_axis_c_tvalid),
        .\result_reg[31]_0 (result),
        .s00_axi_aclk(s00_axi_aclk),
        .s_axis_result_tdata(s_axis_result_tdata),
        .s_axis_result_tready(s_axis_result_tready),
        .s_axis_result_tvalid(s_axis_result_tvalid));
endmodule

(* ORIG_REF_NAME = "aifes_mac_accel_slave_lite_v1_0_S00_AXI" *) 
module aifes_system_aifes_mac_accel_0_0_aifes_mac_accel_slave_lite_v1_0_S00_AXI
   (bvalid_reg_reg_0,
    SR,
    rvalid_reg_reg_0,
    s00_axi_awready,
    s00_axi_wready,
    s00_axi_arready,
    Q,
    \slv_reg2_reg[31]_0 ,
    \slv_reg1_reg[31]_0 ,
    \slv_reg0_reg[31]_0 ,
    s00_axi_rdata,
    s00_axi_aclk,
    s00_axi_arvalid,
    s00_axi_araddr,
    done,
    \rdata_reg_reg[31]_0 ,
    s00_axi_bready,
    s00_axi_rready,
    s00_axi_wvalid,
    s00_axi_aresetn,
    s00_axi_awvalid,
    s00_axi_awaddr,
    s00_axi_wstrb,
    s00_axi_wdata);
  output bvalid_reg_reg_0;
  output [0:0]SR;
  output rvalid_reg_reg_0;
  output s00_axi_awready;
  output s00_axi_wready;
  output s00_axi_arready;
  output [0:0]Q;
  output [31:0]\slv_reg2_reg[31]_0 ;
  output [31:0]\slv_reg1_reg[31]_0 ;
  output [31:0]\slv_reg0_reg[31]_0 ;
  output [31:0]s00_axi_rdata;
  input s00_axi_aclk;
  input s00_axi_arvalid;
  input [2:0]s00_axi_araddr;
  input done;
  input [31:0]\rdata_reg_reg[31]_0 ;
  input s00_axi_bready;
  input s00_axi_rready;
  input s00_axi_wvalid;
  input s00_axi_aresetn;
  input s00_axi_awvalid;
  input [2:0]s00_axi_awaddr;
  input [3:0]s00_axi_wstrb;
  input [31:0]s00_axi_wdata;

  wire [0:0]Q;
  wire [0:0]SR;
  wire aw_pending;
  wire aw_pending0;
  wire aw_pending_i_1_n_0;
  wire \awaddr_hold[2]_i_1_n_0 ;
  wire \awaddr_hold[3]_i_1_n_0 ;
  wire \awaddr_hold[4]_i_1_n_0 ;
  wire bvalid_reg_i_1_n_0;
  wire bvalid_reg_reg_0;
  wire done;
  wire [2:0]p_0_in;
  wire [31:7]p_1_in;
  wire p_1_in0;
  wire [31:0]rdata_reg;
  wire \rdata_reg[0]_i_2_n_0 ;
  wire \rdata_reg[10]_i_2_n_0 ;
  wire \rdata_reg[11]_i_2_n_0 ;
  wire \rdata_reg[12]_i_2_n_0 ;
  wire \rdata_reg[13]_i_2_n_0 ;
  wire \rdata_reg[14]_i_2_n_0 ;
  wire \rdata_reg[15]_i_2_n_0 ;
  wire \rdata_reg[16]_i_2_n_0 ;
  wire \rdata_reg[17]_i_2_n_0 ;
  wire \rdata_reg[18]_i_2_n_0 ;
  wire \rdata_reg[19]_i_2_n_0 ;
  wire \rdata_reg[1]_i_2_n_0 ;
  wire \rdata_reg[20]_i_2_n_0 ;
  wire \rdata_reg[21]_i_2_n_0 ;
  wire \rdata_reg[22]_i_2_n_0 ;
  wire \rdata_reg[23]_i_2_n_0 ;
  wire \rdata_reg[24]_i_2_n_0 ;
  wire \rdata_reg[25]_i_2_n_0 ;
  wire \rdata_reg[26]_i_2_n_0 ;
  wire \rdata_reg[27]_i_2_n_0 ;
  wire \rdata_reg[28]_i_2_n_0 ;
  wire \rdata_reg[29]_i_2_n_0 ;
  wire \rdata_reg[2]_i_2_n_0 ;
  wire \rdata_reg[30]_i_2_n_0 ;
  wire \rdata_reg[31]_i_1_n_0 ;
  wire \rdata_reg[31]_i_3_n_0 ;
  wire \rdata_reg[3]_i_2_n_0 ;
  wire \rdata_reg[4]_i_2_n_0 ;
  wire \rdata_reg[5]_i_2_n_0 ;
  wire \rdata_reg[6]_i_2_n_0 ;
  wire \rdata_reg[7]_i_2_n_0 ;
  wire \rdata_reg[8]_i_2_n_0 ;
  wire \rdata_reg[9]_i_2_n_0 ;
  wire [31:0]\rdata_reg_reg[31]_0 ;
  wire rvalid_reg_i_1_n_0;
  wire rvalid_reg_reg_0;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire [31:0]\slv_reg0_reg[31]_0 ;
  wire \slv_reg1[15]_i_1_n_0 ;
  wire \slv_reg1[23]_i_1_n_0 ;
  wire \slv_reg1[31]_i_1_n_0 ;
  wire \slv_reg1[7]_i_1_n_0 ;
  wire [31:0]\slv_reg1_reg[31]_0 ;
  wire \slv_reg2[15]_i_1_n_0 ;
  wire \slv_reg2[23]_i_1_n_0 ;
  wire \slv_reg2[31]_i_1_n_0 ;
  wire \slv_reg2[7]_i_1_n_0 ;
  wire [31:0]\slv_reg2_reg[31]_0 ;
  wire \slv_reg4[15]_i_1_n_0 ;
  wire \slv_reg4[23]_i_1_n_0 ;
  wire \slv_reg4[31]_i_1_n_0 ;
  wire \slv_reg4[7]_i_1_n_0 ;
  wire \slv_reg4_reg_n_0_[10] ;
  wire \slv_reg4_reg_n_0_[11] ;
  wire \slv_reg4_reg_n_0_[12] ;
  wire \slv_reg4_reg_n_0_[13] ;
  wire \slv_reg4_reg_n_0_[14] ;
  wire \slv_reg4_reg_n_0_[15] ;
  wire \slv_reg4_reg_n_0_[16] ;
  wire \slv_reg4_reg_n_0_[17] ;
  wire \slv_reg4_reg_n_0_[18] ;
  wire \slv_reg4_reg_n_0_[19] ;
  wire \slv_reg4_reg_n_0_[1] ;
  wire \slv_reg4_reg_n_0_[20] ;
  wire \slv_reg4_reg_n_0_[21] ;
  wire \slv_reg4_reg_n_0_[22] ;
  wire \slv_reg4_reg_n_0_[23] ;
  wire \slv_reg4_reg_n_0_[24] ;
  wire \slv_reg4_reg_n_0_[25] ;
  wire \slv_reg4_reg_n_0_[26] ;
  wire \slv_reg4_reg_n_0_[27] ;
  wire \slv_reg4_reg_n_0_[28] ;
  wire \slv_reg4_reg_n_0_[29] ;
  wire \slv_reg4_reg_n_0_[2] ;
  wire \slv_reg4_reg_n_0_[30] ;
  wire \slv_reg4_reg_n_0_[31] ;
  wire \slv_reg4_reg_n_0_[3] ;
  wire \slv_reg4_reg_n_0_[4] ;
  wire \slv_reg4_reg_n_0_[5] ;
  wire \slv_reg4_reg_n_0_[6] ;
  wire \slv_reg4_reg_n_0_[7] ;
  wire \slv_reg4_reg_n_0_[8] ;
  wire \slv_reg4_reg_n_0_[9] ;
  wire w_pending_i_1_n_0;
  wire w_pending_reg_n_0;
  wire [31:0]wdata_hold;
  wire wdata_hold0;
  wire \wstrb_hold_reg_n_0_[0] ;
  wire \wstrb_hold_reg_n_0_[2] ;
  wire \wstrb_hold_reg_n_0_[3] ;

  LUT1 #(
    .INIT(2'h1)) 
    \a_latched[31]_i_1 
       (.I0(s00_axi_aresetn),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hC008C0C8)) 
    aw_pending_i_1
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_aresetn),
        .I2(aw_pending),
        .I3(bvalid_reg_reg_0),
        .I4(w_pending_reg_n_0),
        .O(aw_pending_i_1_n_0));
  FDRE aw_pending_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_pending_i_1_n_0),
        .Q(aw_pending),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \awaddr_hold[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_awvalid),
        .I2(bvalid_reg_reg_0),
        .I3(aw_pending),
        .I4(p_0_in[0]),
        .O(\awaddr_hold[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \awaddr_hold[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_awvalid),
        .I2(bvalid_reg_reg_0),
        .I3(aw_pending),
        .I4(p_0_in[1]),
        .O(\awaddr_hold[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \awaddr_hold[4]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(s00_axi_awvalid),
        .I2(bvalid_reg_reg_0),
        .I3(aw_pending),
        .I4(p_0_in[2]),
        .O(\awaddr_hold[4]_i_1_n_0 ));
  FDRE \awaddr_hold_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\awaddr_hold[2]_i_1_n_0 ),
        .Q(p_0_in[0]),
        .R(SR));
  FDRE \awaddr_hold_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\awaddr_hold[3]_i_1_n_0 ),
        .Q(p_0_in[1]),
        .R(SR));
  FDRE \awaddr_hold_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\awaddr_hold[4]_i_1_n_0 ),
        .Q(p_0_in[2]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0F88)) 
    bvalid_reg_i_1
       (.I0(w_pending_reg_n_0),
        .I1(aw_pending),
        .I2(s00_axi_bready),
        .I3(bvalid_reg_reg_0),
        .O(bvalid_reg_i_1_n_0));
  FDRE bvalid_reg_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(bvalid_reg_i_1_n_0),
        .Q(bvalid_reg_reg_0),
        .R(SR));
  LUT6 #(
    .INIT(64'h3A0A3A3A3A0A0A0A)) 
    \rdata_reg[0]_i_1 
       (.I0(\rdata_reg[0]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(done),
        .I4(s00_axi_araddr[0]),
        .I5(Q),
        .O(rdata_reg[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[0]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [0]),
        .I1(\slv_reg2_reg[31]_0 [0]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [0]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [0]),
        .O(\rdata_reg[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[10]_i_1 
       (.I0(\rdata_reg[10]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[10] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[10]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [10]),
        .I1(\slv_reg2_reg[31]_0 [10]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [10]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [10]),
        .O(\rdata_reg[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[11]_i_1 
       (.I0(\rdata_reg[11]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[11] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[11]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [11]),
        .I1(\slv_reg2_reg[31]_0 [11]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [11]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [11]),
        .O(\rdata_reg[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[12]_i_1 
       (.I0(\rdata_reg[12]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[12] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[12]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [12]),
        .I1(\slv_reg2_reg[31]_0 [12]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [12]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [12]),
        .O(\rdata_reg[12]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[13]_i_1 
       (.I0(\rdata_reg[13]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[13] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[13]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [13]),
        .I1(\slv_reg2_reg[31]_0 [13]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [13]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [13]),
        .O(\rdata_reg[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[14]_i_1 
       (.I0(\rdata_reg[14]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[14] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[14]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [14]),
        .I1(\slv_reg2_reg[31]_0 [14]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [14]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [14]),
        .O(\rdata_reg[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[15]_i_1 
       (.I0(\rdata_reg[15]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[15] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[15]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [15]),
        .I1(\slv_reg2_reg[31]_0 [15]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [15]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [15]),
        .O(\rdata_reg[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[16]_i_1 
       (.I0(\rdata_reg[16]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[16] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[16]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [16]),
        .I1(\slv_reg2_reg[31]_0 [16]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [16]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [16]),
        .O(\rdata_reg[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[17]_i_1 
       (.I0(\rdata_reg[17]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[17] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[17]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [17]),
        .I1(\slv_reg2_reg[31]_0 [17]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [17]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [17]),
        .O(\rdata_reg[17]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[18]_i_1 
       (.I0(\rdata_reg[18]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[18] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[18]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [18]),
        .I1(\slv_reg2_reg[31]_0 [18]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [18]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [18]),
        .O(\rdata_reg[18]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[19]_i_1 
       (.I0(\rdata_reg[19]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[19] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[19]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [19]),
        .I1(\slv_reg2_reg[31]_0 [19]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [19]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [19]),
        .O(\rdata_reg[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[1]_i_1 
       (.I0(\rdata_reg[1]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[1] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[1]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [1]),
        .I1(\slv_reg2_reg[31]_0 [1]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [1]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [1]),
        .O(\rdata_reg[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[20]_i_1 
       (.I0(\rdata_reg[20]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[20] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[20]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [20]),
        .I1(\slv_reg2_reg[31]_0 [20]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [20]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [20]),
        .O(\rdata_reg[20]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[21]_i_1 
       (.I0(\rdata_reg[21]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[21] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[21]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [21]),
        .I1(\slv_reg2_reg[31]_0 [21]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [21]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [21]),
        .O(\rdata_reg[21]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[22]_i_1 
       (.I0(\rdata_reg[22]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[22] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[22]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [22]),
        .I1(\slv_reg2_reg[31]_0 [22]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [22]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [22]),
        .O(\rdata_reg[22]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[23]_i_1 
       (.I0(\rdata_reg[23]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[23] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[23]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [23]),
        .I1(\slv_reg2_reg[31]_0 [23]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [23]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [23]),
        .O(\rdata_reg[23]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[24]_i_1 
       (.I0(\rdata_reg[24]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[24] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[24]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [24]),
        .I1(\slv_reg2_reg[31]_0 [24]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [24]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [24]),
        .O(\rdata_reg[24]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[25]_i_1 
       (.I0(\rdata_reg[25]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[25] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[25]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[25]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [25]),
        .I1(\slv_reg2_reg[31]_0 [25]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [25]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [25]),
        .O(\rdata_reg[25]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[26]_i_1 
       (.I0(\rdata_reg[26]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[26] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[26]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[26]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [26]),
        .I1(\slv_reg2_reg[31]_0 [26]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [26]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [26]),
        .O(\rdata_reg[26]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[27]_i_1 
       (.I0(\rdata_reg[27]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[27] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[27]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[27]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [27]),
        .I1(\slv_reg2_reg[31]_0 [27]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [27]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [27]),
        .O(\rdata_reg[27]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[28]_i_1 
       (.I0(\rdata_reg[28]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[28] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[28]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[28]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [28]),
        .I1(\slv_reg2_reg[31]_0 [28]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [28]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [28]),
        .O(\rdata_reg[28]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[29]_i_1 
       (.I0(\rdata_reg[29]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[29] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[29]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[29]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [29]),
        .I1(\slv_reg2_reg[31]_0 [29]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [29]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [29]),
        .O(\rdata_reg[29]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[2]_i_1 
       (.I0(\rdata_reg[2]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[2] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[2]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [2]),
        .I1(\slv_reg2_reg[31]_0 [2]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [2]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [2]),
        .O(\rdata_reg[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[30]_i_1 
       (.I0(\rdata_reg[30]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[30] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[30]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[30]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [30]),
        .I1(\slv_reg2_reg[31]_0 [30]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [30]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [30]),
        .O(\rdata_reg[30]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rdata_reg[31]_i_1 
       (.I0(s00_axi_arvalid),
        .I1(rvalid_reg_reg_0),
        .O(\rdata_reg[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[31]_i_2 
       (.I0(\rdata_reg[31]_i_3_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[31] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[31]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[31]_i_3 
       (.I0(\rdata_reg_reg[31]_0 [31]),
        .I1(\slv_reg2_reg[31]_0 [31]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [31]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [31]),
        .O(\rdata_reg[31]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[3]_i_1 
       (.I0(\rdata_reg[3]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[3] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[3]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [3]),
        .I1(\slv_reg2_reg[31]_0 [3]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [3]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [3]),
        .O(\rdata_reg[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[4]_i_1 
       (.I0(\rdata_reg[4]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[4] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[4]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [4]),
        .I1(\slv_reg2_reg[31]_0 [4]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [4]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [4]),
        .O(\rdata_reg[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[5]_i_1 
       (.I0(\rdata_reg[5]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[5] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[5]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [5]),
        .I1(\slv_reg2_reg[31]_0 [5]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [5]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [5]),
        .O(\rdata_reg[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[6]_i_1 
       (.I0(\rdata_reg[6]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[6] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[6]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [6]),
        .I1(\slv_reg2_reg[31]_0 [6]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [6]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [6]),
        .O(\rdata_reg[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[7]_i_1 
       (.I0(\rdata_reg[7]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[7] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[7]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [7]),
        .I1(\slv_reg2_reg[31]_0 [7]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [7]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [7]),
        .O(\rdata_reg[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[8]_i_1 
       (.I0(\rdata_reg[8]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[8] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[8]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [8]),
        .I1(\slv_reg2_reg[31]_0 [8]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [8]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [8]),
        .O(\rdata_reg[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0A0A3A0A)) 
    \rdata_reg[9]_i_1 
       (.I0(\rdata_reg[9]_i_2_n_0 ),
        .I1(s00_axi_araddr[1]),
        .I2(s00_axi_araddr[2]),
        .I3(\slv_reg4_reg_n_0_[9] ),
        .I4(s00_axi_araddr[0]),
        .O(rdata_reg[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata_reg[9]_i_2 
       (.I0(\rdata_reg_reg[31]_0 [9]),
        .I1(\slv_reg2_reg[31]_0 [9]),
        .I2(s00_axi_araddr[1]),
        .I3(\slv_reg1_reg[31]_0 [9]),
        .I4(s00_axi_araddr[0]),
        .I5(\slv_reg0_reg[31]_0 [9]),
        .O(\rdata_reg[9]_i_2_n_0 ));
  FDRE \rdata_reg_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[0]),
        .Q(s00_axi_rdata[0]),
        .R(SR));
  FDRE \rdata_reg_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[10]),
        .Q(s00_axi_rdata[10]),
        .R(SR));
  FDRE \rdata_reg_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[11]),
        .Q(s00_axi_rdata[11]),
        .R(SR));
  FDRE \rdata_reg_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[12]),
        .Q(s00_axi_rdata[12]),
        .R(SR));
  FDRE \rdata_reg_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[13]),
        .Q(s00_axi_rdata[13]),
        .R(SR));
  FDRE \rdata_reg_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[14]),
        .Q(s00_axi_rdata[14]),
        .R(SR));
  FDRE \rdata_reg_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[15]),
        .Q(s00_axi_rdata[15]),
        .R(SR));
  FDRE \rdata_reg_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[16]),
        .Q(s00_axi_rdata[16]),
        .R(SR));
  FDRE \rdata_reg_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[17]),
        .Q(s00_axi_rdata[17]),
        .R(SR));
  FDRE \rdata_reg_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[18]),
        .Q(s00_axi_rdata[18]),
        .R(SR));
  FDRE \rdata_reg_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[19]),
        .Q(s00_axi_rdata[19]),
        .R(SR));
  FDRE \rdata_reg_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[1]),
        .Q(s00_axi_rdata[1]),
        .R(SR));
  FDRE \rdata_reg_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[20]),
        .Q(s00_axi_rdata[20]),
        .R(SR));
  FDRE \rdata_reg_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[21]),
        .Q(s00_axi_rdata[21]),
        .R(SR));
  FDRE \rdata_reg_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[22]),
        .Q(s00_axi_rdata[22]),
        .R(SR));
  FDRE \rdata_reg_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[23]),
        .Q(s00_axi_rdata[23]),
        .R(SR));
  FDRE \rdata_reg_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[24]),
        .Q(s00_axi_rdata[24]),
        .R(SR));
  FDRE \rdata_reg_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[25]),
        .Q(s00_axi_rdata[25]),
        .R(SR));
  FDRE \rdata_reg_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[26]),
        .Q(s00_axi_rdata[26]),
        .R(SR));
  FDRE \rdata_reg_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[27]),
        .Q(s00_axi_rdata[27]),
        .R(SR));
  FDRE \rdata_reg_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[28]),
        .Q(s00_axi_rdata[28]),
        .R(SR));
  FDRE \rdata_reg_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[29]),
        .Q(s00_axi_rdata[29]),
        .R(SR));
  FDRE \rdata_reg_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[2]),
        .Q(s00_axi_rdata[2]),
        .R(SR));
  FDRE \rdata_reg_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[30]),
        .Q(s00_axi_rdata[30]),
        .R(SR));
  FDRE \rdata_reg_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[31]),
        .Q(s00_axi_rdata[31]),
        .R(SR));
  FDRE \rdata_reg_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[3]),
        .Q(s00_axi_rdata[3]),
        .R(SR));
  FDRE \rdata_reg_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[4]),
        .Q(s00_axi_rdata[4]),
        .R(SR));
  FDRE \rdata_reg_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[5]),
        .Q(s00_axi_rdata[5]),
        .R(SR));
  FDRE \rdata_reg_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[6]),
        .Q(s00_axi_rdata[6]),
        .R(SR));
  FDRE \rdata_reg_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[7]),
        .Q(s00_axi_rdata[7]),
        .R(SR));
  FDRE \rdata_reg_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[8]),
        .Q(s00_axi_rdata[8]),
        .R(SR));
  FDRE \rdata_reg_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rdata_reg[31]_i_1_n_0 ),
        .D(rdata_reg[9]),
        .Q(s00_axi_rdata[9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h3A)) 
    rvalid_reg_i_1
       (.I0(s00_axi_arvalid),
        .I1(s00_axi_rready),
        .I2(rvalid_reg_reg_0),
        .O(rvalid_reg_i_1_n_0));
  FDRE rvalid_reg_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rvalid_reg_i_1_n_0),
        .Q(rvalid_reg_reg_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT1 #(
    .INIT(2'h1)) 
    s00_axi_arready_INST_0
       (.I0(rvalid_reg_reg_0),
        .O(s00_axi_arready));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h1)) 
    s00_axi_awready_INST_0
       (.I0(aw_pending),
        .I1(bvalid_reg_reg_0),
        .O(s00_axi_awready));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h1)) 
    s00_axi_wready_INST_0
       (.I0(w_pending_reg_n_0),
        .I1(bvalid_reg_reg_0),
        .O(s00_axi_wready));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[15]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(p_1_in0),
        .O(p_1_in[15]));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[23]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(\wstrb_hold_reg_n_0_[2] ),
        .O(p_1_in[23]));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[31]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(\wstrb_hold_reg_n_0_[3] ),
        .O(p_1_in[31]));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[7]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(\wstrb_hold_reg_n_0_[0] ),
        .O(p_1_in[7]));
  FDRE \slv_reg0_reg[0] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[0]),
        .Q(\slv_reg0_reg[31]_0 [0]),
        .R(SR));
  FDRE \slv_reg0_reg[10] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[10]),
        .Q(\slv_reg0_reg[31]_0 [10]),
        .R(SR));
  FDRE \slv_reg0_reg[11] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[11]),
        .Q(\slv_reg0_reg[31]_0 [11]),
        .R(SR));
  FDRE \slv_reg0_reg[12] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[12]),
        .Q(\slv_reg0_reg[31]_0 [12]),
        .R(SR));
  FDRE \slv_reg0_reg[13] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[13]),
        .Q(\slv_reg0_reg[31]_0 [13]),
        .R(SR));
  FDRE \slv_reg0_reg[14] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[14]),
        .Q(\slv_reg0_reg[31]_0 [14]),
        .R(SR));
  FDRE \slv_reg0_reg[15] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[15]),
        .Q(\slv_reg0_reg[31]_0 [15]),
        .R(SR));
  FDRE \slv_reg0_reg[16] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[16]),
        .Q(\slv_reg0_reg[31]_0 [16]),
        .R(SR));
  FDRE \slv_reg0_reg[17] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[17]),
        .Q(\slv_reg0_reg[31]_0 [17]),
        .R(SR));
  FDRE \slv_reg0_reg[18] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[18]),
        .Q(\slv_reg0_reg[31]_0 [18]),
        .R(SR));
  FDRE \slv_reg0_reg[19] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[19]),
        .Q(\slv_reg0_reg[31]_0 [19]),
        .R(SR));
  FDRE \slv_reg0_reg[1] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[1]),
        .Q(\slv_reg0_reg[31]_0 [1]),
        .R(SR));
  FDRE \slv_reg0_reg[20] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[20]),
        .Q(\slv_reg0_reg[31]_0 [20]),
        .R(SR));
  FDRE \slv_reg0_reg[21] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[21]),
        .Q(\slv_reg0_reg[31]_0 [21]),
        .R(SR));
  FDRE \slv_reg0_reg[22] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[22]),
        .Q(\slv_reg0_reg[31]_0 [22]),
        .R(SR));
  FDRE \slv_reg0_reg[23] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(wdata_hold[23]),
        .Q(\slv_reg0_reg[31]_0 [23]),
        .R(SR));
  FDRE \slv_reg0_reg[24] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[24]),
        .Q(\slv_reg0_reg[31]_0 [24]),
        .R(SR));
  FDRE \slv_reg0_reg[25] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[25]),
        .Q(\slv_reg0_reg[31]_0 [25]),
        .R(SR));
  FDRE \slv_reg0_reg[26] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[26]),
        .Q(\slv_reg0_reg[31]_0 [26]),
        .R(SR));
  FDRE \slv_reg0_reg[27] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[27]),
        .Q(\slv_reg0_reg[31]_0 [27]),
        .R(SR));
  FDRE \slv_reg0_reg[28] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[28]),
        .Q(\slv_reg0_reg[31]_0 [28]),
        .R(SR));
  FDRE \slv_reg0_reg[29] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[29]),
        .Q(\slv_reg0_reg[31]_0 [29]),
        .R(SR));
  FDRE \slv_reg0_reg[2] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[2]),
        .Q(\slv_reg0_reg[31]_0 [2]),
        .R(SR));
  FDRE \slv_reg0_reg[30] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[30]),
        .Q(\slv_reg0_reg[31]_0 [30]),
        .R(SR));
  FDRE \slv_reg0_reg[31] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(wdata_hold[31]),
        .Q(\slv_reg0_reg[31]_0 [31]),
        .R(SR));
  FDRE \slv_reg0_reg[3] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[3]),
        .Q(\slv_reg0_reg[31]_0 [3]),
        .R(SR));
  FDRE \slv_reg0_reg[4] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[4]),
        .Q(\slv_reg0_reg[31]_0 [4]),
        .R(SR));
  FDRE \slv_reg0_reg[5] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[5]),
        .Q(\slv_reg0_reg[31]_0 [5]),
        .R(SR));
  FDRE \slv_reg0_reg[6] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[6]),
        .Q(\slv_reg0_reg[31]_0 [6]),
        .R(SR));
  FDRE \slv_reg0_reg[7] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(wdata_hold[7]),
        .Q(\slv_reg0_reg[31]_0 [7]),
        .R(SR));
  FDRE \slv_reg0_reg[8] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[8]),
        .Q(\slv_reg0_reg[31]_0 [8]),
        .R(SR));
  FDRE \slv_reg0_reg[9] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(wdata_hold[9]),
        .Q(\slv_reg0_reg[31]_0 [9]),
        .R(SR));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[15]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(p_1_in0),
        .I4(p_0_in[0]),
        .O(\slv_reg1[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[23]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(\wstrb_hold_reg_n_0_[2] ),
        .I4(p_0_in[0]),
        .O(\slv_reg1[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[31]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(\wstrb_hold_reg_n_0_[3] ),
        .I4(p_0_in[0]),
        .O(\slv_reg1[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[7]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(\wstrb_hold_reg_n_0_[0] ),
        .I4(p_0_in[0]),
        .O(\slv_reg1[7]_i_1_n_0 ));
  FDRE \slv_reg1_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[0]),
        .Q(\slv_reg1_reg[31]_0 [0]),
        .R(SR));
  FDRE \slv_reg1_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[10]),
        .Q(\slv_reg1_reg[31]_0 [10]),
        .R(SR));
  FDRE \slv_reg1_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[11]),
        .Q(\slv_reg1_reg[31]_0 [11]),
        .R(SR));
  FDRE \slv_reg1_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[12]),
        .Q(\slv_reg1_reg[31]_0 [12]),
        .R(SR));
  FDRE \slv_reg1_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[13]),
        .Q(\slv_reg1_reg[31]_0 [13]),
        .R(SR));
  FDRE \slv_reg1_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[14]),
        .Q(\slv_reg1_reg[31]_0 [14]),
        .R(SR));
  FDRE \slv_reg1_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[15]),
        .Q(\slv_reg1_reg[31]_0 [15]),
        .R(SR));
  FDRE \slv_reg1_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[16]),
        .Q(\slv_reg1_reg[31]_0 [16]),
        .R(SR));
  FDRE \slv_reg1_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[17]),
        .Q(\slv_reg1_reg[31]_0 [17]),
        .R(SR));
  FDRE \slv_reg1_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[18]),
        .Q(\slv_reg1_reg[31]_0 [18]),
        .R(SR));
  FDRE \slv_reg1_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[19]),
        .Q(\slv_reg1_reg[31]_0 [19]),
        .R(SR));
  FDRE \slv_reg1_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[1]),
        .Q(\slv_reg1_reg[31]_0 [1]),
        .R(SR));
  FDRE \slv_reg1_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[20]),
        .Q(\slv_reg1_reg[31]_0 [20]),
        .R(SR));
  FDRE \slv_reg1_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[21]),
        .Q(\slv_reg1_reg[31]_0 [21]),
        .R(SR));
  FDRE \slv_reg1_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[22]),
        .Q(\slv_reg1_reg[31]_0 [22]),
        .R(SR));
  FDRE \slv_reg1_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(wdata_hold[23]),
        .Q(\slv_reg1_reg[31]_0 [23]),
        .R(SR));
  FDRE \slv_reg1_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[24]),
        .Q(\slv_reg1_reg[31]_0 [24]),
        .R(SR));
  FDRE \slv_reg1_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[25]),
        .Q(\slv_reg1_reg[31]_0 [25]),
        .R(SR));
  FDRE \slv_reg1_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[26]),
        .Q(\slv_reg1_reg[31]_0 [26]),
        .R(SR));
  FDRE \slv_reg1_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[27]),
        .Q(\slv_reg1_reg[31]_0 [27]),
        .R(SR));
  FDRE \slv_reg1_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[28]),
        .Q(\slv_reg1_reg[31]_0 [28]),
        .R(SR));
  FDRE \slv_reg1_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[29]),
        .Q(\slv_reg1_reg[31]_0 [29]),
        .R(SR));
  FDRE \slv_reg1_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[2]),
        .Q(\slv_reg1_reg[31]_0 [2]),
        .R(SR));
  FDRE \slv_reg1_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[30]),
        .Q(\slv_reg1_reg[31]_0 [30]),
        .R(SR));
  FDRE \slv_reg1_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(wdata_hold[31]),
        .Q(\slv_reg1_reg[31]_0 [31]),
        .R(SR));
  FDRE \slv_reg1_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[3]),
        .Q(\slv_reg1_reg[31]_0 [3]),
        .R(SR));
  FDRE \slv_reg1_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[4]),
        .Q(\slv_reg1_reg[31]_0 [4]),
        .R(SR));
  FDRE \slv_reg1_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[5]),
        .Q(\slv_reg1_reg[31]_0 [5]),
        .R(SR));
  FDRE \slv_reg1_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[6]),
        .Q(\slv_reg1_reg[31]_0 [6]),
        .R(SR));
  FDRE \slv_reg1_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(wdata_hold[7]),
        .Q(\slv_reg1_reg[31]_0 [7]),
        .R(SR));
  FDRE \slv_reg1_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[8]),
        .Q(\slv_reg1_reg[31]_0 [8]),
        .R(SR));
  FDRE \slv_reg1_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(wdata_hold[9]),
        .Q(\slv_reg1_reg[31]_0 [9]),
        .R(SR));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[15]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(p_1_in0),
        .I4(p_0_in[1]),
        .O(\slv_reg2[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[23]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(\wstrb_hold_reg_n_0_[2] ),
        .I4(p_0_in[1]),
        .O(\slv_reg2[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[31]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(\wstrb_hold_reg_n_0_[3] ),
        .I4(p_0_in[1]),
        .O(\slv_reg2[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[7]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(\wstrb_hold_reg_n_0_[0] ),
        .I4(p_0_in[1]),
        .O(\slv_reg2[7]_i_1_n_0 ));
  FDRE \slv_reg2_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[0]),
        .Q(\slv_reg2_reg[31]_0 [0]),
        .R(SR));
  FDRE \slv_reg2_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[10]),
        .Q(\slv_reg2_reg[31]_0 [10]),
        .R(SR));
  FDRE \slv_reg2_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[11]),
        .Q(\slv_reg2_reg[31]_0 [11]),
        .R(SR));
  FDRE \slv_reg2_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[12]),
        .Q(\slv_reg2_reg[31]_0 [12]),
        .R(SR));
  FDRE \slv_reg2_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[13]),
        .Q(\slv_reg2_reg[31]_0 [13]),
        .R(SR));
  FDRE \slv_reg2_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[14]),
        .Q(\slv_reg2_reg[31]_0 [14]),
        .R(SR));
  FDRE \slv_reg2_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[15]),
        .Q(\slv_reg2_reg[31]_0 [15]),
        .R(SR));
  FDRE \slv_reg2_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[16]),
        .Q(\slv_reg2_reg[31]_0 [16]),
        .R(SR));
  FDRE \slv_reg2_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[17]),
        .Q(\slv_reg2_reg[31]_0 [17]),
        .R(SR));
  FDRE \slv_reg2_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[18]),
        .Q(\slv_reg2_reg[31]_0 [18]),
        .R(SR));
  FDRE \slv_reg2_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[19]),
        .Q(\slv_reg2_reg[31]_0 [19]),
        .R(SR));
  FDRE \slv_reg2_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[1]),
        .Q(\slv_reg2_reg[31]_0 [1]),
        .R(SR));
  FDRE \slv_reg2_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[20]),
        .Q(\slv_reg2_reg[31]_0 [20]),
        .R(SR));
  FDRE \slv_reg2_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[21]),
        .Q(\slv_reg2_reg[31]_0 [21]),
        .R(SR));
  FDRE \slv_reg2_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[22]),
        .Q(\slv_reg2_reg[31]_0 [22]),
        .R(SR));
  FDRE \slv_reg2_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(wdata_hold[23]),
        .Q(\slv_reg2_reg[31]_0 [23]),
        .R(SR));
  FDRE \slv_reg2_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[24]),
        .Q(\slv_reg2_reg[31]_0 [24]),
        .R(SR));
  FDRE \slv_reg2_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[25]),
        .Q(\slv_reg2_reg[31]_0 [25]),
        .R(SR));
  FDRE \slv_reg2_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[26]),
        .Q(\slv_reg2_reg[31]_0 [26]),
        .R(SR));
  FDRE \slv_reg2_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[27]),
        .Q(\slv_reg2_reg[31]_0 [27]),
        .R(SR));
  FDRE \slv_reg2_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[28]),
        .Q(\slv_reg2_reg[31]_0 [28]),
        .R(SR));
  FDRE \slv_reg2_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[29]),
        .Q(\slv_reg2_reg[31]_0 [29]),
        .R(SR));
  FDRE \slv_reg2_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[2]),
        .Q(\slv_reg2_reg[31]_0 [2]),
        .R(SR));
  FDRE \slv_reg2_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[30]),
        .Q(\slv_reg2_reg[31]_0 [30]),
        .R(SR));
  FDRE \slv_reg2_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(wdata_hold[31]),
        .Q(\slv_reg2_reg[31]_0 [31]),
        .R(SR));
  FDRE \slv_reg2_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[3]),
        .Q(\slv_reg2_reg[31]_0 [3]),
        .R(SR));
  FDRE \slv_reg2_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[4]),
        .Q(\slv_reg2_reg[31]_0 [4]),
        .R(SR));
  FDRE \slv_reg2_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[5]),
        .Q(\slv_reg2_reg[31]_0 [5]),
        .R(SR));
  FDRE \slv_reg2_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[6]),
        .Q(\slv_reg2_reg[31]_0 [6]),
        .R(SR));
  FDRE \slv_reg2_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(wdata_hold[7]),
        .Q(\slv_reg2_reg[31]_0 [7]),
        .R(SR));
  FDRE \slv_reg2_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[8]),
        .Q(\slv_reg2_reg[31]_0 [8]),
        .R(SR));
  FDRE \slv_reg2_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(wdata_hold[9]),
        .Q(\slv_reg2_reg[31]_0 [9]),
        .R(SR));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg4[15]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(p_1_in0),
        .O(\slv_reg4[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg4[23]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(\wstrb_hold_reg_n_0_[2] ),
        .O(\slv_reg4[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg4[31]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(\wstrb_hold_reg_n_0_[3] ),
        .O(\slv_reg4[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \slv_reg4[31]_i_2 
       (.I0(aw_pending),
        .I1(bvalid_reg_reg_0),
        .I2(w_pending_reg_n_0),
        .O(aw_pending0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg4[7]_i_1 
       (.I0(aw_pending0),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(\wstrb_hold_reg_n_0_[0] ),
        .O(\slv_reg4[7]_i_1_n_0 ));
  FDRE \slv_reg4_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[0]),
        .Q(Q),
        .R(SR));
  FDRE \slv_reg4_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[10]),
        .Q(\slv_reg4_reg_n_0_[10] ),
        .R(SR));
  FDRE \slv_reg4_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[11]),
        .Q(\slv_reg4_reg_n_0_[11] ),
        .R(SR));
  FDRE \slv_reg4_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[12]),
        .Q(\slv_reg4_reg_n_0_[12] ),
        .R(SR));
  FDRE \slv_reg4_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[13]),
        .Q(\slv_reg4_reg_n_0_[13] ),
        .R(SR));
  FDRE \slv_reg4_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[14]),
        .Q(\slv_reg4_reg_n_0_[14] ),
        .R(SR));
  FDRE \slv_reg4_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[15]),
        .Q(\slv_reg4_reg_n_0_[15] ),
        .R(SR));
  FDRE \slv_reg4_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[16]),
        .Q(\slv_reg4_reg_n_0_[16] ),
        .R(SR));
  FDRE \slv_reg4_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[17]),
        .Q(\slv_reg4_reg_n_0_[17] ),
        .R(SR));
  FDRE \slv_reg4_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[18]),
        .Q(\slv_reg4_reg_n_0_[18] ),
        .R(SR));
  FDRE \slv_reg4_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[19]),
        .Q(\slv_reg4_reg_n_0_[19] ),
        .R(SR));
  FDRE \slv_reg4_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[1]),
        .Q(\slv_reg4_reg_n_0_[1] ),
        .R(SR));
  FDRE \slv_reg4_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[20]),
        .Q(\slv_reg4_reg_n_0_[20] ),
        .R(SR));
  FDRE \slv_reg4_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[21]),
        .Q(\slv_reg4_reg_n_0_[21] ),
        .R(SR));
  FDRE \slv_reg4_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[22]),
        .Q(\slv_reg4_reg_n_0_[22] ),
        .R(SR));
  FDRE \slv_reg4_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(wdata_hold[23]),
        .Q(\slv_reg4_reg_n_0_[23] ),
        .R(SR));
  FDRE \slv_reg4_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[24]),
        .Q(\slv_reg4_reg_n_0_[24] ),
        .R(SR));
  FDRE \slv_reg4_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[25]),
        .Q(\slv_reg4_reg_n_0_[25] ),
        .R(SR));
  FDRE \slv_reg4_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[26]),
        .Q(\slv_reg4_reg_n_0_[26] ),
        .R(SR));
  FDRE \slv_reg4_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[27]),
        .Q(\slv_reg4_reg_n_0_[27] ),
        .R(SR));
  FDRE \slv_reg4_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[28]),
        .Q(\slv_reg4_reg_n_0_[28] ),
        .R(SR));
  FDRE \slv_reg4_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[29]),
        .Q(\slv_reg4_reg_n_0_[29] ),
        .R(SR));
  FDRE \slv_reg4_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[2]),
        .Q(\slv_reg4_reg_n_0_[2] ),
        .R(SR));
  FDRE \slv_reg4_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[30]),
        .Q(\slv_reg4_reg_n_0_[30] ),
        .R(SR));
  FDRE \slv_reg4_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(wdata_hold[31]),
        .Q(\slv_reg4_reg_n_0_[31] ),
        .R(SR));
  FDRE \slv_reg4_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[3]),
        .Q(\slv_reg4_reg_n_0_[3] ),
        .R(SR));
  FDRE \slv_reg4_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[4]),
        .Q(\slv_reg4_reg_n_0_[4] ),
        .R(SR));
  FDRE \slv_reg4_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[5]),
        .Q(\slv_reg4_reg_n_0_[5] ),
        .R(SR));
  FDRE \slv_reg4_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[6]),
        .Q(\slv_reg4_reg_n_0_[6] ),
        .R(SR));
  FDRE \slv_reg4_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(wdata_hold[7]),
        .Q(\slv_reg4_reg_n_0_[7] ),
        .R(SR));
  FDRE \slv_reg4_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[8]),
        .Q(\slv_reg4_reg_n_0_[8] ),
        .R(SR));
  FDRE \slv_reg4_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(wdata_hold[9]),
        .Q(\slv_reg4_reg_n_0_[9] ),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hCC0C0088)) 
    w_pending_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_aresetn),
        .I2(aw_pending),
        .I3(bvalid_reg_reg_0),
        .I4(w_pending_reg_n_0),
        .O(w_pending_i_1_n_0));
  FDRE w_pending_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(w_pending_i_1_n_0),
        .Q(w_pending_reg_n_0),
        .R(1'b0));
  FDRE \wdata_hold_reg[0] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[0]),
        .Q(wdata_hold[0]),
        .R(SR));
  FDRE \wdata_hold_reg[10] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[10]),
        .Q(wdata_hold[10]),
        .R(SR));
  FDRE \wdata_hold_reg[11] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[11]),
        .Q(wdata_hold[11]),
        .R(SR));
  FDRE \wdata_hold_reg[12] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[12]),
        .Q(wdata_hold[12]),
        .R(SR));
  FDRE \wdata_hold_reg[13] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[13]),
        .Q(wdata_hold[13]),
        .R(SR));
  FDRE \wdata_hold_reg[14] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[14]),
        .Q(wdata_hold[14]),
        .R(SR));
  FDRE \wdata_hold_reg[15] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[15]),
        .Q(wdata_hold[15]),
        .R(SR));
  FDRE \wdata_hold_reg[16] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[16]),
        .Q(wdata_hold[16]),
        .R(SR));
  FDRE \wdata_hold_reg[17] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[17]),
        .Q(wdata_hold[17]),
        .R(SR));
  FDRE \wdata_hold_reg[18] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[18]),
        .Q(wdata_hold[18]),
        .R(SR));
  FDRE \wdata_hold_reg[19] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[19]),
        .Q(wdata_hold[19]),
        .R(SR));
  FDRE \wdata_hold_reg[1] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[1]),
        .Q(wdata_hold[1]),
        .R(SR));
  FDRE \wdata_hold_reg[20] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[20]),
        .Q(wdata_hold[20]),
        .R(SR));
  FDRE \wdata_hold_reg[21] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[21]),
        .Q(wdata_hold[21]),
        .R(SR));
  FDRE \wdata_hold_reg[22] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[22]),
        .Q(wdata_hold[22]),
        .R(SR));
  FDRE \wdata_hold_reg[23] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[23]),
        .Q(wdata_hold[23]),
        .R(SR));
  FDRE \wdata_hold_reg[24] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[24]),
        .Q(wdata_hold[24]),
        .R(SR));
  FDRE \wdata_hold_reg[25] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[25]),
        .Q(wdata_hold[25]),
        .R(SR));
  FDRE \wdata_hold_reg[26] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[26]),
        .Q(wdata_hold[26]),
        .R(SR));
  FDRE \wdata_hold_reg[27] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[27]),
        .Q(wdata_hold[27]),
        .R(SR));
  FDRE \wdata_hold_reg[28] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[28]),
        .Q(wdata_hold[28]),
        .R(SR));
  FDRE \wdata_hold_reg[29] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[29]),
        .Q(wdata_hold[29]),
        .R(SR));
  FDRE \wdata_hold_reg[2] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[2]),
        .Q(wdata_hold[2]),
        .R(SR));
  FDRE \wdata_hold_reg[30] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[30]),
        .Q(wdata_hold[30]),
        .R(SR));
  FDRE \wdata_hold_reg[31] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[31]),
        .Q(wdata_hold[31]),
        .R(SR));
  FDRE \wdata_hold_reg[3] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[3]),
        .Q(wdata_hold[3]),
        .R(SR));
  FDRE \wdata_hold_reg[4] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[4]),
        .Q(wdata_hold[4]),
        .R(SR));
  FDRE \wdata_hold_reg[5] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[5]),
        .Q(wdata_hold[5]),
        .R(SR));
  FDRE \wdata_hold_reg[6] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[6]),
        .Q(wdata_hold[6]),
        .R(SR));
  FDRE \wdata_hold_reg[7] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[7]),
        .Q(wdata_hold[7]),
        .R(SR));
  FDRE \wdata_hold_reg[8] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[8]),
        .Q(wdata_hold[8]),
        .R(SR));
  FDRE \wdata_hold_reg[9] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wdata[9]),
        .Q(wdata_hold[9]),
        .R(SR));
  LUT3 #(
    .INIT(8'h02)) 
    \wstrb_hold[3]_i_1 
       (.I0(s00_axi_wvalid),
        .I1(bvalid_reg_reg_0),
        .I2(w_pending_reg_n_0),
        .O(wdata_hold0));
  FDRE \wstrb_hold_reg[0] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wstrb[0]),
        .Q(\wstrb_hold_reg_n_0_[0] ),
        .R(SR));
  FDRE \wstrb_hold_reg[1] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wstrb[1]),
        .Q(p_1_in0),
        .R(SR));
  FDRE \wstrb_hold_reg[2] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wstrb[2]),
        .Q(\wstrb_hold_reg_n_0_[2] ),
        .R(SR));
  FDRE \wstrb_hold_reg[3] 
       (.C(s00_axi_aclk),
        .CE(wdata_hold0),
        .D(s00_axi_wstrb[3]),
        .Q(\wstrb_hold_reg_n_0_[3] ),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "controller" *) 
module aifes_system_aifes_mac_accel_0_0_controller
   (done,
    s_axis_result_tready,
    m_axis_b_tvalid,
    m_axis_c_tvalid,
    m_axis_a_tvalid,
    \result_reg[31]_0 ,
    m_axis_a_tdata,
    m_axis_b_tdata,
    m_axis_c_tdata,
    SR,
    s00_axi_aclk,
    m_axis_a_tready,
    Q,
    m_axis_c_tready,
    m_axis_b_tready,
    s_axis_result_tvalid,
    s_axis_result_tdata,
    D,
    \b_latched_reg[31]_0 ,
    \c_latched_reg[31]_0 );
  output done;
  output s_axis_result_tready;
  output m_axis_b_tvalid;
  output m_axis_c_tvalid;
  output m_axis_a_tvalid;
  output [31:0]\result_reg[31]_0 ;
  output [31:0]m_axis_a_tdata;
  output [31:0]m_axis_b_tdata;
  output [31:0]m_axis_c_tdata;
  input [0:0]SR;
  input s00_axi_aclk;
  input m_axis_a_tready;
  input [0:0]Q;
  input m_axis_c_tready;
  input m_axis_b_tready;
  input s_axis_result_tvalid;
  input [31:0]s_axis_result_tdata;
  input [31:0]D;
  input [31:0]\b_latched_reg[31]_0 ;
  input [31:0]\c_latched_reg[31]_0 ;

  wire [31:0]D;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[0]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire [0:0]Q;
  wire [0:0]SR;
  wire a_latched;
  wire a_sent_i_1_n_0;
  wire a_sent_reg_n_0;
  wire [31:0]\b_latched_reg[31]_0 ;
  wire b_sent_i_1_n_0;
  wire b_sent_reg_n_0;
  wire [31:0]\c_latched_reg[31]_0 ;
  wire c_sent_i_1_n_0;
  wire c_sent_reg_n_0;
  wire done;
  wire done_i_1_n_0;
  wire [31:0]m_axis_a_tdata;
  wire m_axis_a_tready;
  wire m_axis_a_tvalid;
  wire [31:0]m_axis_b_tdata;
  wire m_axis_b_tready;
  wire m_axis_b_tvalid;
  wire [31:0]m_axis_c_tdata;
  wire m_axis_c_tready;
  wire m_axis_c_tvalid;
  wire \result[31]_i_1_n_0 ;
  wire [31:0]\result_reg[31]_0 ;
  wire s00_axi_aclk;
  wire [31:0]s_axis_result_tdata;
  wire s_axis_result_tready;
  wire s_axis_result_tvalid;
  wire [1:0]state;

  LUT6 #(
    .INIT(64'h3070F0F03373F3F3)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(m_axis_a_tready),
        .I1(state[1]),
        .I2(state[0]),
        .I3(a_sent_reg_n_0),
        .I4(\FSM_sequential_state[0]_i_2_n_0 ),
        .I5(Q),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEEA0A0A0E0A0A0A0)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(c_sent_reg_n_0),
        .I1(m_axis_c_tready),
        .I2(b_sent_reg_n_0),
        .I3(state[0]),
        .I4(state[1]),
        .I5(m_axis_b_tready),
        .O(\FSM_sequential_state[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hC8EA)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(Q),
        .I3(s_axis_result_tvalid),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "SEND:11,WAIT_RESULT:10,DONE:00,IDLE:01" *) 
  FDSE \FSM_sequential_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "SEND:11,WAIT_RESULT:10,DONE:00,IDLE:01" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(SR));
  LUT3 #(
    .INIT(8'h40)) 
    \a_latched[31]_i_2 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(Q),
        .O(a_latched));
  FDRE \a_latched_reg[0] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[0]),
        .Q(m_axis_a_tdata[0]),
        .R(SR));
  FDRE \a_latched_reg[10] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[10]),
        .Q(m_axis_a_tdata[10]),
        .R(SR));
  FDRE \a_latched_reg[11] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[11]),
        .Q(m_axis_a_tdata[11]),
        .R(SR));
  FDRE \a_latched_reg[12] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[12]),
        .Q(m_axis_a_tdata[12]),
        .R(SR));
  FDRE \a_latched_reg[13] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[13]),
        .Q(m_axis_a_tdata[13]),
        .R(SR));
  FDRE \a_latched_reg[14] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[14]),
        .Q(m_axis_a_tdata[14]),
        .R(SR));
  FDRE \a_latched_reg[15] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[15]),
        .Q(m_axis_a_tdata[15]),
        .R(SR));
  FDRE \a_latched_reg[16] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[16]),
        .Q(m_axis_a_tdata[16]),
        .R(SR));
  FDRE \a_latched_reg[17] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[17]),
        .Q(m_axis_a_tdata[17]),
        .R(SR));
  FDRE \a_latched_reg[18] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[18]),
        .Q(m_axis_a_tdata[18]),
        .R(SR));
  FDRE \a_latched_reg[19] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[19]),
        .Q(m_axis_a_tdata[19]),
        .R(SR));
  FDRE \a_latched_reg[1] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[1]),
        .Q(m_axis_a_tdata[1]),
        .R(SR));
  FDRE \a_latched_reg[20] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[20]),
        .Q(m_axis_a_tdata[20]),
        .R(SR));
  FDRE \a_latched_reg[21] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[21]),
        .Q(m_axis_a_tdata[21]),
        .R(SR));
  FDRE \a_latched_reg[22] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[22]),
        .Q(m_axis_a_tdata[22]),
        .R(SR));
  FDRE \a_latched_reg[23] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[23]),
        .Q(m_axis_a_tdata[23]),
        .R(SR));
  FDRE \a_latched_reg[24] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[24]),
        .Q(m_axis_a_tdata[24]),
        .R(SR));
  FDRE \a_latched_reg[25] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[25]),
        .Q(m_axis_a_tdata[25]),
        .R(SR));
  FDRE \a_latched_reg[26] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[26]),
        .Q(m_axis_a_tdata[26]),
        .R(SR));
  FDRE \a_latched_reg[27] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[27]),
        .Q(m_axis_a_tdata[27]),
        .R(SR));
  FDRE \a_latched_reg[28] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[28]),
        .Q(m_axis_a_tdata[28]),
        .R(SR));
  FDRE \a_latched_reg[29] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[29]),
        .Q(m_axis_a_tdata[29]),
        .R(SR));
  FDRE \a_latched_reg[2] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[2]),
        .Q(m_axis_a_tdata[2]),
        .R(SR));
  FDRE \a_latched_reg[30] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[30]),
        .Q(m_axis_a_tdata[30]),
        .R(SR));
  FDRE \a_latched_reg[31] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[31]),
        .Q(m_axis_a_tdata[31]),
        .R(SR));
  FDRE \a_latched_reg[3] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[3]),
        .Q(m_axis_a_tdata[3]),
        .R(SR));
  FDRE \a_latched_reg[4] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[4]),
        .Q(m_axis_a_tdata[4]),
        .R(SR));
  FDRE \a_latched_reg[5] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[5]),
        .Q(m_axis_a_tdata[5]),
        .R(SR));
  FDRE \a_latched_reg[6] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[6]),
        .Q(m_axis_a_tdata[6]),
        .R(SR));
  FDRE \a_latched_reg[7] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[7]),
        .Q(m_axis_a_tdata[7]),
        .R(SR));
  FDRE \a_latched_reg[8] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[8]),
        .Q(m_axis_a_tdata[8]),
        .R(SR));
  FDRE \a_latched_reg[9] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(D[9]),
        .Q(m_axis_a_tdata[9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hDDFFC000)) 
    a_sent_i_1
       (.I0(Q),
        .I1(state[1]),
        .I2(m_axis_a_tready),
        .I3(state[0]),
        .I4(a_sent_reg_n_0),
        .O(a_sent_i_1_n_0));
  FDRE a_sent_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(a_sent_i_1_n_0),
        .Q(a_sent_reg_n_0),
        .R(SR));
  FDRE \b_latched_reg[0] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [0]),
        .Q(m_axis_b_tdata[0]),
        .R(SR));
  FDRE \b_latched_reg[10] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [10]),
        .Q(m_axis_b_tdata[10]),
        .R(SR));
  FDRE \b_latched_reg[11] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [11]),
        .Q(m_axis_b_tdata[11]),
        .R(SR));
  FDRE \b_latched_reg[12] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [12]),
        .Q(m_axis_b_tdata[12]),
        .R(SR));
  FDRE \b_latched_reg[13] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [13]),
        .Q(m_axis_b_tdata[13]),
        .R(SR));
  FDRE \b_latched_reg[14] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [14]),
        .Q(m_axis_b_tdata[14]),
        .R(SR));
  FDRE \b_latched_reg[15] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [15]),
        .Q(m_axis_b_tdata[15]),
        .R(SR));
  FDRE \b_latched_reg[16] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [16]),
        .Q(m_axis_b_tdata[16]),
        .R(SR));
  FDRE \b_latched_reg[17] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [17]),
        .Q(m_axis_b_tdata[17]),
        .R(SR));
  FDRE \b_latched_reg[18] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [18]),
        .Q(m_axis_b_tdata[18]),
        .R(SR));
  FDRE \b_latched_reg[19] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [19]),
        .Q(m_axis_b_tdata[19]),
        .R(SR));
  FDRE \b_latched_reg[1] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [1]),
        .Q(m_axis_b_tdata[1]),
        .R(SR));
  FDRE \b_latched_reg[20] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [20]),
        .Q(m_axis_b_tdata[20]),
        .R(SR));
  FDRE \b_latched_reg[21] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [21]),
        .Q(m_axis_b_tdata[21]),
        .R(SR));
  FDRE \b_latched_reg[22] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [22]),
        .Q(m_axis_b_tdata[22]),
        .R(SR));
  FDRE \b_latched_reg[23] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [23]),
        .Q(m_axis_b_tdata[23]),
        .R(SR));
  FDRE \b_latched_reg[24] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [24]),
        .Q(m_axis_b_tdata[24]),
        .R(SR));
  FDRE \b_latched_reg[25] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [25]),
        .Q(m_axis_b_tdata[25]),
        .R(SR));
  FDRE \b_latched_reg[26] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [26]),
        .Q(m_axis_b_tdata[26]),
        .R(SR));
  FDRE \b_latched_reg[27] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [27]),
        .Q(m_axis_b_tdata[27]),
        .R(SR));
  FDRE \b_latched_reg[28] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [28]),
        .Q(m_axis_b_tdata[28]),
        .R(SR));
  FDRE \b_latched_reg[29] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [29]),
        .Q(m_axis_b_tdata[29]),
        .R(SR));
  FDRE \b_latched_reg[2] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [2]),
        .Q(m_axis_b_tdata[2]),
        .R(SR));
  FDRE \b_latched_reg[30] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [30]),
        .Q(m_axis_b_tdata[30]),
        .R(SR));
  FDRE \b_latched_reg[31] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [31]),
        .Q(m_axis_b_tdata[31]),
        .R(SR));
  FDRE \b_latched_reg[3] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [3]),
        .Q(m_axis_b_tdata[3]),
        .R(SR));
  FDRE \b_latched_reg[4] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [4]),
        .Q(m_axis_b_tdata[4]),
        .R(SR));
  FDRE \b_latched_reg[5] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [5]),
        .Q(m_axis_b_tdata[5]),
        .R(SR));
  FDRE \b_latched_reg[6] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [6]),
        .Q(m_axis_b_tdata[6]),
        .R(SR));
  FDRE \b_latched_reg[7] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [7]),
        .Q(m_axis_b_tdata[7]),
        .R(SR));
  FDRE \b_latched_reg[8] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [8]),
        .Q(m_axis_b_tdata[8]),
        .R(SR));
  FDRE \b_latched_reg[9] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\b_latched_reg[31]_0 [9]),
        .Q(m_axis_b_tdata[9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hDDFFC000)) 
    b_sent_i_1
       (.I0(Q),
        .I1(state[1]),
        .I2(m_axis_b_tready),
        .I3(state[0]),
        .I4(b_sent_reg_n_0),
        .O(b_sent_i_1_n_0));
  FDRE b_sent_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(b_sent_i_1_n_0),
        .Q(b_sent_reg_n_0),
        .R(SR));
  FDRE \c_latched_reg[0] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [0]),
        .Q(m_axis_c_tdata[0]),
        .R(SR));
  FDRE \c_latched_reg[10] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [10]),
        .Q(m_axis_c_tdata[10]),
        .R(SR));
  FDRE \c_latched_reg[11] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [11]),
        .Q(m_axis_c_tdata[11]),
        .R(SR));
  FDRE \c_latched_reg[12] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [12]),
        .Q(m_axis_c_tdata[12]),
        .R(SR));
  FDRE \c_latched_reg[13] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [13]),
        .Q(m_axis_c_tdata[13]),
        .R(SR));
  FDRE \c_latched_reg[14] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [14]),
        .Q(m_axis_c_tdata[14]),
        .R(SR));
  FDRE \c_latched_reg[15] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [15]),
        .Q(m_axis_c_tdata[15]),
        .R(SR));
  FDRE \c_latched_reg[16] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [16]),
        .Q(m_axis_c_tdata[16]),
        .R(SR));
  FDRE \c_latched_reg[17] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [17]),
        .Q(m_axis_c_tdata[17]),
        .R(SR));
  FDRE \c_latched_reg[18] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [18]),
        .Q(m_axis_c_tdata[18]),
        .R(SR));
  FDRE \c_latched_reg[19] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [19]),
        .Q(m_axis_c_tdata[19]),
        .R(SR));
  FDRE \c_latched_reg[1] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [1]),
        .Q(m_axis_c_tdata[1]),
        .R(SR));
  FDRE \c_latched_reg[20] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [20]),
        .Q(m_axis_c_tdata[20]),
        .R(SR));
  FDRE \c_latched_reg[21] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [21]),
        .Q(m_axis_c_tdata[21]),
        .R(SR));
  FDRE \c_latched_reg[22] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [22]),
        .Q(m_axis_c_tdata[22]),
        .R(SR));
  FDRE \c_latched_reg[23] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [23]),
        .Q(m_axis_c_tdata[23]),
        .R(SR));
  FDRE \c_latched_reg[24] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [24]),
        .Q(m_axis_c_tdata[24]),
        .R(SR));
  FDRE \c_latched_reg[25] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [25]),
        .Q(m_axis_c_tdata[25]),
        .R(SR));
  FDRE \c_latched_reg[26] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [26]),
        .Q(m_axis_c_tdata[26]),
        .R(SR));
  FDRE \c_latched_reg[27] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [27]),
        .Q(m_axis_c_tdata[27]),
        .R(SR));
  FDRE \c_latched_reg[28] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [28]),
        .Q(m_axis_c_tdata[28]),
        .R(SR));
  FDRE \c_latched_reg[29] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [29]),
        .Q(m_axis_c_tdata[29]),
        .R(SR));
  FDRE \c_latched_reg[2] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [2]),
        .Q(m_axis_c_tdata[2]),
        .R(SR));
  FDRE \c_latched_reg[30] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [30]),
        .Q(m_axis_c_tdata[30]),
        .R(SR));
  FDRE \c_latched_reg[31] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [31]),
        .Q(m_axis_c_tdata[31]),
        .R(SR));
  FDRE \c_latched_reg[3] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [3]),
        .Q(m_axis_c_tdata[3]),
        .R(SR));
  FDRE \c_latched_reg[4] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [4]),
        .Q(m_axis_c_tdata[4]),
        .R(SR));
  FDRE \c_latched_reg[5] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [5]),
        .Q(m_axis_c_tdata[5]),
        .R(SR));
  FDRE \c_latched_reg[6] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [6]),
        .Q(m_axis_c_tdata[6]),
        .R(SR));
  FDRE \c_latched_reg[7] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [7]),
        .Q(m_axis_c_tdata[7]),
        .R(SR));
  FDRE \c_latched_reg[8] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [8]),
        .Q(m_axis_c_tdata[8]),
        .R(SR));
  FDRE \c_latched_reg[9] 
       (.C(s00_axi_aclk),
        .CE(a_latched),
        .D(\c_latched_reg[31]_0 [9]),
        .Q(m_axis_c_tdata[9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hDDFFC000)) 
    c_sent_i_1
       (.I0(Q),
        .I1(state[1]),
        .I2(m_axis_c_tready),
        .I3(state[0]),
        .I4(c_sent_reg_n_0),
        .O(c_sent_i_1_n_0));
  FDRE c_sent_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(c_sent_i_1_n_0),
        .Q(c_sent_reg_n_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFF773000)) 
    done_i_1
       (.I0(Q),
        .I1(state[0]),
        .I2(s_axis_result_tvalid),
        .I3(state[1]),
        .I4(done),
        .O(done_i_1_n_0));
  FDRE done_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(done_i_1_n_0),
        .Q(done),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h08)) 
    m_axis_a_tvalid_INST_0
       (.I0(state[1]),
        .I1(state[0]),
        .I2(a_sent_reg_n_0),
        .O(m_axis_a_tvalid));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h08)) 
    m_axis_b_tvalid_INST_0
       (.I0(state[1]),
        .I1(state[0]),
        .I2(b_sent_reg_n_0),
        .O(m_axis_b_tvalid));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h08)) 
    m_axis_c_tvalid_INST_0
       (.I0(state[1]),
        .I1(state[0]),
        .I2(c_sent_reg_n_0),
        .O(m_axis_c_tvalid));
  LUT3 #(
    .INIT(8'h20)) 
    \result[31]_i_1 
       (.I0(s_axis_result_tvalid),
        .I1(state[0]),
        .I2(state[1]),
        .O(\result[31]_i_1_n_0 ));
  FDRE \result_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[0]),
        .Q(\result_reg[31]_0 [0]),
        .R(SR));
  FDRE \result_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[10]),
        .Q(\result_reg[31]_0 [10]),
        .R(SR));
  FDRE \result_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[11]),
        .Q(\result_reg[31]_0 [11]),
        .R(SR));
  FDRE \result_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[12]),
        .Q(\result_reg[31]_0 [12]),
        .R(SR));
  FDRE \result_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[13]),
        .Q(\result_reg[31]_0 [13]),
        .R(SR));
  FDRE \result_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[14]),
        .Q(\result_reg[31]_0 [14]),
        .R(SR));
  FDRE \result_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[15]),
        .Q(\result_reg[31]_0 [15]),
        .R(SR));
  FDRE \result_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[16]),
        .Q(\result_reg[31]_0 [16]),
        .R(SR));
  FDRE \result_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[17]),
        .Q(\result_reg[31]_0 [17]),
        .R(SR));
  FDRE \result_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[18]),
        .Q(\result_reg[31]_0 [18]),
        .R(SR));
  FDRE \result_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[19]),
        .Q(\result_reg[31]_0 [19]),
        .R(SR));
  FDRE \result_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[1]),
        .Q(\result_reg[31]_0 [1]),
        .R(SR));
  FDRE \result_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[20]),
        .Q(\result_reg[31]_0 [20]),
        .R(SR));
  FDRE \result_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[21]),
        .Q(\result_reg[31]_0 [21]),
        .R(SR));
  FDRE \result_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[22]),
        .Q(\result_reg[31]_0 [22]),
        .R(SR));
  FDRE \result_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[23]),
        .Q(\result_reg[31]_0 [23]),
        .R(SR));
  FDRE \result_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[24]),
        .Q(\result_reg[31]_0 [24]),
        .R(SR));
  FDRE \result_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[25]),
        .Q(\result_reg[31]_0 [25]),
        .R(SR));
  FDRE \result_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[26]),
        .Q(\result_reg[31]_0 [26]),
        .R(SR));
  FDRE \result_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[27]),
        .Q(\result_reg[31]_0 [27]),
        .R(SR));
  FDRE \result_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[28]),
        .Q(\result_reg[31]_0 [28]),
        .R(SR));
  FDRE \result_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[29]),
        .Q(\result_reg[31]_0 [29]),
        .R(SR));
  FDRE \result_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[2]),
        .Q(\result_reg[31]_0 [2]),
        .R(SR));
  FDRE \result_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[30]),
        .Q(\result_reg[31]_0 [30]),
        .R(SR));
  FDRE \result_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[31]),
        .Q(\result_reg[31]_0 [31]),
        .R(SR));
  FDRE \result_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[3]),
        .Q(\result_reg[31]_0 [3]),
        .R(SR));
  FDRE \result_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[4]),
        .Q(\result_reg[31]_0 [4]),
        .R(SR));
  FDRE \result_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[5]),
        .Q(\result_reg[31]_0 [5]),
        .R(SR));
  FDRE \result_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[6]),
        .Q(\result_reg[31]_0 [6]),
        .R(SR));
  FDRE \result_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[7]),
        .Q(\result_reg[31]_0 [7]),
        .R(SR));
  FDRE \result_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[8]),
        .Q(\result_reg[31]_0 [8]),
        .R(SR));
  FDRE \result_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\result[31]_i_1_n_0 ),
        .D(s_axis_result_tdata[9]),
        .Q(\result_reg[31]_0 [9]),
        .R(SR));
  LUT2 #(
    .INIT(4'h2)) 
    s_axis_result_tready_INST_0
       (.I0(state[1]),
        .I1(state[0]),
        .O(s_axis_result_tready));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
