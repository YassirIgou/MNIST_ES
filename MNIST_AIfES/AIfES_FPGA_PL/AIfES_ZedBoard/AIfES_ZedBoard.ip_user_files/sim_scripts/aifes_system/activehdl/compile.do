transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/axi_infrastructure_v1_1_0
vlib activehdl/axi_vip_v1_1_19
vlib activehdl/processing_system7_vip_v1_0_21
vlib activehdl/xil_defaultlib
vlib activehdl/lib_cdc_v1_0_3
vlib activehdl/proc_sys_reset_v5_0_16
vlib activehdl/xlconstant_v1_1_9
vlib activehdl/smartconnect_v1_0
vlib activehdl/axi_register_slice_v2_1_33
vlib activehdl/xbip_utils_v3_0_14
vlib activehdl/axi_utils_v2_0_10
vlib activehdl/xbip_pipe_v3_0_10
vlib activehdl/xbip_dsp48_wrapper_v3_0_6
vlib activehdl/mult_gen_v12_0_22
vlib activehdl/floating_point_v7_1_19

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap axi_infrastructure_v1_1_0 activehdl/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_19 activehdl/axi_vip_v1_1_19
vmap processing_system7_vip_v1_0_21 activehdl/processing_system7_vip_v1_0_21
vmap xil_defaultlib activehdl/xil_defaultlib
vmap lib_cdc_v1_0_3 activehdl/lib_cdc_v1_0_3
vmap proc_sys_reset_v5_0_16 activehdl/proc_sys_reset_v5_0_16
vmap xlconstant_v1_1_9 activehdl/xlconstant_v1_1_9
vmap smartconnect_v1_0 activehdl/smartconnect_v1_0
vmap axi_register_slice_v2_1_33 activehdl/axi_register_slice_v2_1_33
vmap xbip_utils_v3_0_14 activehdl/xbip_utils_v3_0_14
vmap axi_utils_v2_0_10 activehdl/axi_utils_v2_0_10
vmap xbip_pipe_v3_0_10 activehdl/xbip_pipe_v3_0_10
vmap xbip_dsp48_wrapper_v3_0_6 activehdl/xbip_dsp48_wrapper_v3_0_6
vmap mult_gen_v12_0_22 activehdl/mult_gen_v12_0_22
vmap floating_point_v7_1_19 activehdl/floating_point_v7_1_19

vlog -work xilinx_vip  -sv2k12 "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93  \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_19  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/8c45/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_21  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_processing_system7_0_0/sim/aifes_system_processing_system7_0_0.v" \
"../../../bd/aifes_system/ipshared/5621/hdl/aifes_mac_accel_slave_lite_v1_0_S00_AXI.v" \
"../../../bd/aifes_system/ipshared/5621/5b4d/controller.v" \
"../../../bd/aifes_system/ipshared/5621/hdl/aifes_mac_accel.v" \
"../../../bd/aifes_system/ip/aifes_system_aifes_mac_accel_0_0/sim/aifes_system_aifes_mac_accel_0_0.v" \

vcom -work lib_cdc_v1_0_3 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/2a4f/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_16 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0831/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/aifes_system/ip/aifes_system_proc_sys_reset_0_0/sim/aifes_system_proc_sys_reset_0_0.vhd" \

vlog -work xlconstant_v1_1_9  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/e2d2/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_0/sim/bd_ee15_one_0.v" \

vcom -work xil_defaultlib -93  \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_1/sim/bd_ee15_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f49a/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_2/sim/bd_ee15_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/2da8/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_3/sim/bd_ee15_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/63ed/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_4/sim/bd_ee15_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/cef3/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_5/sim/bd_ee15_s00a2s_0.sv" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_6/sim/bd_ee15_sarn_0.sv" \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_7/sim/bd_ee15_srn_0.sv" \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_8/sim/bd_ee15_sawn_0.sv" \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_9/sim/bd_ee15_swn_0.sv" \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_10/sim/bd_ee15_sbn_0.sv" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/7f4f/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_11/sim/bd_ee15_m00s2a_0.sv" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/37bc/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/ip/ip_12/sim/bd_ee15_m00e_0.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/bd_0/sim/bd_ee15.v" \

vlog -work smartconnect_v1_0  -sv2k12 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/3718/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work axi_register_slice_v2_1_33  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/3ee4/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_axi_smc_0/sim/aifes_system_axi_smc_0.v" \

vcom -work xbip_utils_v3_0_14 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/b27f/hdl/xbip_utils_v3_0_vh_rfs.vhd" \

vcom -work axi_utils_v2_0_10 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/7e77/hdl/axi_utils_v2_0_vh_rfs.vhd" \

vcom -work xbip_pipe_v3_0_10 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/d531/hdl/xbip_pipe_v3_0_vh_rfs.vhd" \

vcom -work xbip_dsp48_wrapper_v3_0_6 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f596/hdl/xbip_dsp48_wrapper_v3_0_vh_rfs.vhd" \

vcom -work mult_gen_v12_0_22 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/e765/hdl/mult_gen_v12_0_vh_rfs.vhd" \

vcom -work floating_point_v7_1_19 -93  \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/bf3d/hdl/floating_point_v7_1_rfs.vhd" \

vlog -work floating_point_v7_1_19  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/bf3d/hdl/floating_point_v7_1_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/ec67/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/86fe/hdl" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ipshared/0127/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l processing_system7_vip_v1_0_21 -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 -l xlconstant_v1_1_9 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_6 -l mult_gen_v12_0_22 -l floating_point_v7_1_19 \
"../../../bd/aifes_system/ip/aifes_system_floating_point_0_0/sim/aifes_system_floating_point_0_0.v" \
"../../../bd/aifes_system/ip/aifes_system_xlconstant_0_0/sim/aifes_system_xlconstant_0_0.v" \
"../../../bd/aifes_system/sim/aifes_system.v" \

vlog -work xil_defaultlib \
"glbl.v"

