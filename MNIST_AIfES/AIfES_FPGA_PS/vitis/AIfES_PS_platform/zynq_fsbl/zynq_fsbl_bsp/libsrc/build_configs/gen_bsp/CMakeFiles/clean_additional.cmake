# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\diskio.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\ff.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\ffconf.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\sleep.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\xilffs.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\xilffs_config.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\xilrsa.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\xiltimer.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\include\\xtimer_config.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\lib\\libxilffs.a"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\lib\\libxilrsa.a"
  "C:\\vivado_tutorial\\AIfES_FPGA_PS\\vitis\\AIfES_PS_platform\\zynq_fsbl\\zynq_fsbl_bsp\\lib\\libxiltimer.a"
  )
endif()
