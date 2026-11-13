-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Sat Nov  7 12:24:25 2026
-- Host        : PC_de_Yassir running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/igouz/Desktop/ISMIN/EI24_3A/FPGA/AIfES/AIfES_ZedBoard/AIfES_ZedBoard.gen/sources_1/bd/aifes_system/ip/aifes_system_aifes_mac_accel_0_0/aifes_system_aifes_mac_accel_0_0_sim_netlist.vhdl
-- Design      : aifes_system_aifes_mac_accel_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity aifes_system_aifes_mac_accel_0_0_aifes_mac_accel_slave_lite_v1_0_S00_AXI is
  port (
    bvalid_reg_reg_0 : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    rvalid_reg_reg_0 : out STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \slv_reg2_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \slv_reg1_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \slv_reg0_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    done : in STD_LOGIC;
    \rdata_reg_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of aifes_system_aifes_mac_accel_0_0_aifes_mac_accel_slave_lite_v1_0_S00_AXI : entity is "aifes_mac_accel_slave_lite_v1_0_S00_AXI";
end aifes_system_aifes_mac_accel_0_0_aifes_mac_accel_slave_lite_v1_0_S00_AXI;

architecture STRUCTURE of aifes_system_aifes_mac_accel_0_0_aifes_mac_accel_slave_lite_v1_0_S00_AXI is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal aw_pending : STD_LOGIC;
  signal aw_pending0 : STD_LOGIC;
  signal aw_pending_i_1_n_0 : STD_LOGIC;
  signal \awaddr_hold[2]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_hold[3]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_hold[4]_i_1_n_0\ : STD_LOGIC;
  signal bvalid_reg_i_1_n_0 : STD_LOGIC;
  signal \^bvalid_reg_reg_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 7 );
  signal p_1_in0 : STD_LOGIC;
  signal rdata_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \rdata_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[10]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[11]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[13]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[14]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[16]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[17]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[18]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[19]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[1]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[20]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[21]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[22]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[23]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[24]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[25]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[26]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[27]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[28]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[29]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[2]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[30]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[31]_i_1_n_0\ : STD_LOGIC;
  signal \rdata_reg[31]_i_3_n_0\ : STD_LOGIC;
  signal \rdata_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[5]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[6]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_reg[9]_i_2_n_0\ : STD_LOGIC;
  signal rvalid_reg_i_1_n_0 : STD_LOGIC;
  signal \^rvalid_reg_reg_0\ : STD_LOGIC;
  signal \^slv_reg0_reg[31]_0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg1[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[7]_i_1_n_0\ : STD_LOGIC;
  signal \^slv_reg1_reg[31]_0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg2[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[7]_i_1_n_0\ : STD_LOGIC;
  signal \^slv_reg2_reg[31]_0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg4[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg4[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg4[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg4[7]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[10]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[11]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[12]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[13]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[14]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[15]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[16]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[17]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[18]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[19]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[1]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[20]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[21]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[22]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[23]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[24]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[25]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[26]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[27]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[28]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[29]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[2]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[30]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[31]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[3]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[4]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[5]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[6]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[7]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[8]\ : STD_LOGIC;
  signal \slv_reg4_reg_n_0_[9]\ : STD_LOGIC;
  signal w_pending_i_1_n_0 : STD_LOGIC;
  signal w_pending_reg_n_0 : STD_LOGIC;
  signal wdata_hold : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal wdata_hold0 : STD_LOGIC;
  signal \wstrb_hold_reg_n_0_[0]\ : STD_LOGIC;
  signal \wstrb_hold_reg_n_0_[2]\ : STD_LOGIC;
  signal \wstrb_hold_reg_n_0_[3]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of aw_pending_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of bvalid_reg_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of rvalid_reg_i_1 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of s00_axi_arready_INST_0 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of s00_axi_awready_INST_0 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of s00_axi_wready_INST_0 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \slv_reg4[31]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of w_pending_i_1 : label is "soft_lutpair0";
begin
  Q(0) <= \^q\(0);
  SR(0) <= \^sr\(0);
  bvalid_reg_reg_0 <= \^bvalid_reg_reg_0\;
  rvalid_reg_reg_0 <= \^rvalid_reg_reg_0\;
  \slv_reg0_reg[31]_0\(31 downto 0) <= \^slv_reg0_reg[31]_0\(31 downto 0);
  \slv_reg1_reg[31]_0\(31 downto 0) <= \^slv_reg1_reg[31]_0\(31 downto 0);
  \slv_reg2_reg[31]_0\(31 downto 0) <= \^slv_reg2_reg[31]_0\(31 downto 0);
\a_latched[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^sr\(0)
    );
aw_pending_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C008C0C8"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_aresetn,
      I2 => aw_pending,
      I3 => \^bvalid_reg_reg_0\,
      I4 => w_pending_reg_n_0,
      O => aw_pending_i_1_n_0
    );
aw_pending_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_pending_i_1_n_0,
      Q => aw_pending,
      R => '0'
    );
\awaddr_hold[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_awvalid,
      I2 => \^bvalid_reg_reg_0\,
      I3 => aw_pending,
      I4 => p_0_in(0),
      O => \awaddr_hold[2]_i_1_n_0\
    );
\awaddr_hold[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_awvalid,
      I2 => \^bvalid_reg_reg_0\,
      I3 => aw_pending,
      I4 => p_0_in(1),
      O => \awaddr_hold[3]_i_1_n_0\
    );
\awaddr_hold[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => s00_axi_awvalid,
      I2 => \^bvalid_reg_reg_0\,
      I3 => aw_pending,
      I4 => p_0_in(2),
      O => \awaddr_hold[4]_i_1_n_0\
    );
\awaddr_hold_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \awaddr_hold[2]_i_1_n_0\,
      Q => p_0_in(0),
      R => \^sr\(0)
    );
\awaddr_hold_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \awaddr_hold[3]_i_1_n_0\,
      Q => p_0_in(1),
      R => \^sr\(0)
    );
\awaddr_hold_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \awaddr_hold[4]_i_1_n_0\,
      Q => p_0_in(2),
      R => \^sr\(0)
    );
bvalid_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F88"
    )
        port map (
      I0 => w_pending_reg_n_0,
      I1 => aw_pending,
      I2 => s00_axi_bready,
      I3 => \^bvalid_reg_reg_0\,
      O => bvalid_reg_i_1_n_0
    );
bvalid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => bvalid_reg_i_1_n_0,
      Q => \^bvalid_reg_reg_0\,
      R => \^sr\(0)
    );
\rdata_reg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3A0A3A3A3A0A0A0A"
    )
        port map (
      I0 => \rdata_reg[0]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => done,
      I4 => s00_axi_araddr(0),
      I5 => \^q\(0),
      O => rdata_reg(0)
    );
\rdata_reg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(0),
      I1 => \^slv_reg2_reg[31]_0\(0),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(0),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(0),
      O => \rdata_reg[0]_i_2_n_0\
    );
\rdata_reg[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[10]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[10]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(10)
    );
\rdata_reg[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(10),
      I1 => \^slv_reg2_reg[31]_0\(10),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(10),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(10),
      O => \rdata_reg[10]_i_2_n_0\
    );
\rdata_reg[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[11]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[11]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(11)
    );
\rdata_reg[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(11),
      I1 => \^slv_reg2_reg[31]_0\(11),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(11),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(11),
      O => \rdata_reg[11]_i_2_n_0\
    );
\rdata_reg[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[12]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[12]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(12)
    );
\rdata_reg[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(12),
      I1 => \^slv_reg2_reg[31]_0\(12),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(12),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(12),
      O => \rdata_reg[12]_i_2_n_0\
    );
\rdata_reg[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[13]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[13]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(13)
    );
\rdata_reg[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(13),
      I1 => \^slv_reg2_reg[31]_0\(13),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(13),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(13),
      O => \rdata_reg[13]_i_2_n_0\
    );
\rdata_reg[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[14]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[14]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(14)
    );
\rdata_reg[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(14),
      I1 => \^slv_reg2_reg[31]_0\(14),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(14),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(14),
      O => \rdata_reg[14]_i_2_n_0\
    );
\rdata_reg[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[15]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[15]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(15)
    );
\rdata_reg[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(15),
      I1 => \^slv_reg2_reg[31]_0\(15),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(15),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(15),
      O => \rdata_reg[15]_i_2_n_0\
    );
\rdata_reg[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[16]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[16]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(16)
    );
\rdata_reg[16]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(16),
      I1 => \^slv_reg2_reg[31]_0\(16),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(16),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(16),
      O => \rdata_reg[16]_i_2_n_0\
    );
\rdata_reg[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[17]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[17]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(17)
    );
\rdata_reg[17]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(17),
      I1 => \^slv_reg2_reg[31]_0\(17),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(17),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(17),
      O => \rdata_reg[17]_i_2_n_0\
    );
\rdata_reg[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[18]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[18]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(18)
    );
\rdata_reg[18]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(18),
      I1 => \^slv_reg2_reg[31]_0\(18),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(18),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(18),
      O => \rdata_reg[18]_i_2_n_0\
    );
\rdata_reg[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[19]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[19]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(19)
    );
\rdata_reg[19]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(19),
      I1 => \^slv_reg2_reg[31]_0\(19),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(19),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(19),
      O => \rdata_reg[19]_i_2_n_0\
    );
\rdata_reg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[1]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[1]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(1)
    );
\rdata_reg[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(1),
      I1 => \^slv_reg2_reg[31]_0\(1),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(1),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(1),
      O => \rdata_reg[1]_i_2_n_0\
    );
\rdata_reg[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[20]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[20]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(20)
    );
\rdata_reg[20]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(20),
      I1 => \^slv_reg2_reg[31]_0\(20),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(20),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(20),
      O => \rdata_reg[20]_i_2_n_0\
    );
\rdata_reg[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[21]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[21]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(21)
    );
\rdata_reg[21]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(21),
      I1 => \^slv_reg2_reg[31]_0\(21),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(21),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(21),
      O => \rdata_reg[21]_i_2_n_0\
    );
\rdata_reg[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[22]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[22]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(22)
    );
\rdata_reg[22]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(22),
      I1 => \^slv_reg2_reg[31]_0\(22),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(22),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(22),
      O => \rdata_reg[22]_i_2_n_0\
    );
\rdata_reg[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[23]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[23]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(23)
    );
\rdata_reg[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(23),
      I1 => \^slv_reg2_reg[31]_0\(23),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(23),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(23),
      O => \rdata_reg[23]_i_2_n_0\
    );
\rdata_reg[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[24]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[24]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(24)
    );
\rdata_reg[24]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(24),
      I1 => \^slv_reg2_reg[31]_0\(24),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(24),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(24),
      O => \rdata_reg[24]_i_2_n_0\
    );
\rdata_reg[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[25]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[25]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(25)
    );
\rdata_reg[25]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(25),
      I1 => \^slv_reg2_reg[31]_0\(25),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(25),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(25),
      O => \rdata_reg[25]_i_2_n_0\
    );
\rdata_reg[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[26]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[26]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(26)
    );
\rdata_reg[26]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(26),
      I1 => \^slv_reg2_reg[31]_0\(26),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(26),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(26),
      O => \rdata_reg[26]_i_2_n_0\
    );
\rdata_reg[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[27]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[27]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(27)
    );
\rdata_reg[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(27),
      I1 => \^slv_reg2_reg[31]_0\(27),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(27),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(27),
      O => \rdata_reg[27]_i_2_n_0\
    );
\rdata_reg[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[28]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[28]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(28)
    );
\rdata_reg[28]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(28),
      I1 => \^slv_reg2_reg[31]_0\(28),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(28),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(28),
      O => \rdata_reg[28]_i_2_n_0\
    );
\rdata_reg[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[29]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[29]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(29)
    );
\rdata_reg[29]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(29),
      I1 => \^slv_reg2_reg[31]_0\(29),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(29),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(29),
      O => \rdata_reg[29]_i_2_n_0\
    );
\rdata_reg[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[2]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[2]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(2)
    );
\rdata_reg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(2),
      I1 => \^slv_reg2_reg[31]_0\(2),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(2),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(2),
      O => \rdata_reg[2]_i_2_n_0\
    );
\rdata_reg[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[30]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[30]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(30)
    );
\rdata_reg[30]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(30),
      I1 => \^slv_reg2_reg[31]_0\(30),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(30),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(30),
      O => \rdata_reg[30]_i_2_n_0\
    );
\rdata_reg[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^rvalid_reg_reg_0\,
      O => \rdata_reg[31]_i_1_n_0\
    );
\rdata_reg[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[31]_i_3_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[31]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(31)
    );
\rdata_reg[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(31),
      I1 => \^slv_reg2_reg[31]_0\(31),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(31),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(31),
      O => \rdata_reg[31]_i_3_n_0\
    );
\rdata_reg[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[3]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[3]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(3)
    );
\rdata_reg[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(3),
      I1 => \^slv_reg2_reg[31]_0\(3),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(3),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(3),
      O => \rdata_reg[3]_i_2_n_0\
    );
\rdata_reg[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[4]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[4]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(4)
    );
\rdata_reg[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(4),
      I1 => \^slv_reg2_reg[31]_0\(4),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(4),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(4),
      O => \rdata_reg[4]_i_2_n_0\
    );
\rdata_reg[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[5]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[5]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(5)
    );
\rdata_reg[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(5),
      I1 => \^slv_reg2_reg[31]_0\(5),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(5),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(5),
      O => \rdata_reg[5]_i_2_n_0\
    );
\rdata_reg[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[6]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[6]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(6)
    );
\rdata_reg[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(6),
      I1 => \^slv_reg2_reg[31]_0\(6),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(6),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(6),
      O => \rdata_reg[6]_i_2_n_0\
    );
\rdata_reg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[7]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[7]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(7)
    );
\rdata_reg[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(7),
      I1 => \^slv_reg2_reg[31]_0\(7),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(7),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(7),
      O => \rdata_reg[7]_i_2_n_0\
    );
\rdata_reg[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[8]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[8]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(8)
    );
\rdata_reg[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(8),
      I1 => \^slv_reg2_reg[31]_0\(8),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(8),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(8),
      O => \rdata_reg[8]_i_2_n_0\
    );
\rdata_reg[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0A3A0A"
    )
        port map (
      I0 => \rdata_reg[9]_i_2_n_0\,
      I1 => s00_axi_araddr(1),
      I2 => s00_axi_araddr(2),
      I3 => \slv_reg4_reg_n_0_[9]\,
      I4 => s00_axi_araddr(0),
      O => rdata_reg(9)
    );
\rdata_reg[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rdata_reg_reg[31]_0\(9),
      I1 => \^slv_reg2_reg[31]_0\(9),
      I2 => s00_axi_araddr(1),
      I3 => \^slv_reg1_reg[31]_0\(9),
      I4 => s00_axi_araddr(0),
      I5 => \^slv_reg0_reg[31]_0\(9),
      O => \rdata_reg[9]_i_2_n_0\
    );
\rdata_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(0),
      Q => s00_axi_rdata(0),
      R => \^sr\(0)
    );
\rdata_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(10),
      Q => s00_axi_rdata(10),
      R => \^sr\(0)
    );
\rdata_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(11),
      Q => s00_axi_rdata(11),
      R => \^sr\(0)
    );
\rdata_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(12),
      Q => s00_axi_rdata(12),
      R => \^sr\(0)
    );
\rdata_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(13),
      Q => s00_axi_rdata(13),
      R => \^sr\(0)
    );
\rdata_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(14),
      Q => s00_axi_rdata(14),
      R => \^sr\(0)
    );
\rdata_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(15),
      Q => s00_axi_rdata(15),
      R => \^sr\(0)
    );
\rdata_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(16),
      Q => s00_axi_rdata(16),
      R => \^sr\(0)
    );
\rdata_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(17),
      Q => s00_axi_rdata(17),
      R => \^sr\(0)
    );
\rdata_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(18),
      Q => s00_axi_rdata(18),
      R => \^sr\(0)
    );
\rdata_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(19),
      Q => s00_axi_rdata(19),
      R => \^sr\(0)
    );
\rdata_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(1),
      Q => s00_axi_rdata(1),
      R => \^sr\(0)
    );
\rdata_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(20),
      Q => s00_axi_rdata(20),
      R => \^sr\(0)
    );
\rdata_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(21),
      Q => s00_axi_rdata(21),
      R => \^sr\(0)
    );
\rdata_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(22),
      Q => s00_axi_rdata(22),
      R => \^sr\(0)
    );
\rdata_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(23),
      Q => s00_axi_rdata(23),
      R => \^sr\(0)
    );
\rdata_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(24),
      Q => s00_axi_rdata(24),
      R => \^sr\(0)
    );
\rdata_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(25),
      Q => s00_axi_rdata(25),
      R => \^sr\(0)
    );
\rdata_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(26),
      Q => s00_axi_rdata(26),
      R => \^sr\(0)
    );
\rdata_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(27),
      Q => s00_axi_rdata(27),
      R => \^sr\(0)
    );
\rdata_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(28),
      Q => s00_axi_rdata(28),
      R => \^sr\(0)
    );
\rdata_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(29),
      Q => s00_axi_rdata(29),
      R => \^sr\(0)
    );
\rdata_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(2),
      Q => s00_axi_rdata(2),
      R => \^sr\(0)
    );
\rdata_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(30),
      Q => s00_axi_rdata(30),
      R => \^sr\(0)
    );
\rdata_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(31),
      Q => s00_axi_rdata(31),
      R => \^sr\(0)
    );
\rdata_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(3),
      Q => s00_axi_rdata(3),
      R => \^sr\(0)
    );
\rdata_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(4),
      Q => s00_axi_rdata(4),
      R => \^sr\(0)
    );
\rdata_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(5),
      Q => s00_axi_rdata(5),
      R => \^sr\(0)
    );
\rdata_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(6),
      Q => s00_axi_rdata(6),
      R => \^sr\(0)
    );
\rdata_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(7),
      Q => s00_axi_rdata(7),
      R => \^sr\(0)
    );
\rdata_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(8),
      Q => s00_axi_rdata(8),
      R => \^sr\(0)
    );
\rdata_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rdata_reg[31]_i_1_n_0\,
      D => rdata_reg(9),
      Q => s00_axi_rdata(9),
      R => \^sr\(0)
    );
rvalid_reg_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => s00_axi_rready,
      I2 => \^rvalid_reg_reg_0\,
      O => rvalid_reg_i_1_n_0
    );
rvalid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rvalid_reg_i_1_n_0,
      Q => \^rvalid_reg_reg_0\,
      R => \^sr\(0)
    );
s00_axi_arready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^rvalid_reg_reg_0\,
      O => s00_axi_arready
    );
s00_axi_awready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aw_pending,
      I1 => \^bvalid_reg_reg_0\,
      O => s00_axi_awready
    );
s00_axi_wready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => w_pending_reg_n_0,
      I1 => \^bvalid_reg_reg_0\,
      O => s00_axi_wready
    );
\slv_reg0[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => p_1_in0,
      O => p_1_in(15)
    );
\slv_reg0[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => \wstrb_hold_reg_n_0_[2]\,
      O => p_1_in(23)
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => \wstrb_hold_reg_n_0_[3]\,
      O => p_1_in(31)
    );
\slv_reg0[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => \wstrb_hold_reg_n_0_[0]\,
      O => p_1_in(7)
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(0),
      Q => \^slv_reg0_reg[31]_0\(0),
      R => \^sr\(0)
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(10),
      Q => \^slv_reg0_reg[31]_0\(10),
      R => \^sr\(0)
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(11),
      Q => \^slv_reg0_reg[31]_0\(11),
      R => \^sr\(0)
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(12),
      Q => \^slv_reg0_reg[31]_0\(12),
      R => \^sr\(0)
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(13),
      Q => \^slv_reg0_reg[31]_0\(13),
      R => \^sr\(0)
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(14),
      Q => \^slv_reg0_reg[31]_0\(14),
      R => \^sr\(0)
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(15),
      Q => \^slv_reg0_reg[31]_0\(15),
      R => \^sr\(0)
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(16),
      Q => \^slv_reg0_reg[31]_0\(16),
      R => \^sr\(0)
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(17),
      Q => \^slv_reg0_reg[31]_0\(17),
      R => \^sr\(0)
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(18),
      Q => \^slv_reg0_reg[31]_0\(18),
      R => \^sr\(0)
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(19),
      Q => \^slv_reg0_reg[31]_0\(19),
      R => \^sr\(0)
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(1),
      Q => \^slv_reg0_reg[31]_0\(1),
      R => \^sr\(0)
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(20),
      Q => \^slv_reg0_reg[31]_0\(20),
      R => \^sr\(0)
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(21),
      Q => \^slv_reg0_reg[31]_0\(21),
      R => \^sr\(0)
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(22),
      Q => \^slv_reg0_reg[31]_0\(22),
      R => \^sr\(0)
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => wdata_hold(23),
      Q => \^slv_reg0_reg[31]_0\(23),
      R => \^sr\(0)
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(24),
      Q => \^slv_reg0_reg[31]_0\(24),
      R => \^sr\(0)
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(25),
      Q => \^slv_reg0_reg[31]_0\(25),
      R => \^sr\(0)
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(26),
      Q => \^slv_reg0_reg[31]_0\(26),
      R => \^sr\(0)
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(27),
      Q => \^slv_reg0_reg[31]_0\(27),
      R => \^sr\(0)
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(28),
      Q => \^slv_reg0_reg[31]_0\(28),
      R => \^sr\(0)
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(29),
      Q => \^slv_reg0_reg[31]_0\(29),
      R => \^sr\(0)
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(2),
      Q => \^slv_reg0_reg[31]_0\(2),
      R => \^sr\(0)
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(30),
      Q => \^slv_reg0_reg[31]_0\(30),
      R => \^sr\(0)
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => wdata_hold(31),
      Q => \^slv_reg0_reg[31]_0\(31),
      R => \^sr\(0)
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(3),
      Q => \^slv_reg0_reg[31]_0\(3),
      R => \^sr\(0)
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(4),
      Q => \^slv_reg0_reg[31]_0\(4),
      R => \^sr\(0)
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(5),
      Q => \^slv_reg0_reg[31]_0\(5),
      R => \^sr\(0)
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(6),
      Q => \^slv_reg0_reg[31]_0\(6),
      R => \^sr\(0)
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => wdata_hold(7),
      Q => \^slv_reg0_reg[31]_0\(7),
      R => \^sr\(0)
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(8),
      Q => \^slv_reg0_reg[31]_0\(8),
      R => \^sr\(0)
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => wdata_hold(9),
      Q => \^slv_reg0_reg[31]_0\(9),
      R => \^sr\(0)
    );
\slv_reg1[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => p_1_in0,
      I4 => p_0_in(0),
      O => \slv_reg1[15]_i_1_n_0\
    );
\slv_reg1[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => \wstrb_hold_reg_n_0_[2]\,
      I4 => p_0_in(0),
      O => \slv_reg1[23]_i_1_n_0\
    );
\slv_reg1[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => \wstrb_hold_reg_n_0_[3]\,
      I4 => p_0_in(0),
      O => \slv_reg1[31]_i_1_n_0\
    );
\slv_reg1[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => \wstrb_hold_reg_n_0_[0]\,
      I4 => p_0_in(0),
      O => \slv_reg1[7]_i_1_n_0\
    );
\slv_reg1_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(0),
      Q => \^slv_reg1_reg[31]_0\(0),
      R => \^sr\(0)
    );
\slv_reg1_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(10),
      Q => \^slv_reg1_reg[31]_0\(10),
      R => \^sr\(0)
    );
\slv_reg1_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(11),
      Q => \^slv_reg1_reg[31]_0\(11),
      R => \^sr\(0)
    );
\slv_reg1_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(12),
      Q => \^slv_reg1_reg[31]_0\(12),
      R => \^sr\(0)
    );
\slv_reg1_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(13),
      Q => \^slv_reg1_reg[31]_0\(13),
      R => \^sr\(0)
    );
\slv_reg1_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(14),
      Q => \^slv_reg1_reg[31]_0\(14),
      R => \^sr\(0)
    );
\slv_reg1_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(15),
      Q => \^slv_reg1_reg[31]_0\(15),
      R => \^sr\(0)
    );
\slv_reg1_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(16),
      Q => \^slv_reg1_reg[31]_0\(16),
      R => \^sr\(0)
    );
\slv_reg1_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(17),
      Q => \^slv_reg1_reg[31]_0\(17),
      R => \^sr\(0)
    );
\slv_reg1_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(18),
      Q => \^slv_reg1_reg[31]_0\(18),
      R => \^sr\(0)
    );
\slv_reg1_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(19),
      Q => \^slv_reg1_reg[31]_0\(19),
      R => \^sr\(0)
    );
\slv_reg1_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(1),
      Q => \^slv_reg1_reg[31]_0\(1),
      R => \^sr\(0)
    );
\slv_reg1_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(20),
      Q => \^slv_reg1_reg[31]_0\(20),
      R => \^sr\(0)
    );
\slv_reg1_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(21),
      Q => \^slv_reg1_reg[31]_0\(21),
      R => \^sr\(0)
    );
\slv_reg1_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(22),
      Q => \^slv_reg1_reg[31]_0\(22),
      R => \^sr\(0)
    );
\slv_reg1_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => wdata_hold(23),
      Q => \^slv_reg1_reg[31]_0\(23),
      R => \^sr\(0)
    );
\slv_reg1_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(24),
      Q => \^slv_reg1_reg[31]_0\(24),
      R => \^sr\(0)
    );
\slv_reg1_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(25),
      Q => \^slv_reg1_reg[31]_0\(25),
      R => \^sr\(0)
    );
\slv_reg1_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(26),
      Q => \^slv_reg1_reg[31]_0\(26),
      R => \^sr\(0)
    );
\slv_reg1_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(27),
      Q => \^slv_reg1_reg[31]_0\(27),
      R => \^sr\(0)
    );
\slv_reg1_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(28),
      Q => \^slv_reg1_reg[31]_0\(28),
      R => \^sr\(0)
    );
\slv_reg1_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(29),
      Q => \^slv_reg1_reg[31]_0\(29),
      R => \^sr\(0)
    );
\slv_reg1_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(2),
      Q => \^slv_reg1_reg[31]_0\(2),
      R => \^sr\(0)
    );
\slv_reg1_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(30),
      Q => \^slv_reg1_reg[31]_0\(30),
      R => \^sr\(0)
    );
\slv_reg1_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => wdata_hold(31),
      Q => \^slv_reg1_reg[31]_0\(31),
      R => \^sr\(0)
    );
\slv_reg1_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(3),
      Q => \^slv_reg1_reg[31]_0\(3),
      R => \^sr\(0)
    );
\slv_reg1_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(4),
      Q => \^slv_reg1_reg[31]_0\(4),
      R => \^sr\(0)
    );
\slv_reg1_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(5),
      Q => \^slv_reg1_reg[31]_0\(5),
      R => \^sr\(0)
    );
\slv_reg1_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(6),
      Q => \^slv_reg1_reg[31]_0\(6),
      R => \^sr\(0)
    );
\slv_reg1_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => wdata_hold(7),
      Q => \^slv_reg1_reg[31]_0\(7),
      R => \^sr\(0)
    );
\slv_reg1_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(8),
      Q => \^slv_reg1_reg[31]_0\(8),
      R => \^sr\(0)
    );
\slv_reg1_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => wdata_hold(9),
      Q => \^slv_reg1_reg[31]_0\(9),
      R => \^sr\(0)
    );
\slv_reg2[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => p_1_in0,
      I4 => p_0_in(1),
      O => \slv_reg2[15]_i_1_n_0\
    );
\slv_reg2[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => \wstrb_hold_reg_n_0_[2]\,
      I4 => p_0_in(1),
      O => \slv_reg2[23]_i_1_n_0\
    );
\slv_reg2[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => \wstrb_hold_reg_n_0_[3]\,
      I4 => p_0_in(1),
      O => \slv_reg2[31]_i_1_n_0\
    );
\slv_reg2[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => \wstrb_hold_reg_n_0_[0]\,
      I4 => p_0_in(1),
      O => \slv_reg2[7]_i_1_n_0\
    );
\slv_reg2_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(0),
      Q => \^slv_reg2_reg[31]_0\(0),
      R => \^sr\(0)
    );
\slv_reg2_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(10),
      Q => \^slv_reg2_reg[31]_0\(10),
      R => \^sr\(0)
    );
\slv_reg2_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(11),
      Q => \^slv_reg2_reg[31]_0\(11),
      R => \^sr\(0)
    );
\slv_reg2_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(12),
      Q => \^slv_reg2_reg[31]_0\(12),
      R => \^sr\(0)
    );
\slv_reg2_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(13),
      Q => \^slv_reg2_reg[31]_0\(13),
      R => \^sr\(0)
    );
\slv_reg2_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(14),
      Q => \^slv_reg2_reg[31]_0\(14),
      R => \^sr\(0)
    );
\slv_reg2_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(15),
      Q => \^slv_reg2_reg[31]_0\(15),
      R => \^sr\(0)
    );
\slv_reg2_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(16),
      Q => \^slv_reg2_reg[31]_0\(16),
      R => \^sr\(0)
    );
\slv_reg2_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(17),
      Q => \^slv_reg2_reg[31]_0\(17),
      R => \^sr\(0)
    );
\slv_reg2_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(18),
      Q => \^slv_reg2_reg[31]_0\(18),
      R => \^sr\(0)
    );
\slv_reg2_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(19),
      Q => \^slv_reg2_reg[31]_0\(19),
      R => \^sr\(0)
    );
\slv_reg2_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(1),
      Q => \^slv_reg2_reg[31]_0\(1),
      R => \^sr\(0)
    );
\slv_reg2_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(20),
      Q => \^slv_reg2_reg[31]_0\(20),
      R => \^sr\(0)
    );
\slv_reg2_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(21),
      Q => \^slv_reg2_reg[31]_0\(21),
      R => \^sr\(0)
    );
\slv_reg2_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(22),
      Q => \^slv_reg2_reg[31]_0\(22),
      R => \^sr\(0)
    );
\slv_reg2_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => wdata_hold(23),
      Q => \^slv_reg2_reg[31]_0\(23),
      R => \^sr\(0)
    );
\slv_reg2_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(24),
      Q => \^slv_reg2_reg[31]_0\(24),
      R => \^sr\(0)
    );
\slv_reg2_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(25),
      Q => \^slv_reg2_reg[31]_0\(25),
      R => \^sr\(0)
    );
\slv_reg2_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(26),
      Q => \^slv_reg2_reg[31]_0\(26),
      R => \^sr\(0)
    );
\slv_reg2_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(27),
      Q => \^slv_reg2_reg[31]_0\(27),
      R => \^sr\(0)
    );
\slv_reg2_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(28),
      Q => \^slv_reg2_reg[31]_0\(28),
      R => \^sr\(0)
    );
\slv_reg2_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(29),
      Q => \^slv_reg2_reg[31]_0\(29),
      R => \^sr\(0)
    );
\slv_reg2_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(2),
      Q => \^slv_reg2_reg[31]_0\(2),
      R => \^sr\(0)
    );
\slv_reg2_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(30),
      Q => \^slv_reg2_reg[31]_0\(30),
      R => \^sr\(0)
    );
\slv_reg2_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => wdata_hold(31),
      Q => \^slv_reg2_reg[31]_0\(31),
      R => \^sr\(0)
    );
\slv_reg2_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(3),
      Q => \^slv_reg2_reg[31]_0\(3),
      R => \^sr\(0)
    );
\slv_reg2_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(4),
      Q => \^slv_reg2_reg[31]_0\(4),
      R => \^sr\(0)
    );
\slv_reg2_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(5),
      Q => \^slv_reg2_reg[31]_0\(5),
      R => \^sr\(0)
    );
\slv_reg2_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(6),
      Q => \^slv_reg2_reg[31]_0\(6),
      R => \^sr\(0)
    );
\slv_reg2_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => wdata_hold(7),
      Q => \^slv_reg2_reg[31]_0\(7),
      R => \^sr\(0)
    );
\slv_reg2_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(8),
      Q => \^slv_reg2_reg[31]_0\(8),
      R => \^sr\(0)
    );
\slv_reg2_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => wdata_hold(9),
      Q => \^slv_reg2_reg[31]_0\(9),
      R => \^sr\(0)
    );
\slv_reg4[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => p_1_in0,
      O => \slv_reg4[15]_i_1_n_0\
    );
\slv_reg4[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => \wstrb_hold_reg_n_0_[2]\,
      O => \slv_reg4[23]_i_1_n_0\
    );
\slv_reg4[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => \wstrb_hold_reg_n_0_[3]\,
      O => \slv_reg4[31]_i_1_n_0\
    );
\slv_reg4[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => aw_pending,
      I1 => \^bvalid_reg_reg_0\,
      I2 => w_pending_reg_n_0,
      O => aw_pending0
    );
\slv_reg4[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => aw_pending0,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => \wstrb_hold_reg_n_0_[0]\,
      O => \slv_reg4[7]_i_1_n_0\
    );
\slv_reg4_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(0),
      Q => \^q\(0),
      R => \^sr\(0)
    );
\slv_reg4_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(10),
      Q => \slv_reg4_reg_n_0_[10]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(11),
      Q => \slv_reg4_reg_n_0_[11]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(12),
      Q => \slv_reg4_reg_n_0_[12]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(13),
      Q => \slv_reg4_reg_n_0_[13]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(14),
      Q => \slv_reg4_reg_n_0_[14]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(15),
      Q => \slv_reg4_reg_n_0_[15]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(16),
      Q => \slv_reg4_reg_n_0_[16]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(17),
      Q => \slv_reg4_reg_n_0_[17]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(18),
      Q => \slv_reg4_reg_n_0_[18]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(19),
      Q => \slv_reg4_reg_n_0_[19]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(1),
      Q => \slv_reg4_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(20),
      Q => \slv_reg4_reg_n_0_[20]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(21),
      Q => \slv_reg4_reg_n_0_[21]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(22),
      Q => \slv_reg4_reg_n_0_[22]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => wdata_hold(23),
      Q => \slv_reg4_reg_n_0_[23]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(24),
      Q => \slv_reg4_reg_n_0_[24]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(25),
      Q => \slv_reg4_reg_n_0_[25]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(26),
      Q => \slv_reg4_reg_n_0_[26]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(27),
      Q => \slv_reg4_reg_n_0_[27]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(28),
      Q => \slv_reg4_reg_n_0_[28]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(29),
      Q => \slv_reg4_reg_n_0_[29]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(2),
      Q => \slv_reg4_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(30),
      Q => \slv_reg4_reg_n_0_[30]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => wdata_hold(31),
      Q => \slv_reg4_reg_n_0_[31]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(3),
      Q => \slv_reg4_reg_n_0_[3]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(4),
      Q => \slv_reg4_reg_n_0_[4]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(5),
      Q => \slv_reg4_reg_n_0_[5]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(6),
      Q => \slv_reg4_reg_n_0_[6]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => wdata_hold(7),
      Q => \slv_reg4_reg_n_0_[7]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(8),
      Q => \slv_reg4_reg_n_0_[8]\,
      R => \^sr\(0)
    );
\slv_reg4_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => wdata_hold(9),
      Q => \slv_reg4_reg_n_0_[9]\,
      R => \^sr\(0)
    );
w_pending_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CC0C0088"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_aresetn,
      I2 => aw_pending,
      I3 => \^bvalid_reg_reg_0\,
      I4 => w_pending_reg_n_0,
      O => w_pending_i_1_n_0
    );
w_pending_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => w_pending_i_1_n_0,
      Q => w_pending_reg_n_0,
      R => '0'
    );
\wdata_hold_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(0),
      Q => wdata_hold(0),
      R => \^sr\(0)
    );
\wdata_hold_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(10),
      Q => wdata_hold(10),
      R => \^sr\(0)
    );
\wdata_hold_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(11),
      Q => wdata_hold(11),
      R => \^sr\(0)
    );
\wdata_hold_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(12),
      Q => wdata_hold(12),
      R => \^sr\(0)
    );
\wdata_hold_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(13),
      Q => wdata_hold(13),
      R => \^sr\(0)
    );
\wdata_hold_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(14),
      Q => wdata_hold(14),
      R => \^sr\(0)
    );
\wdata_hold_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(15),
      Q => wdata_hold(15),
      R => \^sr\(0)
    );
\wdata_hold_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(16),
      Q => wdata_hold(16),
      R => \^sr\(0)
    );
\wdata_hold_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(17),
      Q => wdata_hold(17),
      R => \^sr\(0)
    );
\wdata_hold_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(18),
      Q => wdata_hold(18),
      R => \^sr\(0)
    );
\wdata_hold_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(19),
      Q => wdata_hold(19),
      R => \^sr\(0)
    );
\wdata_hold_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(1),
      Q => wdata_hold(1),
      R => \^sr\(0)
    );
\wdata_hold_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(20),
      Q => wdata_hold(20),
      R => \^sr\(0)
    );
\wdata_hold_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(21),
      Q => wdata_hold(21),
      R => \^sr\(0)
    );
\wdata_hold_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(22),
      Q => wdata_hold(22),
      R => \^sr\(0)
    );
\wdata_hold_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(23),
      Q => wdata_hold(23),
      R => \^sr\(0)
    );
\wdata_hold_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(24),
      Q => wdata_hold(24),
      R => \^sr\(0)
    );
\wdata_hold_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(25),
      Q => wdata_hold(25),
      R => \^sr\(0)
    );
\wdata_hold_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(26),
      Q => wdata_hold(26),
      R => \^sr\(0)
    );
\wdata_hold_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(27),
      Q => wdata_hold(27),
      R => \^sr\(0)
    );
\wdata_hold_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(28),
      Q => wdata_hold(28),
      R => \^sr\(0)
    );
\wdata_hold_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(29),
      Q => wdata_hold(29),
      R => \^sr\(0)
    );
\wdata_hold_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(2),
      Q => wdata_hold(2),
      R => \^sr\(0)
    );
\wdata_hold_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(30),
      Q => wdata_hold(30),
      R => \^sr\(0)
    );
\wdata_hold_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(31),
      Q => wdata_hold(31),
      R => \^sr\(0)
    );
\wdata_hold_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(3),
      Q => wdata_hold(3),
      R => \^sr\(0)
    );
\wdata_hold_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(4),
      Q => wdata_hold(4),
      R => \^sr\(0)
    );
\wdata_hold_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(5),
      Q => wdata_hold(5),
      R => \^sr\(0)
    );
\wdata_hold_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(6),
      Q => wdata_hold(6),
      R => \^sr\(0)
    );
\wdata_hold_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(7),
      Q => wdata_hold(7),
      R => \^sr\(0)
    );
\wdata_hold_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(8),
      Q => wdata_hold(8),
      R => \^sr\(0)
    );
\wdata_hold_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wdata(9),
      Q => wdata_hold(9),
      R => \^sr\(0)
    );
\wstrb_hold[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => \^bvalid_reg_reg_0\,
      I2 => w_pending_reg_n_0,
      O => wdata_hold0
    );
\wstrb_hold_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wstrb(0),
      Q => \wstrb_hold_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\wstrb_hold_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wstrb(1),
      Q => p_1_in0,
      R => \^sr\(0)
    );
\wstrb_hold_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wstrb(2),
      Q => \wstrb_hold_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\wstrb_hold_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => wdata_hold0,
      D => s00_axi_wstrb(3),
      Q => \wstrb_hold_reg_n_0_[3]\,
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity aifes_system_aifes_mac_accel_0_0_controller is
  port (
    done : out STD_LOGIC;
    s_axis_result_tready : out STD_LOGIC;
    m_axis_b_tvalid : out STD_LOGIC;
    m_axis_c_tvalid : out STD_LOGIC;
    m_axis_a_tvalid : out STD_LOGIC;
    \result_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_a_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_b_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_c_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    m_axis_a_tready : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_c_tready : in STD_LOGIC;
    m_axis_b_tready : in STD_LOGIC;
    s_axis_result_tvalid : in STD_LOGIC;
    s_axis_result_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \b_latched_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \c_latched_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of aifes_system_aifes_mac_accel_0_0_controller : entity is "controller";
end aifes_system_aifes_mac_accel_0_0_controller;

architecture STRUCTURE of aifes_system_aifes_mac_accel_0_0_controller is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal a_latched : STD_LOGIC;
  signal a_sent_i_1_n_0 : STD_LOGIC;
  signal a_sent_reg_n_0 : STD_LOGIC;
  signal b_sent_i_1_n_0 : STD_LOGIC;
  signal b_sent_reg_n_0 : STD_LOGIC;
  signal c_sent_i_1_n_0 : STD_LOGIC;
  signal c_sent_reg_n_0 : STD_LOGIC;
  signal \^done\ : STD_LOGIC;
  signal done_i_1_n_0 : STD_LOGIC;
  signal \result[31]_i_1_n_0\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair4";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "SEND:11,WAIT_RESULT:10,DONE:00,IDLE:01";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "SEND:11,WAIT_RESULT:10,DONE:00,IDLE:01";
  attribute SOFT_HLUTNM of a_sent_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of b_sent_i_1 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of c_sent_i_1 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of done_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of m_axis_a_tvalid_INST_0 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of m_axis_b_tvalid_INST_0 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of m_axis_c_tvalid_INST_0 : label is "soft_lutpair6";
begin
  done <= \^done\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3070F0F03373F3F3"
    )
        port map (
      I0 => m_axis_a_tready,
      I1 => state(1),
      I2 => state(0),
      I3 => a_sent_reg_n_0,
      I4 => \FSM_sequential_state[0]_i_2_n_0\,
      I5 => Q(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEA0A0A0E0A0A0A0"
    )
        port map (
      I0 => c_sent_reg_n_0,
      I1 => m_axis_c_tready,
      I2 => b_sent_reg_n_0,
      I3 => state(0),
      I4 => state(1),
      I5 => m_axis_b_tready,
      O => \FSM_sequential_state[0]_i_2_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C8EA"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => Q(0),
      I3 => s_axis_result_tvalid,
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => state(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => state(1),
      R => SR(0)
    );
\a_latched[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => Q(0),
      O => a_latched
    );
\a_latched_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(0),
      Q => m_axis_a_tdata(0),
      R => SR(0)
    );
\a_latched_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(10),
      Q => m_axis_a_tdata(10),
      R => SR(0)
    );
\a_latched_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(11),
      Q => m_axis_a_tdata(11),
      R => SR(0)
    );
\a_latched_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(12),
      Q => m_axis_a_tdata(12),
      R => SR(0)
    );
\a_latched_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(13),
      Q => m_axis_a_tdata(13),
      R => SR(0)
    );
\a_latched_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(14),
      Q => m_axis_a_tdata(14),
      R => SR(0)
    );
\a_latched_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(15),
      Q => m_axis_a_tdata(15),
      R => SR(0)
    );
\a_latched_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(16),
      Q => m_axis_a_tdata(16),
      R => SR(0)
    );
\a_latched_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(17),
      Q => m_axis_a_tdata(17),
      R => SR(0)
    );
\a_latched_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(18),
      Q => m_axis_a_tdata(18),
      R => SR(0)
    );
\a_latched_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(19),
      Q => m_axis_a_tdata(19),
      R => SR(0)
    );
\a_latched_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(1),
      Q => m_axis_a_tdata(1),
      R => SR(0)
    );
\a_latched_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(20),
      Q => m_axis_a_tdata(20),
      R => SR(0)
    );
\a_latched_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(21),
      Q => m_axis_a_tdata(21),
      R => SR(0)
    );
\a_latched_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(22),
      Q => m_axis_a_tdata(22),
      R => SR(0)
    );
\a_latched_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(23),
      Q => m_axis_a_tdata(23),
      R => SR(0)
    );
\a_latched_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(24),
      Q => m_axis_a_tdata(24),
      R => SR(0)
    );
\a_latched_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(25),
      Q => m_axis_a_tdata(25),
      R => SR(0)
    );
\a_latched_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(26),
      Q => m_axis_a_tdata(26),
      R => SR(0)
    );
\a_latched_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(27),
      Q => m_axis_a_tdata(27),
      R => SR(0)
    );
\a_latched_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(28),
      Q => m_axis_a_tdata(28),
      R => SR(0)
    );
\a_latched_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(29),
      Q => m_axis_a_tdata(29),
      R => SR(0)
    );
\a_latched_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(2),
      Q => m_axis_a_tdata(2),
      R => SR(0)
    );
\a_latched_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(30),
      Q => m_axis_a_tdata(30),
      R => SR(0)
    );
\a_latched_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(31),
      Q => m_axis_a_tdata(31),
      R => SR(0)
    );
\a_latched_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(3),
      Q => m_axis_a_tdata(3),
      R => SR(0)
    );
\a_latched_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(4),
      Q => m_axis_a_tdata(4),
      R => SR(0)
    );
\a_latched_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(5),
      Q => m_axis_a_tdata(5),
      R => SR(0)
    );
\a_latched_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(6),
      Q => m_axis_a_tdata(6),
      R => SR(0)
    );
\a_latched_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(7),
      Q => m_axis_a_tdata(7),
      R => SR(0)
    );
\a_latched_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(8),
      Q => m_axis_a_tdata(8),
      R => SR(0)
    );
\a_latched_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => D(9),
      Q => m_axis_a_tdata(9),
      R => SR(0)
    );
a_sent_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DDFFC000"
    )
        port map (
      I0 => Q(0),
      I1 => state(1),
      I2 => m_axis_a_tready,
      I3 => state(0),
      I4 => a_sent_reg_n_0,
      O => a_sent_i_1_n_0
    );
a_sent_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => a_sent_i_1_n_0,
      Q => a_sent_reg_n_0,
      R => SR(0)
    );
\b_latched_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(0),
      Q => m_axis_b_tdata(0),
      R => SR(0)
    );
\b_latched_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(10),
      Q => m_axis_b_tdata(10),
      R => SR(0)
    );
\b_latched_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(11),
      Q => m_axis_b_tdata(11),
      R => SR(0)
    );
\b_latched_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(12),
      Q => m_axis_b_tdata(12),
      R => SR(0)
    );
\b_latched_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(13),
      Q => m_axis_b_tdata(13),
      R => SR(0)
    );
\b_latched_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(14),
      Q => m_axis_b_tdata(14),
      R => SR(0)
    );
\b_latched_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(15),
      Q => m_axis_b_tdata(15),
      R => SR(0)
    );
\b_latched_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(16),
      Q => m_axis_b_tdata(16),
      R => SR(0)
    );
\b_latched_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(17),
      Q => m_axis_b_tdata(17),
      R => SR(0)
    );
\b_latched_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(18),
      Q => m_axis_b_tdata(18),
      R => SR(0)
    );
\b_latched_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(19),
      Q => m_axis_b_tdata(19),
      R => SR(0)
    );
\b_latched_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(1),
      Q => m_axis_b_tdata(1),
      R => SR(0)
    );
\b_latched_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(20),
      Q => m_axis_b_tdata(20),
      R => SR(0)
    );
\b_latched_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(21),
      Q => m_axis_b_tdata(21),
      R => SR(0)
    );
\b_latched_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(22),
      Q => m_axis_b_tdata(22),
      R => SR(0)
    );
\b_latched_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(23),
      Q => m_axis_b_tdata(23),
      R => SR(0)
    );
\b_latched_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(24),
      Q => m_axis_b_tdata(24),
      R => SR(0)
    );
\b_latched_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(25),
      Q => m_axis_b_tdata(25),
      R => SR(0)
    );
\b_latched_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(26),
      Q => m_axis_b_tdata(26),
      R => SR(0)
    );
\b_latched_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(27),
      Q => m_axis_b_tdata(27),
      R => SR(0)
    );
\b_latched_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(28),
      Q => m_axis_b_tdata(28),
      R => SR(0)
    );
\b_latched_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(29),
      Q => m_axis_b_tdata(29),
      R => SR(0)
    );
\b_latched_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(2),
      Q => m_axis_b_tdata(2),
      R => SR(0)
    );
\b_latched_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(30),
      Q => m_axis_b_tdata(30),
      R => SR(0)
    );
\b_latched_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(31),
      Q => m_axis_b_tdata(31),
      R => SR(0)
    );
\b_latched_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(3),
      Q => m_axis_b_tdata(3),
      R => SR(0)
    );
\b_latched_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(4),
      Q => m_axis_b_tdata(4),
      R => SR(0)
    );
\b_latched_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(5),
      Q => m_axis_b_tdata(5),
      R => SR(0)
    );
\b_latched_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(6),
      Q => m_axis_b_tdata(6),
      R => SR(0)
    );
\b_latched_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(7),
      Q => m_axis_b_tdata(7),
      R => SR(0)
    );
\b_latched_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(8),
      Q => m_axis_b_tdata(8),
      R => SR(0)
    );
\b_latched_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \b_latched_reg[31]_0\(9),
      Q => m_axis_b_tdata(9),
      R => SR(0)
    );
b_sent_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DDFFC000"
    )
        port map (
      I0 => Q(0),
      I1 => state(1),
      I2 => m_axis_b_tready,
      I3 => state(0),
      I4 => b_sent_reg_n_0,
      O => b_sent_i_1_n_0
    );
b_sent_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => b_sent_i_1_n_0,
      Q => b_sent_reg_n_0,
      R => SR(0)
    );
\c_latched_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(0),
      Q => m_axis_c_tdata(0),
      R => SR(0)
    );
\c_latched_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(10),
      Q => m_axis_c_tdata(10),
      R => SR(0)
    );
\c_latched_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(11),
      Q => m_axis_c_tdata(11),
      R => SR(0)
    );
\c_latched_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(12),
      Q => m_axis_c_tdata(12),
      R => SR(0)
    );
\c_latched_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(13),
      Q => m_axis_c_tdata(13),
      R => SR(0)
    );
\c_latched_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(14),
      Q => m_axis_c_tdata(14),
      R => SR(0)
    );
\c_latched_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(15),
      Q => m_axis_c_tdata(15),
      R => SR(0)
    );
\c_latched_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(16),
      Q => m_axis_c_tdata(16),
      R => SR(0)
    );
\c_latched_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(17),
      Q => m_axis_c_tdata(17),
      R => SR(0)
    );
\c_latched_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(18),
      Q => m_axis_c_tdata(18),
      R => SR(0)
    );
\c_latched_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(19),
      Q => m_axis_c_tdata(19),
      R => SR(0)
    );
\c_latched_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(1),
      Q => m_axis_c_tdata(1),
      R => SR(0)
    );
\c_latched_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(20),
      Q => m_axis_c_tdata(20),
      R => SR(0)
    );
\c_latched_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(21),
      Q => m_axis_c_tdata(21),
      R => SR(0)
    );
\c_latched_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(22),
      Q => m_axis_c_tdata(22),
      R => SR(0)
    );
\c_latched_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(23),
      Q => m_axis_c_tdata(23),
      R => SR(0)
    );
\c_latched_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(24),
      Q => m_axis_c_tdata(24),
      R => SR(0)
    );
\c_latched_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(25),
      Q => m_axis_c_tdata(25),
      R => SR(0)
    );
\c_latched_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(26),
      Q => m_axis_c_tdata(26),
      R => SR(0)
    );
\c_latched_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(27),
      Q => m_axis_c_tdata(27),
      R => SR(0)
    );
\c_latched_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(28),
      Q => m_axis_c_tdata(28),
      R => SR(0)
    );
\c_latched_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(29),
      Q => m_axis_c_tdata(29),
      R => SR(0)
    );
\c_latched_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(2),
      Q => m_axis_c_tdata(2),
      R => SR(0)
    );
\c_latched_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(30),
      Q => m_axis_c_tdata(30),
      R => SR(0)
    );
\c_latched_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(31),
      Q => m_axis_c_tdata(31),
      R => SR(0)
    );
\c_latched_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(3),
      Q => m_axis_c_tdata(3),
      R => SR(0)
    );
\c_latched_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(4),
      Q => m_axis_c_tdata(4),
      R => SR(0)
    );
\c_latched_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(5),
      Q => m_axis_c_tdata(5),
      R => SR(0)
    );
\c_latched_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(6),
      Q => m_axis_c_tdata(6),
      R => SR(0)
    );
\c_latched_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(7),
      Q => m_axis_c_tdata(7),
      R => SR(0)
    );
\c_latched_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(8),
      Q => m_axis_c_tdata(8),
      R => SR(0)
    );
\c_latched_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => a_latched,
      D => \c_latched_reg[31]_0\(9),
      Q => m_axis_c_tdata(9),
      R => SR(0)
    );
c_sent_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DDFFC000"
    )
        port map (
      I0 => Q(0),
      I1 => state(1),
      I2 => m_axis_c_tready,
      I3 => state(0),
      I4 => c_sent_reg_n_0,
      O => c_sent_i_1_n_0
    );
c_sent_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => c_sent_i_1_n_0,
      Q => c_sent_reg_n_0,
      R => SR(0)
    );
done_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF773000"
    )
        port map (
      I0 => Q(0),
      I1 => state(0),
      I2 => s_axis_result_tvalid,
      I3 => state(1),
      I4 => \^done\,
      O => done_i_1_n_0
    );
done_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => done_i_1_n_0,
      Q => \^done\,
      R => SR(0)
    );
m_axis_a_tvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => a_sent_reg_n_0,
      O => m_axis_a_tvalid
    );
m_axis_b_tvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => b_sent_reg_n_0,
      O => m_axis_b_tvalid
    );
m_axis_c_tvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => c_sent_reg_n_0,
      O => m_axis_c_tvalid
    );
\result[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => s_axis_result_tvalid,
      I1 => state(0),
      I2 => state(1),
      O => \result[31]_i_1_n_0\
    );
\result_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(0),
      Q => \result_reg[31]_0\(0),
      R => SR(0)
    );
\result_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(10),
      Q => \result_reg[31]_0\(10),
      R => SR(0)
    );
\result_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(11),
      Q => \result_reg[31]_0\(11),
      R => SR(0)
    );
\result_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(12),
      Q => \result_reg[31]_0\(12),
      R => SR(0)
    );
\result_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(13),
      Q => \result_reg[31]_0\(13),
      R => SR(0)
    );
\result_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(14),
      Q => \result_reg[31]_0\(14),
      R => SR(0)
    );
\result_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(15),
      Q => \result_reg[31]_0\(15),
      R => SR(0)
    );
\result_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(16),
      Q => \result_reg[31]_0\(16),
      R => SR(0)
    );
\result_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(17),
      Q => \result_reg[31]_0\(17),
      R => SR(0)
    );
\result_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(18),
      Q => \result_reg[31]_0\(18),
      R => SR(0)
    );
\result_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(19),
      Q => \result_reg[31]_0\(19),
      R => SR(0)
    );
\result_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(1),
      Q => \result_reg[31]_0\(1),
      R => SR(0)
    );
\result_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(20),
      Q => \result_reg[31]_0\(20),
      R => SR(0)
    );
\result_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(21),
      Q => \result_reg[31]_0\(21),
      R => SR(0)
    );
\result_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(22),
      Q => \result_reg[31]_0\(22),
      R => SR(0)
    );
\result_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(23),
      Q => \result_reg[31]_0\(23),
      R => SR(0)
    );
\result_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(24),
      Q => \result_reg[31]_0\(24),
      R => SR(0)
    );
\result_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(25),
      Q => \result_reg[31]_0\(25),
      R => SR(0)
    );
\result_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(26),
      Q => \result_reg[31]_0\(26),
      R => SR(0)
    );
\result_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(27),
      Q => \result_reg[31]_0\(27),
      R => SR(0)
    );
\result_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(28),
      Q => \result_reg[31]_0\(28),
      R => SR(0)
    );
\result_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(29),
      Q => \result_reg[31]_0\(29),
      R => SR(0)
    );
\result_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(2),
      Q => \result_reg[31]_0\(2),
      R => SR(0)
    );
\result_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(30),
      Q => \result_reg[31]_0\(30),
      R => SR(0)
    );
\result_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(31),
      Q => \result_reg[31]_0\(31),
      R => SR(0)
    );
\result_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(3),
      Q => \result_reg[31]_0\(3),
      R => SR(0)
    );
\result_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(4),
      Q => \result_reg[31]_0\(4),
      R => SR(0)
    );
\result_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(5),
      Q => \result_reg[31]_0\(5),
      R => SR(0)
    );
\result_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(6),
      Q => \result_reg[31]_0\(6),
      R => SR(0)
    );
\result_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(7),
      Q => \result_reg[31]_0\(7),
      R => SR(0)
    );
\result_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(8),
      Q => \result_reg[31]_0\(8),
      R => SR(0)
    );
\result_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \result[31]_i_1_n_0\,
      D => s_axis_result_tdata(9),
      Q => \result_reg[31]_0\(9),
      R => SR(0)
    );
s_axis_result_tready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      O => s_axis_result_tready
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity aifes_system_aifes_mac_accel_0_0_aifes_mac_accel is
  port (
    s00_axi_awready : out STD_LOGIC;
    bvalid_reg_reg : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    rvalid_reg_reg : out STD_LOGIC;
    s_axis_result_tready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_a_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_b_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_c_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_arready : out STD_LOGIC;
    m_axis_b_tvalid : out STD_LOGIC;
    m_axis_c_tvalid : out STD_LOGIC;
    m_axis_a_tvalid : out STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    m_axis_a_tready : in STD_LOGIC;
    s_axis_result_tvalid : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_result_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    m_axis_c_tready : in STD_LOGIC;
    m_axis_b_tready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of aifes_system_aifes_mac_accel_0_0_aifes_mac_accel : entity is "aifes_mac_accel";
end aifes_system_aifes_mac_accel_0_0_aifes_mac_accel;

architecture STRUCTURE of aifes_system_aifes_mac_accel_0_0_aifes_mac_accel is
  signal aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst_n_1 : STD_LOGIC;
  signal done : STD_LOGIC;
  signal result : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal slv_reg1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal slv_reg2 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal start_cmd : STD_LOGIC;
begin
aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst: entity work.aifes_system_aifes_mac_accel_0_0_aifes_mac_accel_slave_lite_v1_0_S00_AXI
     port map (
      Q(0) => start_cmd,
      SR(0) => aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst_n_1,
      bvalid_reg_reg_0 => bvalid_reg_reg,
      done => done,
      \rdata_reg_reg[31]_0\(31 downto 0) => result(31 downto 0),
      rvalid_reg_reg_0 => rvalid_reg_reg,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(2 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(2 downto 0),
      s00_axi_awready => s00_axi_awready,
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => s00_axi_wready,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      \slv_reg0_reg[31]_0\(31 downto 0) => slv_reg0(31 downto 0),
      \slv_reg1_reg[31]_0\(31 downto 0) => slv_reg1(31 downto 0),
      \slv_reg2_reg[31]_0\(31 downto 0) => slv_reg2(31 downto 0)
    );
controller_inst: entity work.aifes_system_aifes_mac_accel_0_0_controller
     port map (
      D(31 downto 0) => slv_reg0(31 downto 0),
      Q(0) => start_cmd,
      SR(0) => aifes_mac_accel_slave_lite_v1_0_S00_AXI_inst_n_1,
      \b_latched_reg[31]_0\(31 downto 0) => slv_reg1(31 downto 0),
      \c_latched_reg[31]_0\(31 downto 0) => slv_reg2(31 downto 0),
      done => done,
      m_axis_a_tdata(31 downto 0) => m_axis_a_tdata(31 downto 0),
      m_axis_a_tready => m_axis_a_tready,
      m_axis_a_tvalid => m_axis_a_tvalid,
      m_axis_b_tdata(31 downto 0) => m_axis_b_tdata(31 downto 0),
      m_axis_b_tready => m_axis_b_tready,
      m_axis_b_tvalid => m_axis_b_tvalid,
      m_axis_c_tdata(31 downto 0) => m_axis_c_tdata(31 downto 0),
      m_axis_c_tready => m_axis_c_tready,
      m_axis_c_tvalid => m_axis_c_tvalid,
      \result_reg[31]_0\(31 downto 0) => result(31 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s_axis_result_tdata(31 downto 0) => s_axis_result_tdata(31 downto 0),
      s_axis_result_tready => s_axis_result_tready,
      s_axis_result_tvalid => s_axis_result_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity aifes_system_aifes_mac_accel_0_0 is
  port (
    m_axis_a_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_a_tvalid : out STD_LOGIC;
    m_axis_a_tready : in STD_LOGIC;
    m_axis_b_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_b_tvalid : out STD_LOGIC;
    m_axis_b_tready : in STD_LOGIC;
    m_axis_c_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_c_tvalid : out STD_LOGIC;
    m_axis_c_tready : in STD_LOGIC;
    s_axis_result_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_result_tvalid : in STD_LOGIC;
    s_axis_result_tready : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of aifes_system_aifes_mac_accel_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of aifes_system_aifes_mac_accel_0_0 : entity is "aifes_system_aifes_mac_accel_0_0,aifes_mac_accel,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of aifes_system_aifes_mac_accel_0_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of aifes_system_aifes_mac_accel_0_0 : entity is "aifes_mac_accel,Vivado 2024.2";
end aifes_system_aifes_mac_accel_0_0;

architecture STRUCTURE of aifes_system_aifes_mac_accel_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of m_axis_a_tready : signal is "xilinx.com:interface:axis:1.0 M_AXIS_A TREADY";
  attribute X_INTERFACE_INFO of m_axis_a_tvalid : signal is "xilinx.com:interface:axis:1.0 M_AXIS_A TVALID";
  attribute X_INTERFACE_INFO of m_axis_b_tready : signal is "xilinx.com:interface:axis:1.0 M_AXIS_B TREADY";
  attribute X_INTERFACE_INFO of m_axis_b_tvalid : signal is "xilinx.com:interface:axis:1.0 M_AXIS_B TVALID";
  attribute X_INTERFACE_INFO of m_axis_c_tready : signal is "xilinx.com:interface:axis:1.0 M_AXIS_C TREADY";
  attribute X_INTERFACE_INFO of m_axis_c_tvalid : signal is "xilinx.com:interface:axis:1.0 M_AXIS_C TVALID";
  attribute X_INTERFACE_INFO of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of s00_axi_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI:M_AXIS_A:M_AXIS_B:M_AXIS_C:S_AXIS_RESULT, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute X_INTERFACE_MODE of s00_axi_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_INFO of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute X_INTERFACE_INFO of s_axis_result_tready : signal is "xilinx.com:interface:axis:1.0 S_AXIS_RESULT TREADY";
  attribute X_INTERFACE_INFO of s_axis_result_tvalid : signal is "xilinx.com:interface:axis:1.0 S_AXIS_RESULT TVALID";
  attribute X_INTERFACE_INFO of m_axis_a_tdata : signal is "xilinx.com:interface:axis:1.0 M_AXIS_A TDATA";
  attribute X_INTERFACE_MODE of m_axis_a_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_a_tdata : signal is "XIL_INTERFACENAME M_AXIS_A, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_b_tdata : signal is "xilinx.com:interface:axis:1.0 M_AXIS_B TDATA";
  attribute X_INTERFACE_MODE of m_axis_b_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_b_tdata : signal is "XIL_INTERFACENAME M_AXIS_B, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_c_tdata : signal is "xilinx.com:interface:axis:1.0 M_AXIS_C TDATA";
  attribute X_INTERFACE_MODE of m_axis_c_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_c_tdata : signal is "XIL_INTERFACENAME M_AXIS_C, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_INFO of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_MODE of s00_axi_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s00_axi_awaddr : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 6, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
  attribute X_INTERFACE_INFO of s_axis_result_tdata : signal is "xilinx.com:interface:axis:1.0 S_AXIS_RESULT TDATA";
  attribute X_INTERFACE_MODE of s_axis_result_tdata : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axis_result_tdata : signal is "XIL_INTERFACENAME S_AXIS_RESULT, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN aifes_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency width format long minimum {} maximum {}} value 32} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {float {sigwidth {attribs {resolve_type generated dependency fractwidth format long minimum {} maximum {}} value 24}}}}} TDATA_WIDTH 32 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_underflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value underflow} enabled {attribs {resolve_type generated dependency underflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency underflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0}}} field_overflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value overflow} enabled {attribs {resolve_type generated dependency overflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency overflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency overflow_bitoffset format long minimum {} maximum {}} value 0}}} field_invalid_op {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value invalid_op} enabled {attribs {resolve_type generated dependency invalid_op_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency invalid_op_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency invalid_op_bitoffset format long minimum {} maximum {}} value 0}}} field_div_by_zero {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value div_by_zero} enabled {attribs {resolve_type generated dependency div_by_zero_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency div_by_zero_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency div_by_zero_bitoffset format long minimum {} maximum {}} value 0}}} field_accum_input_overflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value accum_input_overflow} enabled {attribs {resolve_type generated dependency accum_input_overflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency accum_input_overflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency accum_input_overflow_bitoffset format long minimum {} maximum {}} value 0}}} field_accum_overflow {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value accum_overflow} enabled {attribs {resolve_type generated dependency accum_overflow_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency accum_overflow_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency accum_overflow_bitoffset format long minimum {} maximum {}} value 0}}} field_a_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value a_tuser} enabled {attribs {resolve_type generated dependency a_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency a_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency a_tuser_bitoffset format long minimum {} maximum {}} value 0}}} field_b_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value b_tuser} enabled {attribs {resolve_type generated dependency b_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency b_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency b_tuser_bitoffset format long minimum {} maximum {}} value 0}}} field_c_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value c_tuser} enabled {attribs {resolve_type generated dependency c_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency c_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency c_tuser_bitoffset format long minimum {} maximum {}} value 0}}} field_operation_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value operation_tuser} enabled {attribs {resolve_type generated dependency operation_tuser_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency operation_tuser_bitwidth format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency operation_tuser_bitoffset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.aifes_system_aifes_mac_accel_0_0_aifes_mac_accel
     port map (
      bvalid_reg_reg => s00_axi_bvalid,
      m_axis_a_tdata(31 downto 0) => m_axis_a_tdata(31 downto 0),
      m_axis_a_tready => m_axis_a_tready,
      m_axis_a_tvalid => m_axis_a_tvalid,
      m_axis_b_tdata(31 downto 0) => m_axis_b_tdata(31 downto 0),
      m_axis_b_tready => m_axis_b_tready,
      m_axis_b_tvalid => m_axis_b_tvalid,
      m_axis_c_tdata(31 downto 0) => m_axis_c_tdata(31 downto 0),
      m_axis_c_tready => m_axis_c_tready,
      m_axis_c_tvalid => m_axis_c_tvalid,
      rvalid_reg_reg => s00_axi_rvalid,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(4 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(4 downto 2),
      s00_axi_awready => s00_axi_awready,
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => s00_axi_wready,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      s_axis_result_tdata(31 downto 0) => s_axis_result_tdata(31 downto 0),
      s_axis_result_tready => s_axis_result_tready,
      s_axis_result_tvalid => s_axis_result_tvalid
    );
end STRUCTURE;
