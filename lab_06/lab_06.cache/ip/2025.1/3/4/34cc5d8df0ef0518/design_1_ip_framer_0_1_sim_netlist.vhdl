-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
-- Date        : Fri Oct 24 12:55:04 2025
-- Host        : eecs-digital-40 running 64-bit Ubuntu 24.04.3 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_ip_framer_0_1_sim_netlist.vhdl
-- Design      : design_1_ip_framer_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu48dr-ffvg1517-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ip_framer is
  port (
    m00_axis_tstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m00_axis_tlast : out STD_LOGIC;
    m00_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axis_tvalid : out STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    s01_axis_tvalid : in STD_LOGIC;
    m00_axis_tready : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axis_aclk : in STD_LOGIC;
    \m00_axis_tstrb_reg_reg[3]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    control : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ip_framer;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ip_framer is
  signal m00_axis_tdata_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_axis_tdata_reg_0 : STD_LOGIC;
  signal \^m00_axis_tlast\ : STD_LOGIC;
  signal m00_axis_tlast_reg_i_10_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_11_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_12_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_13_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_1_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_2_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_3_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_4_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_5_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_6_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_7_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_8_n_0 : STD_LOGIC;
  signal m00_axis_tlast_reg_i_9_n_0 : STD_LOGIC;
  signal \m00_axis_tstrb_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \^m00_axis_tvalid\ : STD_LOGIC;
  signal m00_axis_tvalid_reg_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \s_counter[0]_i_3_n_0\ : STD_LOGIC;
  signal s_counter_reg : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \s_counter_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_10\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_11\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_12\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_13\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_14\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_15\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_8\ : STD_LOGIC;
  signal \s_counter_reg[0]_i_2_n_9\ : STD_LOGIC;
  signal \s_counter_reg[16]_i_1_n_14\ : STD_LOGIC;
  signal \s_counter_reg[16]_i_1_n_15\ : STD_LOGIC;
  signal \s_counter_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_10\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_11\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_12\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_13\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_14\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_15\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_8\ : STD_LOGIC;
  signal \s_counter_reg[8]_i_1_n_9\ : STD_LOGIC;
  signal valid_counter : STD_LOGIC;
  signal \valid_counter[0]_i_2_n_0\ : STD_LOGIC;
  signal valid_counter_reg : STD_LOGIC_VECTOR ( 23 downto 0 );
  signal \valid_counter_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_10\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_11\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_12\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_13\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_14\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_15\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_8\ : STD_LOGIC;
  signal \valid_counter_reg[0]_i_1_n_9\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_10\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_11\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_12\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_13\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_14\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_15\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_8\ : STD_LOGIC;
  signal \valid_counter_reg[16]_i_1_n_9\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_10\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_11\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_12\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_13\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_14\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_15\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_8\ : STD_LOGIC;
  signal \valid_counter_reg[8]_i_1_n_9\ : STD_LOGIC;
  signal \NLW_s_counter_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \NLW_s_counter_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal \NLW_valid_counter_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of m00_axis_tlast_reg_i_5 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of m00_axis_tvalid_reg_i_1 : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \s_counter_reg[0]_i_2\ : label is 16;
  attribute ADDER_THRESHOLD of \s_counter_reg[16]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \s_counter_reg[8]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \valid_counter_reg[0]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \valid_counter_reg[16]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \valid_counter_reg[8]_i_1\ : label is 16;
begin
  m00_axis_tlast <= \^m00_axis_tlast\;
  m00_axis_tvalid <= \^m00_axis_tvalid\;
\m00_axis_tdata[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(0),
      I2 => m00_axis_tdata_reg(0),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(0),
      O => m00_axis_tdata(0)
    );
\m00_axis_tdata[10]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(10),
      I2 => m00_axis_tdata_reg(10),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(10),
      O => m00_axis_tdata(10)
    );
\m00_axis_tdata[11]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(11),
      I2 => m00_axis_tdata_reg(11),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(11),
      O => m00_axis_tdata(11)
    );
\m00_axis_tdata[12]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(12),
      I2 => m00_axis_tdata_reg(12),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(12),
      O => m00_axis_tdata(12)
    );
\m00_axis_tdata[13]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(13),
      I2 => m00_axis_tdata_reg(13),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(13),
      O => m00_axis_tdata(13)
    );
\m00_axis_tdata[14]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(14),
      I2 => m00_axis_tdata_reg(14),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(14),
      O => m00_axis_tdata(14)
    );
\m00_axis_tdata[15]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(15),
      I2 => m00_axis_tdata_reg(15),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(15),
      O => m00_axis_tdata(15)
    );
\m00_axis_tdata[16]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(16),
      I2 => m00_axis_tdata_reg(16),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(16),
      O => m00_axis_tdata(16)
    );
\m00_axis_tdata[17]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(17),
      I2 => m00_axis_tdata_reg(17),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(17),
      O => m00_axis_tdata(17)
    );
\m00_axis_tdata[18]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(18),
      I2 => m00_axis_tdata_reg(18),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(0),
      O => m00_axis_tdata(18)
    );
\m00_axis_tdata[19]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(19),
      I2 => m00_axis_tdata_reg(19),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(1),
      O => m00_axis_tdata(19)
    );
\m00_axis_tdata[1]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(1),
      I2 => m00_axis_tdata_reg(1),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(1),
      O => m00_axis_tdata(1)
    );
\m00_axis_tdata[20]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(20),
      I2 => m00_axis_tdata_reg(20),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(2),
      O => m00_axis_tdata(20)
    );
\m00_axis_tdata[21]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(21),
      I2 => m00_axis_tdata_reg(21),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(3),
      O => m00_axis_tdata(21)
    );
\m00_axis_tdata[22]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(22),
      I2 => m00_axis_tdata_reg(22),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(4),
      O => m00_axis_tdata(22)
    );
\m00_axis_tdata[23]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(23),
      I2 => m00_axis_tdata_reg(23),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(5),
      O => m00_axis_tdata(23)
    );
\m00_axis_tdata[24]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(0),
      I2 => m00_axis_tdata_reg(24),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(6),
      O => m00_axis_tdata(24)
    );
\m00_axis_tdata[25]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(1),
      I2 => m00_axis_tdata_reg(25),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(7),
      O => m00_axis_tdata(25)
    );
\m00_axis_tdata[26]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(2),
      I2 => m00_axis_tdata_reg(26),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(8),
      O => m00_axis_tdata(26)
    );
\m00_axis_tdata[27]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(3),
      I2 => m00_axis_tdata_reg(27),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(9),
      O => m00_axis_tdata(27)
    );
\m00_axis_tdata[28]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(4),
      I2 => m00_axis_tdata_reg(28),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(10),
      O => m00_axis_tdata(28)
    );
\m00_axis_tdata[29]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(5),
      I2 => m00_axis_tdata_reg(29),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(11),
      O => m00_axis_tdata(29)
    );
\m00_axis_tdata[2]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(2),
      I2 => m00_axis_tdata_reg(2),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(2),
      O => m00_axis_tdata(2)
    );
\m00_axis_tdata[30]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(6),
      I2 => m00_axis_tdata_reg(30),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(12),
      O => m00_axis_tdata(30)
    );
\m00_axis_tdata[31]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(7),
      I2 => m00_axis_tdata_reg(31),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(13),
      O => m00_axis_tdata(31)
    );
\m00_axis_tdata[31]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => control(3),
      I1 => control(2),
      O => p_0_in
    );
\m00_axis_tdata[3]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(3),
      I2 => m00_axis_tdata_reg(3),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(3),
      O => m00_axis_tdata(3)
    );
\m00_axis_tdata[4]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(4),
      I2 => m00_axis_tdata_reg(4),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(4),
      O => m00_axis_tdata(4)
    );
\m00_axis_tdata[5]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(5),
      I2 => m00_axis_tdata_reg(5),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(5),
      O => m00_axis_tdata(5)
    );
\m00_axis_tdata[6]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(6),
      I2 => m00_axis_tdata_reg(6),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(6),
      O => m00_axis_tdata(6)
    );
\m00_axis_tdata[7]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(7),
      I2 => m00_axis_tdata_reg(7),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(7),
      O => m00_axis_tdata(7)
    );
\m00_axis_tdata[8]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(8),
      I2 => m00_axis_tdata_reg(8),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(8),
      O => m00_axis_tdata(8)
    );
\m00_axis_tdata[9]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F0E4F0A0F0E4F0"
    )
        port map (
      I0 => p_0_in,
      I1 => valid_counter_reg(9),
      I2 => m00_axis_tdata_reg(9),
      I3 => control(0),
      I4 => control(1),
      I5 => s_counter_reg(9),
      O => m00_axis_tdata(9)
    );
\m00_axis_tdata_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(0),
      Q => m00_axis_tdata_reg(0),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(10),
      Q => m00_axis_tdata_reg(10),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(11),
      Q => m00_axis_tdata_reg(11),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(12),
      Q => m00_axis_tdata_reg(12),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(13),
      Q => m00_axis_tdata_reg(13),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(14),
      Q => m00_axis_tdata_reg(14),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(15),
      Q => m00_axis_tdata_reg(15),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(16),
      Q => m00_axis_tdata_reg(16),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(17),
      Q => m00_axis_tdata_reg(17),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(18),
      Q => m00_axis_tdata_reg(18),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(19),
      Q => m00_axis_tdata_reg(19),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(1),
      Q => m00_axis_tdata_reg(1),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(20),
      Q => m00_axis_tdata_reg(20),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(21),
      Q => m00_axis_tdata_reg(21),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(22),
      Q => m00_axis_tdata_reg(22),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(23),
      Q => m00_axis_tdata_reg(23),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(24),
      Q => m00_axis_tdata_reg(24),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(25),
      Q => m00_axis_tdata_reg(25),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(26),
      Q => m00_axis_tdata_reg(26),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(27),
      Q => m00_axis_tdata_reg(27),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(28),
      Q => m00_axis_tdata_reg(28),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(29),
      Q => m00_axis_tdata_reg(29),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(2),
      Q => m00_axis_tdata_reg(2),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(30),
      Q => m00_axis_tdata_reg(30),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(31),
      Q => m00_axis_tdata_reg(31),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(3),
      Q => m00_axis_tdata_reg(3),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(4),
      Q => m00_axis_tdata_reg(4),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(5),
      Q => m00_axis_tdata_reg(5),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(6),
      Q => m00_axis_tdata_reg(6),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(7),
      Q => m00_axis_tdata_reg(7),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(8),
      Q => m00_axis_tdata_reg(8),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tdata_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => D(9),
      Q => m00_axis_tdata_reg(9),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
m00_axis_tlast_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000EEE222E2"
    )
        port map (
      I0 => \^m00_axis_tlast\,
      I1 => m00_axis_tready,
      I2 => m00_axis_tlast_reg_i_2_n_0,
      I3 => m00_axis_tlast_reg_i_3_n_0,
      I4 => m00_axis_tlast_reg_i_4_n_0,
      I5 => m00_axis_tlast_reg_i_5_n_0,
      O => m00_axis_tlast_reg_i_1_n_0
    );
m00_axis_tlast_reg_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => valid_counter_reg(14),
      I1 => valid_counter_reg(12),
      I2 => valid_counter_reg(13),
      I3 => valid_counter_reg(17),
      I4 => valid_counter_reg(15),
      I5 => valid_counter_reg(16),
      O => m00_axis_tlast_reg_i_10_n_0
    );
m00_axis_tlast_reg_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => valid_counter_reg(22),
      I1 => valid_counter_reg(21),
      I2 => valid_counter_reg(23),
      I3 => valid_counter_reg(18),
      I4 => valid_counter_reg(19),
      I5 => valid_counter_reg(20),
      O => m00_axis_tlast_reg_i_11_n_0
    );
m00_axis_tlast_reg_i_12: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => valid_counter_reg(11),
      I1 => valid_counter_reg(9),
      I2 => valid_counter_reg(10),
      I3 => valid_counter_reg(6),
      I4 => valid_counter_reg(7),
      I5 => valid_counter_reg(8),
      O => m00_axis_tlast_reg_i_12_n_0
    );
m00_axis_tlast_reg_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => valid_counter_reg(5),
      I1 => valid_counter_reg(3),
      I2 => valid_counter_reg(4),
      I3 => valid_counter_reg(0),
      I4 => valid_counter_reg(1),
      I5 => valid_counter_reg(2),
      O => m00_axis_tlast_reg_i_13_n_0
    );
m00_axis_tlast_reg_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => m00_axis_tlast_reg_i_6_n_0,
      I1 => m00_axis_tlast_reg_i_7_n_0,
      I2 => m00_axis_tlast_reg_i_8_n_0,
      I3 => m00_axis_tlast_reg_i_9_n_0,
      O => m00_axis_tlast_reg_i_2_n_0
    );
m00_axis_tlast_reg_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EAAA"
    )
        port map (
      I0 => control(3),
      I1 => control(2),
      I2 => control(0),
      I3 => control(1),
      O => m00_axis_tlast_reg_i_3_n_0
    );
m00_axis_tlast_reg_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => m00_axis_tlast_reg_i_10_n_0,
      I1 => m00_axis_tlast_reg_i_11_n_0,
      I2 => m00_axis_tlast_reg_i_12_n_0,
      I3 => m00_axis_tlast_reg_i_13_n_0,
      O => m00_axis_tlast_reg_i_4_n_0
    );
m00_axis_tlast_reg_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"70FF"
    )
        port map (
      I0 => s00_axis_tvalid,
      I1 => s01_axis_tvalid,
      I2 => m00_axis_tready,
      I3 => s00_axis_aresetn,
      O => m00_axis_tlast_reg_i_5_n_0
    );
m00_axis_tlast_reg_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => s_counter_reg(13),
      I1 => s_counter_reg(12),
      I2 => s_counter_reg(9),
      I3 => s_counter_reg(10),
      I4 => s_counter_reg(11),
      O => m00_axis_tlast_reg_i_6_n_0
    );
m00_axis_tlast_reg_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s_counter_reg(15),
      I1 => s_counter_reg(14),
      I2 => s_counter_reg(16),
      I3 => s_counter_reg(17),
      O => m00_axis_tlast_reg_i_7_n_0
    );
m00_axis_tlast_reg_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s_counter_reg(6),
      I1 => s_counter_reg(5),
      I2 => s_counter_reg(8),
      I3 => s_counter_reg(7),
      O => m00_axis_tlast_reg_i_8_n_0
    );
m00_axis_tlast_reg_i_9: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => s_counter_reg(0),
      I1 => s_counter_reg(1),
      I2 => s_counter_reg(2),
      I3 => s_counter_reg(4),
      I4 => s_counter_reg(3),
      O => m00_axis_tlast_reg_i_9_n_0
    );
m00_axis_tlast_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      D => m00_axis_tlast_reg_i_1_n_0,
      Q => \^m00_axis_tlast\,
      R => '0'
    );
\m00_axis_tstrb_reg[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axis_aresetn,
      O => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tstrb_reg[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => m00_axis_tready,
      I1 => s01_axis_tvalid,
      I2 => s00_axis_tvalid,
      O => m00_axis_tdata_reg_0
    );
\m00_axis_tstrb_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => \m00_axis_tstrb_reg_reg[3]_0\(0),
      Q => m00_axis_tstrb(0),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tstrb_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => \m00_axis_tstrb_reg_reg[3]_0\(1),
      Q => m00_axis_tstrb(1),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tstrb_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => \m00_axis_tstrb_reg_reg[3]_0\(2),
      Q => m00_axis_tstrb(2),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
\m00_axis_tstrb_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => m00_axis_tdata_reg_0,
      D => \m00_axis_tstrb_reg_reg[3]_0\(3),
      Q => m00_axis_tstrb(3),
      R => \m00_axis_tstrb_reg[3]_i_1_n_0\
    );
m00_axis_tvalid_reg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E2220000"
    )
        port map (
      I0 => \^m00_axis_tvalid\,
      I1 => m00_axis_tready,
      I2 => s01_axis_tvalid,
      I3 => s00_axis_tvalid,
      I4 => s00_axis_aresetn,
      O => m00_axis_tvalid_reg_i_1_n_0
    );
m00_axis_tvalid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      D => m00_axis_tvalid_reg_i_1_n_0,
      Q => \^m00_axis_tvalid\,
      R => '0'
    );
\s_counter[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s00_axis_aresetn,
      I1 => s00_axis_tvalid,
      I2 => s01_axis_tvalid,
      I3 => m00_axis_tready,
      O => valid_counter
    );
\s_counter[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_counter_reg(0),
      O => \s_counter[0]_i_3_n_0\
    );
\s_counter_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_15\,
      Q => s_counter_reg(0),
      R => '0'
    );
\s_counter_reg[0]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \s_counter_reg[0]_i_2_n_0\,
      CO(6) => \s_counter_reg[0]_i_2_n_1\,
      CO(5) => \s_counter_reg[0]_i_2_n_2\,
      CO(4) => \s_counter_reg[0]_i_2_n_3\,
      CO(3) => \s_counter_reg[0]_i_2_n_4\,
      CO(2) => \s_counter_reg[0]_i_2_n_5\,
      CO(1) => \s_counter_reg[0]_i_2_n_6\,
      CO(0) => \s_counter_reg[0]_i_2_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \s_counter_reg[0]_i_2_n_8\,
      O(6) => \s_counter_reg[0]_i_2_n_9\,
      O(5) => \s_counter_reg[0]_i_2_n_10\,
      O(4) => \s_counter_reg[0]_i_2_n_11\,
      O(3) => \s_counter_reg[0]_i_2_n_12\,
      O(2) => \s_counter_reg[0]_i_2_n_13\,
      O(1) => \s_counter_reg[0]_i_2_n_14\,
      O(0) => \s_counter_reg[0]_i_2_n_15\,
      S(7 downto 1) => s_counter_reg(7 downto 1),
      S(0) => \s_counter[0]_i_3_n_0\
    );
\s_counter_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_13\,
      Q => s_counter_reg(10),
      R => '0'
    );
\s_counter_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_12\,
      Q => s_counter_reg(11),
      R => '0'
    );
\s_counter_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_11\,
      Q => s_counter_reg(12),
      R => '0'
    );
\s_counter_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_10\,
      Q => s_counter_reg(13),
      R => '0'
    );
\s_counter_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_9\,
      Q => s_counter_reg(14),
      R => '0'
    );
\s_counter_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_8\,
      Q => s_counter_reg(15),
      R => '0'
    );
\s_counter_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[16]_i_1_n_15\,
      Q => s_counter_reg(16),
      R => '0'
    );
\s_counter_reg[16]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \s_counter_reg[8]_i_1_n_0\,
      CI_TOP => '0',
      CO(7 downto 1) => \NLW_s_counter_reg[16]_i_1_CO_UNCONNECTED\(7 downto 1),
      CO(0) => \s_counter_reg[16]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 2) => \NLW_s_counter_reg[16]_i_1_O_UNCONNECTED\(7 downto 2),
      O(1) => \s_counter_reg[16]_i_1_n_14\,
      O(0) => \s_counter_reg[16]_i_1_n_15\,
      S(7 downto 2) => B"000000",
      S(1 downto 0) => s_counter_reg(17 downto 16)
    );
\s_counter_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[16]_i_1_n_14\,
      Q => s_counter_reg(17),
      R => '0'
    );
\s_counter_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_14\,
      Q => s_counter_reg(1),
      R => '0'
    );
\s_counter_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_13\,
      Q => s_counter_reg(2),
      R => '0'
    );
\s_counter_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_12\,
      Q => s_counter_reg(3),
      R => '0'
    );
\s_counter_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_11\,
      Q => s_counter_reg(4),
      R => '0'
    );
\s_counter_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_10\,
      Q => s_counter_reg(5),
      R => '0'
    );
\s_counter_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_9\,
      Q => s_counter_reg(6),
      R => '0'
    );
\s_counter_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[0]_i_2_n_8\,
      Q => s_counter_reg(7),
      R => '0'
    );
\s_counter_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_15\,
      Q => s_counter_reg(8),
      R => '0'
    );
\s_counter_reg[8]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \s_counter_reg[0]_i_2_n_0\,
      CI_TOP => '0',
      CO(7) => \s_counter_reg[8]_i_1_n_0\,
      CO(6) => \s_counter_reg[8]_i_1_n_1\,
      CO(5) => \s_counter_reg[8]_i_1_n_2\,
      CO(4) => \s_counter_reg[8]_i_1_n_3\,
      CO(3) => \s_counter_reg[8]_i_1_n_4\,
      CO(2) => \s_counter_reg[8]_i_1_n_5\,
      CO(1) => \s_counter_reg[8]_i_1_n_6\,
      CO(0) => \s_counter_reg[8]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \s_counter_reg[8]_i_1_n_8\,
      O(6) => \s_counter_reg[8]_i_1_n_9\,
      O(5) => \s_counter_reg[8]_i_1_n_10\,
      O(4) => \s_counter_reg[8]_i_1_n_11\,
      O(3) => \s_counter_reg[8]_i_1_n_12\,
      O(2) => \s_counter_reg[8]_i_1_n_13\,
      O(1) => \s_counter_reg[8]_i_1_n_14\,
      O(0) => \s_counter_reg[8]_i_1_n_15\,
      S(7 downto 0) => s_counter_reg(15 downto 8)
    );
\s_counter_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \s_counter_reg[8]_i_1_n_14\,
      Q => s_counter_reg(9),
      R => '0'
    );
\valid_counter[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => valid_counter_reg(0),
      O => \valid_counter[0]_i_2_n_0\
    );
\valid_counter_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_15\,
      Q => valid_counter_reg(0),
      R => '0'
    );
\valid_counter_reg[0]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \valid_counter_reg[0]_i_1_n_0\,
      CO(6) => \valid_counter_reg[0]_i_1_n_1\,
      CO(5) => \valid_counter_reg[0]_i_1_n_2\,
      CO(4) => \valid_counter_reg[0]_i_1_n_3\,
      CO(3) => \valid_counter_reg[0]_i_1_n_4\,
      CO(2) => \valid_counter_reg[0]_i_1_n_5\,
      CO(1) => \valid_counter_reg[0]_i_1_n_6\,
      CO(0) => \valid_counter_reg[0]_i_1_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \valid_counter_reg[0]_i_1_n_8\,
      O(6) => \valid_counter_reg[0]_i_1_n_9\,
      O(5) => \valid_counter_reg[0]_i_1_n_10\,
      O(4) => \valid_counter_reg[0]_i_1_n_11\,
      O(3) => \valid_counter_reg[0]_i_1_n_12\,
      O(2) => \valid_counter_reg[0]_i_1_n_13\,
      O(1) => \valid_counter_reg[0]_i_1_n_14\,
      O(0) => \valid_counter_reg[0]_i_1_n_15\,
      S(7 downto 1) => valid_counter_reg(7 downto 1),
      S(0) => \valid_counter[0]_i_2_n_0\
    );
\valid_counter_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_13\,
      Q => valid_counter_reg(10),
      R => '0'
    );
\valid_counter_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_12\,
      Q => valid_counter_reg(11),
      R => '0'
    );
\valid_counter_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_11\,
      Q => valid_counter_reg(12),
      R => '0'
    );
\valid_counter_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_10\,
      Q => valid_counter_reg(13),
      R => '0'
    );
\valid_counter_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_9\,
      Q => valid_counter_reg(14),
      R => '0'
    );
\valid_counter_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_8\,
      Q => valid_counter_reg(15),
      R => '0'
    );
\valid_counter_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_15\,
      Q => valid_counter_reg(16),
      R => '0'
    );
\valid_counter_reg[16]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \valid_counter_reg[8]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_valid_counter_reg[16]_i_1_CO_UNCONNECTED\(7),
      CO(6) => \valid_counter_reg[16]_i_1_n_1\,
      CO(5) => \valid_counter_reg[16]_i_1_n_2\,
      CO(4) => \valid_counter_reg[16]_i_1_n_3\,
      CO(3) => \valid_counter_reg[16]_i_1_n_4\,
      CO(2) => \valid_counter_reg[16]_i_1_n_5\,
      CO(1) => \valid_counter_reg[16]_i_1_n_6\,
      CO(0) => \valid_counter_reg[16]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \valid_counter_reg[16]_i_1_n_8\,
      O(6) => \valid_counter_reg[16]_i_1_n_9\,
      O(5) => \valid_counter_reg[16]_i_1_n_10\,
      O(4) => \valid_counter_reg[16]_i_1_n_11\,
      O(3) => \valid_counter_reg[16]_i_1_n_12\,
      O(2) => \valid_counter_reg[16]_i_1_n_13\,
      O(1) => \valid_counter_reg[16]_i_1_n_14\,
      O(0) => \valid_counter_reg[16]_i_1_n_15\,
      S(7 downto 0) => valid_counter_reg(23 downto 16)
    );
\valid_counter_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_14\,
      Q => valid_counter_reg(17),
      R => '0'
    );
\valid_counter_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_13\,
      Q => valid_counter_reg(18),
      R => '0'
    );
\valid_counter_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_12\,
      Q => valid_counter_reg(19),
      R => '0'
    );
\valid_counter_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_14\,
      Q => valid_counter_reg(1),
      R => '0'
    );
\valid_counter_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_11\,
      Q => valid_counter_reg(20),
      R => '0'
    );
\valid_counter_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_10\,
      Q => valid_counter_reg(21),
      R => '0'
    );
\valid_counter_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_9\,
      Q => valid_counter_reg(22),
      R => '0'
    );
\valid_counter_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[16]_i_1_n_8\,
      Q => valid_counter_reg(23),
      R => '0'
    );
\valid_counter_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_13\,
      Q => valid_counter_reg(2),
      R => '0'
    );
\valid_counter_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_12\,
      Q => valid_counter_reg(3),
      R => '0'
    );
\valid_counter_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_11\,
      Q => valid_counter_reg(4),
      R => '0'
    );
\valid_counter_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_10\,
      Q => valid_counter_reg(5),
      R => '0'
    );
\valid_counter_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_9\,
      Q => valid_counter_reg(6),
      R => '0'
    );
\valid_counter_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[0]_i_1_n_8\,
      Q => valid_counter_reg(7),
      R => '0'
    );
\valid_counter_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_15\,
      Q => valid_counter_reg(8),
      R => '0'
    );
\valid_counter_reg[8]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \valid_counter_reg[0]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \valid_counter_reg[8]_i_1_n_0\,
      CO(6) => \valid_counter_reg[8]_i_1_n_1\,
      CO(5) => \valid_counter_reg[8]_i_1_n_2\,
      CO(4) => \valid_counter_reg[8]_i_1_n_3\,
      CO(3) => \valid_counter_reg[8]_i_1_n_4\,
      CO(2) => \valid_counter_reg[8]_i_1_n_5\,
      CO(1) => \valid_counter_reg[8]_i_1_n_6\,
      CO(0) => \valid_counter_reg[8]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \valid_counter_reg[8]_i_1_n_8\,
      O(6) => \valid_counter_reg[8]_i_1_n_9\,
      O(5) => \valid_counter_reg[8]_i_1_n_10\,
      O(4) => \valid_counter_reg[8]_i_1_n_11\,
      O(3) => \valid_counter_reg[8]_i_1_n_12\,
      O(2) => \valid_counter_reg[8]_i_1_n_13\,
      O(1) => \valid_counter_reg[8]_i_1_n_14\,
      O(0) => \valid_counter_reg[8]_i_1_n_15\,
      S(7 downto 0) => valid_counter_reg(15 downto 8)
    );
\valid_counter_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => valid_counter,
      D => \valid_counter_reg[8]_i_1_n_14\,
      Q => valid_counter_reg(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    s00_axis_aclk : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC;
    s00_axis_tready : out STD_LOGIC;
    s00_axis_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axis_tstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axis_tlast : in STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    s01_axis_aclk : in STD_LOGIC;
    s01_axis_aresetn : in STD_LOGIC;
    s01_axis_tready : out STD_LOGIC;
    s01_axis_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s01_axis_tstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s01_axis_tlast : in STD_LOGIC;
    s01_axis_tvalid : in STD_LOGIC;
    m00_axis_aclk : in STD_LOGIC;
    m00_axis_aresetn : in STD_LOGIC;
    m00_axis_tvalid : out STD_LOGIC;
    m00_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axis_tstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m00_axis_tlast : out STD_LOGIC;
    m00_axis_tready : in STD_LOGIC;
    control : in STD_LOGIC_VECTOR ( 3 downto 0 );
    probe : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_ip_framer_0_1,ip_framer,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "ip_framer,Vivado 2025.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \^control\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^m00_axis_tready\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of m00_axis_aclk : signal is "xilinx.com:signal:clock:1.0 M00_AXIS_CLK CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of m00_axis_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of m00_axis_aclk : signal is "XIL_INTERFACENAME M00_AXIS_CLK, ASSOCIATED_BUSIF M00_AXIS, ASSOCIATED_RESET m00_axis_aresetn, FREQ_HZ 64000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m00_axis_aresetn : signal is "xilinx.com:signal:reset:1.0 M00_AXIS_RST RST";
  attribute X_INTERFACE_MODE of m00_axis_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of m00_axis_aresetn : signal is "XIL_INTERFACENAME M00_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m00_axis_tlast : signal is "xilinx.com:interface:axis:1.0 M00_AXIS TLAST";
  attribute X_INTERFACE_INFO of m00_axis_tready : signal is "xilinx.com:interface:axis:1.0 M00_AXIS TREADY";
  attribute X_INTERFACE_INFO of m00_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 M00_AXIS TVALID";
  attribute X_INTERFACE_MODE of m00_axis_tvalid : signal is "master";
  attribute X_INTERFACE_PARAMETER of m00_axis_tvalid : signal is "XIL_INTERFACENAME M00_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 64000000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXIS_CLK CLK";
  attribute X_INTERFACE_MODE of s00_axis_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s00_axis_aclk : signal is "XIL_INTERFACENAME S00_AXIS_CLK, ASSOCIATED_BUSIF S00_AXIS, ASSOCIATED_RESET s00_axis_aresetn, FREQ_HZ 64000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXIS_RST RST";
  attribute X_INTERFACE_MODE of s00_axis_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s00_axis_aresetn : signal is "XIL_INTERFACENAME S00_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_tlast : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TLAST";
  attribute X_INTERFACE_INFO of s00_axis_tready : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TREADY";
  attribute X_INTERFACE_MODE of s00_axis_tready : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s00_axis_tready : signal is "XIL_INTERFACENAME S00_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 64000000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 16} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency data_width format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency data_fractwidth format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}} TDATA_WIDTH 16 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chan_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_out} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_out_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_chan_sync {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_sync} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_sync_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency chan_sync_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TVALID";
  attribute X_INTERFACE_INFO of s01_axis_aclk : signal is "xilinx.com:signal:clock:1.0 S01_AXIS_CLK CLK";
  attribute X_INTERFACE_MODE of s01_axis_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s01_axis_aclk : signal is "XIL_INTERFACENAME S01_AXIS_CLK, ASSOCIATED_BUSIF S01_AXIS, ASSOCIATED_RESET s01_axis_aresetn, FREQ_HZ 64000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s01_axis_aresetn : signal is "xilinx.com:signal:reset:1.0 S01_AXIS_RST RST";
  attribute X_INTERFACE_MODE of s01_axis_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s01_axis_aresetn : signal is "XIL_INTERFACENAME S01_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s01_axis_tlast : signal is "xilinx.com:interface:axis:1.0 S01_AXIS TLAST";
  attribute X_INTERFACE_INFO of s01_axis_tready : signal is "xilinx.com:interface:axis:1.0 S01_AXIS TREADY";
  attribute X_INTERFACE_MODE of s01_axis_tready : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s01_axis_tready : signal is "XIL_INTERFACENAME S01_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 64000000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 16} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency data_width format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency data_fractwidth format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}} TDATA_WIDTH 16 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chan_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_out} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_out_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_chan_sync {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_sync} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_sync_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency chan_sync_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s01_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 S01_AXIS TVALID";
  attribute X_INTERFACE_INFO of m00_axis_tdata : signal is "xilinx.com:interface:axis:1.0 M00_AXIS TDATA";
  attribute X_INTERFACE_INFO of m00_axis_tstrb : signal is "xilinx.com:interface:axis:1.0 M00_AXIS TSTRB";
  attribute X_INTERFACE_INFO of s00_axis_tdata : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TDATA";
  attribute X_INTERFACE_INFO of s00_axis_tstrb : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TSTRB";
  attribute X_INTERFACE_INFO of s01_axis_tdata : signal is "xilinx.com:interface:axis:1.0 S01_AXIS TDATA";
  attribute X_INTERFACE_INFO of s01_axis_tstrb : signal is "xilinx.com:interface:axis:1.0 S01_AXIS TSTRB";
begin
  \^control\(3 downto 0) <= control(3 downto 0);
  \^m00_axis_tready\ <= m00_axis_tready;
  probe(3 downto 0) <= \^control\(3 downto 0);
  s00_axis_tready <= \^m00_axis_tready\;
  s01_axis_tready <= \^m00_axis_tready\;
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ip_framer
     port map (
      D(31 downto 16) => s01_axis_tdata(15 downto 0),
      D(15 downto 0) => s00_axis_tdata(15 downto 0),
      control(3 downto 0) => \^control\(3 downto 0),
      m00_axis_tdata(31 downto 0) => m00_axis_tdata(31 downto 0),
      m00_axis_tlast => m00_axis_tlast,
      m00_axis_tready => \^m00_axis_tready\,
      m00_axis_tstrb(3 downto 0) => m00_axis_tstrb(3 downto 0),
      \m00_axis_tstrb_reg_reg[3]_0\(3 downto 2) => s00_axis_tstrb(1 downto 0),
      \m00_axis_tstrb_reg_reg[3]_0\(1 downto 0) => s01_axis_tstrb(1 downto 0),
      m00_axis_tvalid => m00_axis_tvalid,
      s00_axis_aclk => s00_axis_aclk,
      s00_axis_aresetn => s00_axis_aresetn,
      s00_axis_tvalid => s00_axis_tvalid,
      s01_axis_tvalid => s01_axis_tvalid
    );
end STRUCTURE;
