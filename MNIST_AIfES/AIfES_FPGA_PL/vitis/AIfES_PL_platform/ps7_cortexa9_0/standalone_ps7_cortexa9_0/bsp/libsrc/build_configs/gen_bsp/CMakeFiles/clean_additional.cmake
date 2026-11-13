# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "C:\\vivado_tutorial\\AIfES_FPGA_PL\\vitis\\AIfES_PL_platform\\ps7_cortexa9_0\\standalone_ps7_cortexa9_0\\bsp\\include\\sleep.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PL\\vitis\\AIfES_PL_platform\\ps7_cortexa9_0\\standalone_ps7_cortexa9_0\\bsp\\include\\xiltimer.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PL\\vitis\\AIfES_PL_platform\\ps7_cortexa9_0\\standalone_ps7_cortexa9_0\\bsp\\include\\xtimer_config.h"
  "C:\\vivado_tutorial\\AIfES_FPGA_PL\\vitis\\AIfES_PL_platform\\ps7_cortexa9_0\\standalone_ps7_cortexa9_0\\bsp\\lib\\libxiltimer.a"
  )
endif()
