// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
// Date        : Fri Oct 24 12:55:04 2025
// Host        : eecs-digital-40 running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_ip_framer_0_1_sim_netlist.v
// Design      : design_1_ip_framer_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu48dr-ffvg1517-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_ip_framer_0_1,ip_framer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "ip_framer,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (s00_axis_aclk,
    s00_axis_aresetn,
    s00_axis_tready,
    s00_axis_tdata,
    s00_axis_tstrb,
    s00_axis_tlast,
    s00_axis_tvalid,
    s01_axis_aclk,
    s01_axis_aresetn,
    s01_axis_tready,
    s01_axis_tdata,
    s01_axis_tstrb,
    s01_axis_tlast,
    s01_axis_tvalid,
    m00_axis_aclk,
    m00_axis_aresetn,
    m00_axis_tvalid,
    m00_axis_tdata,
    m00_axis_tstrb,
    m00_axis_tlast,
    m00_axis_tready,
    control,
    probe);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXIS_CLK CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS_CLK, ASSOCIATED_BUSIF S00_AXIS, ASSOCIATED_RESET s00_axis_aresetn, FREQ_HZ 64000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, INSERT_VIP 0" *) input s00_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXIS_RST RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TREADY" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 64000000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 16} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency data_width format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency data_fractwidth format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}} TDATA_WIDTH 16 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chan_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_out} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_out_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_chan_sync {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_sync} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_sync_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency chan_sync_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) output s00_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TDATA" *) input [15:0]s00_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TSTRB" *) input [3:0]s00_axis_tstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TLAST" *) input s00_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TVALID" *) input s00_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S01_AXIS_CLK CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S01_AXIS_CLK, ASSOCIATED_BUSIF S01_AXIS, ASSOCIATED_RESET s01_axis_aresetn, FREQ_HZ 64000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, INSERT_VIP 0" *) input s01_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S01_AXIS_RST RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S01_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s01_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TREADY" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S01_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 64000000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 16} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency data_width format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency data_fractwidth format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}} TDATA_WIDTH 16 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chan_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_out} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_out_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_chan_sync {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan_sync} enabled {attribs {resolve_type generated dependency enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chan_sync_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency chan_sync_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) output s01_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TDATA" *) input [15:0]s01_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TSTRB" *) input [3:0]s01_axis_tstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TLAST" *) input s01_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S01_AXIS TVALID" *) input s01_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 M00_AXIS_CLK CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXIS_CLK, ASSOCIATED_BUSIF M00_AXIS, ASSOCIATED_RESET m00_axis_aresetn, FREQ_HZ 64000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, INSERT_VIP 0" *) input m00_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 M00_AXIS_RST RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input m00_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TVALID" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 64000000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_adc2, LAYERED_METADATA undef, INSERT_VIP 0" *) output m00_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TDATA" *) output [31:0]m00_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TSTRB" *) output [3:0]m00_axis_tstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TLAST" *) output m00_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TREADY" *) input m00_axis_tready;
  input [3:0]control;
  output [3:0]probe;

  wire [3:0]control;
  wire [31:0]m00_axis_tdata;
  wire m00_axis_tlast;
  wire m00_axis_tready;
  wire [3:0]m00_axis_tstrb;
  wire m00_axis_tvalid;
  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire [15:0]s00_axis_tdata;
  wire [3:0]s00_axis_tstrb;
  wire s00_axis_tvalid;
  wire [15:0]s01_axis_tdata;
  wire [3:0]s01_axis_tstrb;
  wire s01_axis_tvalid;

  assign probe[3:0] = control;
  assign s00_axis_tready = m00_axis_tready;
  assign s01_axis_tready = m00_axis_tready;
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ip_framer inst
       (.D({s01_axis_tdata,s00_axis_tdata}),
        .control(control),
        .m00_axis_tdata(m00_axis_tdata),
        .m00_axis_tlast(m00_axis_tlast),
        .m00_axis_tready(m00_axis_tready),
        .m00_axis_tstrb(m00_axis_tstrb),
        .\m00_axis_tstrb_reg_reg[3]_0 ({s00_axis_tstrb[1:0],s01_axis_tstrb[1:0]}),
        .m00_axis_tvalid(m00_axis_tvalid),
        .s00_axis_aclk(s00_axis_aclk),
        .s00_axis_aresetn(s00_axis_aresetn),
        .s00_axis_tvalid(s00_axis_tvalid),
        .s01_axis_tvalid(s01_axis_tvalid));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ip_framer
   (m00_axis_tstrb,
    m00_axis_tlast,
    m00_axis_tdata,
    m00_axis_tvalid,
    s00_axis_tvalid,
    s01_axis_tvalid,
    m00_axis_tready,
    s00_axis_aresetn,
    D,
    s00_axis_aclk,
    \m00_axis_tstrb_reg_reg[3]_0 ,
    control);
  output [3:0]m00_axis_tstrb;
  output m00_axis_tlast;
  output [31:0]m00_axis_tdata;
  output m00_axis_tvalid;
  input s00_axis_tvalid;
  input s01_axis_tvalid;
  input m00_axis_tready;
  input s00_axis_aresetn;
  input [31:0]D;
  input s00_axis_aclk;
  input [3:0]\m00_axis_tstrb_reg_reg[3]_0 ;
  input [3:0]control;

  wire [31:0]D;
  wire [3:0]control;
  wire [31:0]m00_axis_tdata;
  wire [31:0]m00_axis_tdata_reg;
  wire m00_axis_tdata_reg_0;
  wire m00_axis_tlast;
  wire m00_axis_tlast_reg_i_10_n_0;
  wire m00_axis_tlast_reg_i_11_n_0;
  wire m00_axis_tlast_reg_i_12_n_0;
  wire m00_axis_tlast_reg_i_13_n_0;
  wire m00_axis_tlast_reg_i_1_n_0;
  wire m00_axis_tlast_reg_i_2_n_0;
  wire m00_axis_tlast_reg_i_3_n_0;
  wire m00_axis_tlast_reg_i_4_n_0;
  wire m00_axis_tlast_reg_i_5_n_0;
  wire m00_axis_tlast_reg_i_6_n_0;
  wire m00_axis_tlast_reg_i_7_n_0;
  wire m00_axis_tlast_reg_i_8_n_0;
  wire m00_axis_tlast_reg_i_9_n_0;
  wire m00_axis_tready;
  wire [3:0]m00_axis_tstrb;
  wire \m00_axis_tstrb_reg[3]_i_1_n_0 ;
  wire [3:0]\m00_axis_tstrb_reg_reg[3]_0 ;
  wire m00_axis_tvalid;
  wire m00_axis_tvalid_reg_i_1_n_0;
  wire p_0_in;
  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire s00_axis_tvalid;
  wire s01_axis_tvalid;
  wire \s_counter[0]_i_3_n_0 ;
  wire [17:0]s_counter_reg;
  wire \s_counter_reg[0]_i_2_n_0 ;
  wire \s_counter_reg[0]_i_2_n_1 ;
  wire \s_counter_reg[0]_i_2_n_10 ;
  wire \s_counter_reg[0]_i_2_n_11 ;
  wire \s_counter_reg[0]_i_2_n_12 ;
  wire \s_counter_reg[0]_i_2_n_13 ;
  wire \s_counter_reg[0]_i_2_n_14 ;
  wire \s_counter_reg[0]_i_2_n_15 ;
  wire \s_counter_reg[0]_i_2_n_2 ;
  wire \s_counter_reg[0]_i_2_n_3 ;
  wire \s_counter_reg[0]_i_2_n_4 ;
  wire \s_counter_reg[0]_i_2_n_5 ;
  wire \s_counter_reg[0]_i_2_n_6 ;
  wire \s_counter_reg[0]_i_2_n_7 ;
  wire \s_counter_reg[0]_i_2_n_8 ;
  wire \s_counter_reg[0]_i_2_n_9 ;
  wire \s_counter_reg[16]_i_1_n_14 ;
  wire \s_counter_reg[16]_i_1_n_15 ;
  wire \s_counter_reg[16]_i_1_n_7 ;
  wire \s_counter_reg[8]_i_1_n_0 ;
  wire \s_counter_reg[8]_i_1_n_1 ;
  wire \s_counter_reg[8]_i_1_n_10 ;
  wire \s_counter_reg[8]_i_1_n_11 ;
  wire \s_counter_reg[8]_i_1_n_12 ;
  wire \s_counter_reg[8]_i_1_n_13 ;
  wire \s_counter_reg[8]_i_1_n_14 ;
  wire \s_counter_reg[8]_i_1_n_15 ;
  wire \s_counter_reg[8]_i_1_n_2 ;
  wire \s_counter_reg[8]_i_1_n_3 ;
  wire \s_counter_reg[8]_i_1_n_4 ;
  wire \s_counter_reg[8]_i_1_n_5 ;
  wire \s_counter_reg[8]_i_1_n_6 ;
  wire \s_counter_reg[8]_i_1_n_7 ;
  wire \s_counter_reg[8]_i_1_n_8 ;
  wire \s_counter_reg[8]_i_1_n_9 ;
  wire valid_counter;
  wire \valid_counter[0]_i_2_n_0 ;
  wire [23:0]valid_counter_reg;
  wire \valid_counter_reg[0]_i_1_n_0 ;
  wire \valid_counter_reg[0]_i_1_n_1 ;
  wire \valid_counter_reg[0]_i_1_n_10 ;
  wire \valid_counter_reg[0]_i_1_n_11 ;
  wire \valid_counter_reg[0]_i_1_n_12 ;
  wire \valid_counter_reg[0]_i_1_n_13 ;
  wire \valid_counter_reg[0]_i_1_n_14 ;
  wire \valid_counter_reg[0]_i_1_n_15 ;
  wire \valid_counter_reg[0]_i_1_n_2 ;
  wire \valid_counter_reg[0]_i_1_n_3 ;
  wire \valid_counter_reg[0]_i_1_n_4 ;
  wire \valid_counter_reg[0]_i_1_n_5 ;
  wire \valid_counter_reg[0]_i_1_n_6 ;
  wire \valid_counter_reg[0]_i_1_n_7 ;
  wire \valid_counter_reg[0]_i_1_n_8 ;
  wire \valid_counter_reg[0]_i_1_n_9 ;
  wire \valid_counter_reg[16]_i_1_n_1 ;
  wire \valid_counter_reg[16]_i_1_n_10 ;
  wire \valid_counter_reg[16]_i_1_n_11 ;
  wire \valid_counter_reg[16]_i_1_n_12 ;
  wire \valid_counter_reg[16]_i_1_n_13 ;
  wire \valid_counter_reg[16]_i_1_n_14 ;
  wire \valid_counter_reg[16]_i_1_n_15 ;
  wire \valid_counter_reg[16]_i_1_n_2 ;
  wire \valid_counter_reg[16]_i_1_n_3 ;
  wire \valid_counter_reg[16]_i_1_n_4 ;
  wire \valid_counter_reg[16]_i_1_n_5 ;
  wire \valid_counter_reg[16]_i_1_n_6 ;
  wire \valid_counter_reg[16]_i_1_n_7 ;
  wire \valid_counter_reg[16]_i_1_n_8 ;
  wire \valid_counter_reg[16]_i_1_n_9 ;
  wire \valid_counter_reg[8]_i_1_n_0 ;
  wire \valid_counter_reg[8]_i_1_n_1 ;
  wire \valid_counter_reg[8]_i_1_n_10 ;
  wire \valid_counter_reg[8]_i_1_n_11 ;
  wire \valid_counter_reg[8]_i_1_n_12 ;
  wire \valid_counter_reg[8]_i_1_n_13 ;
  wire \valid_counter_reg[8]_i_1_n_14 ;
  wire \valid_counter_reg[8]_i_1_n_15 ;
  wire \valid_counter_reg[8]_i_1_n_2 ;
  wire \valid_counter_reg[8]_i_1_n_3 ;
  wire \valid_counter_reg[8]_i_1_n_4 ;
  wire \valid_counter_reg[8]_i_1_n_5 ;
  wire \valid_counter_reg[8]_i_1_n_6 ;
  wire \valid_counter_reg[8]_i_1_n_7 ;
  wire \valid_counter_reg[8]_i_1_n_8 ;
  wire \valid_counter_reg[8]_i_1_n_9 ;
  wire [7:1]\NLW_s_counter_reg[16]_i_1_CO_UNCONNECTED ;
  wire [7:2]\NLW_s_counter_reg[16]_i_1_O_UNCONNECTED ;
  wire [7:7]\NLW_valid_counter_reg[16]_i_1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[0]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[0]),
        .I2(m00_axis_tdata_reg[0]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[0]),
        .O(m00_axis_tdata[0]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[10]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[10]),
        .I2(m00_axis_tdata_reg[10]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[10]),
        .O(m00_axis_tdata[10]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[11]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[11]),
        .I2(m00_axis_tdata_reg[11]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[11]),
        .O(m00_axis_tdata[11]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[12]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[12]),
        .I2(m00_axis_tdata_reg[12]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[12]),
        .O(m00_axis_tdata[12]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[13]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[13]),
        .I2(m00_axis_tdata_reg[13]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[13]),
        .O(m00_axis_tdata[13]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[14]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[14]),
        .I2(m00_axis_tdata_reg[14]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[14]),
        .O(m00_axis_tdata[14]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[15]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[15]),
        .I2(m00_axis_tdata_reg[15]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[15]),
        .O(m00_axis_tdata[15]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[16]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[16]),
        .I2(m00_axis_tdata_reg[16]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[16]),
        .O(m00_axis_tdata[16]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[17]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[17]),
        .I2(m00_axis_tdata_reg[17]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[17]),
        .O(m00_axis_tdata[17]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[18]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[18]),
        .I2(m00_axis_tdata_reg[18]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[0]),
        .O(m00_axis_tdata[18]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[19]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[19]),
        .I2(m00_axis_tdata_reg[19]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[1]),
        .O(m00_axis_tdata[19]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[1]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[1]),
        .I2(m00_axis_tdata_reg[1]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[1]),
        .O(m00_axis_tdata[1]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[20]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[20]),
        .I2(m00_axis_tdata_reg[20]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[2]),
        .O(m00_axis_tdata[20]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[21]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[21]),
        .I2(m00_axis_tdata_reg[21]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[3]),
        .O(m00_axis_tdata[21]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[22]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[22]),
        .I2(m00_axis_tdata_reg[22]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[4]),
        .O(m00_axis_tdata[22]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[23]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[23]),
        .I2(m00_axis_tdata_reg[23]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[5]),
        .O(m00_axis_tdata[23]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[24]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[0]),
        .I2(m00_axis_tdata_reg[24]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[6]),
        .O(m00_axis_tdata[24]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[25]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[1]),
        .I2(m00_axis_tdata_reg[25]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[7]),
        .O(m00_axis_tdata[25]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[26]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[2]),
        .I2(m00_axis_tdata_reg[26]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[8]),
        .O(m00_axis_tdata[26]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[27]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[3]),
        .I2(m00_axis_tdata_reg[27]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[9]),
        .O(m00_axis_tdata[27]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[28]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[4]),
        .I2(m00_axis_tdata_reg[28]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[10]),
        .O(m00_axis_tdata[28]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[29]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[5]),
        .I2(m00_axis_tdata_reg[29]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[11]),
        .O(m00_axis_tdata[29]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[2]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[2]),
        .I2(m00_axis_tdata_reg[2]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[2]),
        .O(m00_axis_tdata[2]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[30]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[6]),
        .I2(m00_axis_tdata_reg[30]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[12]),
        .O(m00_axis_tdata[30]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[31]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[7]),
        .I2(m00_axis_tdata_reg[31]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[13]),
        .O(m00_axis_tdata[31]));
  LUT2 #(
    .INIT(4'hE)) 
    \m00_axis_tdata[31]_INST_0_i_1 
       (.I0(control[3]),
        .I1(control[2]),
        .O(p_0_in));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[3]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[3]),
        .I2(m00_axis_tdata_reg[3]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[3]),
        .O(m00_axis_tdata[3]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[4]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[4]),
        .I2(m00_axis_tdata_reg[4]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[4]),
        .O(m00_axis_tdata[4]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[5]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[5]),
        .I2(m00_axis_tdata_reg[5]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[5]),
        .O(m00_axis_tdata[5]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[6]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[6]),
        .I2(m00_axis_tdata_reg[6]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[6]),
        .O(m00_axis_tdata[6]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[7]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[7]),
        .I2(m00_axis_tdata_reg[7]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[7]),
        .O(m00_axis_tdata[7]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[8]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[8]),
        .I2(m00_axis_tdata_reg[8]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[8]),
        .O(m00_axis_tdata[8]));
  LUT6 #(
    .INIT(64'hF5F0E4F0A0F0E4F0)) 
    \m00_axis_tdata[9]_INST_0 
       (.I0(p_0_in),
        .I1(valid_counter_reg[9]),
        .I2(m00_axis_tdata_reg[9]),
        .I3(control[0]),
        .I4(control[1]),
        .I5(s_counter_reg[9]),
        .O(m00_axis_tdata[9]));
  FDRE \m00_axis_tdata_reg_reg[0] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[0]),
        .Q(m00_axis_tdata_reg[0]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[10] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[10]),
        .Q(m00_axis_tdata_reg[10]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[11] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[11]),
        .Q(m00_axis_tdata_reg[11]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[12] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[12]),
        .Q(m00_axis_tdata_reg[12]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[13] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[13]),
        .Q(m00_axis_tdata_reg[13]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[14] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[14]),
        .Q(m00_axis_tdata_reg[14]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[15] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[15]),
        .Q(m00_axis_tdata_reg[15]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[16] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[16]),
        .Q(m00_axis_tdata_reg[16]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[17] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[17]),
        .Q(m00_axis_tdata_reg[17]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[18] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[18]),
        .Q(m00_axis_tdata_reg[18]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[19] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[19]),
        .Q(m00_axis_tdata_reg[19]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[1] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[1]),
        .Q(m00_axis_tdata_reg[1]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[20] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[20]),
        .Q(m00_axis_tdata_reg[20]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[21] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[21]),
        .Q(m00_axis_tdata_reg[21]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[22] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[22]),
        .Q(m00_axis_tdata_reg[22]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[23] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[23]),
        .Q(m00_axis_tdata_reg[23]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[24] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[24]),
        .Q(m00_axis_tdata_reg[24]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[25] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[25]),
        .Q(m00_axis_tdata_reg[25]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[26] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[26]),
        .Q(m00_axis_tdata_reg[26]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[27] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[27]),
        .Q(m00_axis_tdata_reg[27]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[28] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[28]),
        .Q(m00_axis_tdata_reg[28]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[29] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[29]),
        .Q(m00_axis_tdata_reg[29]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[2] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[2]),
        .Q(m00_axis_tdata_reg[2]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[30] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[30]),
        .Q(m00_axis_tdata_reg[30]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[31] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[31]),
        .Q(m00_axis_tdata_reg[31]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[3] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[3]),
        .Q(m00_axis_tdata_reg[3]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[4] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[4]),
        .Q(m00_axis_tdata_reg[4]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[5] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[5]),
        .Q(m00_axis_tdata_reg[5]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[6] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[6]),
        .Q(m00_axis_tdata_reg[6]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[7] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[7]),
        .Q(m00_axis_tdata_reg[7]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[8] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[8]),
        .Q(m00_axis_tdata_reg[8]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tdata_reg_reg[9] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(D[9]),
        .Q(m00_axis_tdata_reg[9]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000EEE222E2)) 
    m00_axis_tlast_reg_i_1
       (.I0(m00_axis_tlast),
        .I1(m00_axis_tready),
        .I2(m00_axis_tlast_reg_i_2_n_0),
        .I3(m00_axis_tlast_reg_i_3_n_0),
        .I4(m00_axis_tlast_reg_i_4_n_0),
        .I5(m00_axis_tlast_reg_i_5_n_0),
        .O(m00_axis_tlast_reg_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    m00_axis_tlast_reg_i_10
       (.I0(valid_counter_reg[14]),
        .I1(valid_counter_reg[12]),
        .I2(valid_counter_reg[13]),
        .I3(valid_counter_reg[17]),
        .I4(valid_counter_reg[15]),
        .I5(valid_counter_reg[16]),
        .O(m00_axis_tlast_reg_i_10_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    m00_axis_tlast_reg_i_11
       (.I0(valid_counter_reg[22]),
        .I1(valid_counter_reg[21]),
        .I2(valid_counter_reg[23]),
        .I3(valid_counter_reg[18]),
        .I4(valid_counter_reg[19]),
        .I5(valid_counter_reg[20]),
        .O(m00_axis_tlast_reg_i_11_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    m00_axis_tlast_reg_i_12
       (.I0(valid_counter_reg[11]),
        .I1(valid_counter_reg[9]),
        .I2(valid_counter_reg[10]),
        .I3(valid_counter_reg[6]),
        .I4(valid_counter_reg[7]),
        .I5(valid_counter_reg[8]),
        .O(m00_axis_tlast_reg_i_12_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    m00_axis_tlast_reg_i_13
       (.I0(valid_counter_reg[5]),
        .I1(valid_counter_reg[3]),
        .I2(valid_counter_reg[4]),
        .I3(valid_counter_reg[0]),
        .I4(valid_counter_reg[1]),
        .I5(valid_counter_reg[2]),
        .O(m00_axis_tlast_reg_i_13_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    m00_axis_tlast_reg_i_2
       (.I0(m00_axis_tlast_reg_i_6_n_0),
        .I1(m00_axis_tlast_reg_i_7_n_0),
        .I2(m00_axis_tlast_reg_i_8_n_0),
        .I3(m00_axis_tlast_reg_i_9_n_0),
        .O(m00_axis_tlast_reg_i_2_n_0));
  LUT4 #(
    .INIT(16'hEAAA)) 
    m00_axis_tlast_reg_i_3
       (.I0(control[3]),
        .I1(control[2]),
        .I2(control[0]),
        .I3(control[1]),
        .O(m00_axis_tlast_reg_i_3_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    m00_axis_tlast_reg_i_4
       (.I0(m00_axis_tlast_reg_i_10_n_0),
        .I1(m00_axis_tlast_reg_i_11_n_0),
        .I2(m00_axis_tlast_reg_i_12_n_0),
        .I3(m00_axis_tlast_reg_i_13_n_0),
        .O(m00_axis_tlast_reg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h70FF)) 
    m00_axis_tlast_reg_i_5
       (.I0(s00_axis_tvalid),
        .I1(s01_axis_tvalid),
        .I2(m00_axis_tready),
        .I3(s00_axis_aresetn),
        .O(m00_axis_tlast_reg_i_5_n_0));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    m00_axis_tlast_reg_i_6
       (.I0(s_counter_reg[13]),
        .I1(s_counter_reg[12]),
        .I2(s_counter_reg[9]),
        .I3(s_counter_reg[10]),
        .I4(s_counter_reg[11]),
        .O(m00_axis_tlast_reg_i_6_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    m00_axis_tlast_reg_i_7
       (.I0(s_counter_reg[15]),
        .I1(s_counter_reg[14]),
        .I2(s_counter_reg[16]),
        .I3(s_counter_reg[17]),
        .O(m00_axis_tlast_reg_i_7_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    m00_axis_tlast_reg_i_8
       (.I0(s_counter_reg[6]),
        .I1(s_counter_reg[5]),
        .I2(s_counter_reg[8]),
        .I3(s_counter_reg[7]),
        .O(m00_axis_tlast_reg_i_8_n_0));
  LUT5 #(
    .INIT(32'h80000000)) 
    m00_axis_tlast_reg_i_9
       (.I0(s_counter_reg[0]),
        .I1(s_counter_reg[1]),
        .I2(s_counter_reg[2]),
        .I3(s_counter_reg[4]),
        .I4(s_counter_reg[3]),
        .O(m00_axis_tlast_reg_i_9_n_0));
  FDRE m00_axis_tlast_reg_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .D(m00_axis_tlast_reg_i_1_n_0),
        .Q(m00_axis_tlast),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \m00_axis_tstrb_reg[3]_i_1 
       (.I0(s00_axis_aresetn),
        .O(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \m00_axis_tstrb_reg[3]_i_2 
       (.I0(m00_axis_tready),
        .I1(s01_axis_tvalid),
        .I2(s00_axis_tvalid),
        .O(m00_axis_tdata_reg_0));
  FDRE \m00_axis_tstrb_reg_reg[0] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(\m00_axis_tstrb_reg_reg[3]_0 [0]),
        .Q(m00_axis_tstrb[0]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tstrb_reg_reg[1] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(\m00_axis_tstrb_reg_reg[3]_0 [1]),
        .Q(m00_axis_tstrb[1]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tstrb_reg_reg[2] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(\m00_axis_tstrb_reg_reg[3]_0 [2]),
        .Q(m00_axis_tstrb[2]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  FDRE \m00_axis_tstrb_reg_reg[3] 
       (.C(s00_axis_aclk),
        .CE(m00_axis_tdata_reg_0),
        .D(\m00_axis_tstrb_reg_reg[3]_0 [3]),
        .Q(m00_axis_tstrb[3]),
        .R(\m00_axis_tstrb_reg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE2220000)) 
    m00_axis_tvalid_reg_i_1
       (.I0(m00_axis_tvalid),
        .I1(m00_axis_tready),
        .I2(s01_axis_tvalid),
        .I3(s00_axis_tvalid),
        .I4(s00_axis_aresetn),
        .O(m00_axis_tvalid_reg_i_1_n_0));
  FDRE m00_axis_tvalid_reg_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .D(m00_axis_tvalid_reg_i_1_n_0),
        .Q(m00_axis_tvalid),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h8000)) 
    \s_counter[0]_i_1 
       (.I0(s00_axis_aresetn),
        .I1(s00_axis_tvalid),
        .I2(s01_axis_tvalid),
        .I3(m00_axis_tready),
        .O(valid_counter));
  LUT1 #(
    .INIT(2'h1)) 
    \s_counter[0]_i_3 
       (.I0(s_counter_reg[0]),
        .O(\s_counter[0]_i_3_n_0 ));
  FDRE \s_counter_reg[0] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_15 ),
        .Q(s_counter_reg[0]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \s_counter_reg[0]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\s_counter_reg[0]_i_2_n_0 ,\s_counter_reg[0]_i_2_n_1 ,\s_counter_reg[0]_i_2_n_2 ,\s_counter_reg[0]_i_2_n_3 ,\s_counter_reg[0]_i_2_n_4 ,\s_counter_reg[0]_i_2_n_5 ,\s_counter_reg[0]_i_2_n_6 ,\s_counter_reg[0]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\s_counter_reg[0]_i_2_n_8 ,\s_counter_reg[0]_i_2_n_9 ,\s_counter_reg[0]_i_2_n_10 ,\s_counter_reg[0]_i_2_n_11 ,\s_counter_reg[0]_i_2_n_12 ,\s_counter_reg[0]_i_2_n_13 ,\s_counter_reg[0]_i_2_n_14 ,\s_counter_reg[0]_i_2_n_15 }),
        .S({s_counter_reg[7:1],\s_counter[0]_i_3_n_0 }));
  FDRE \s_counter_reg[10] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_13 ),
        .Q(s_counter_reg[10]),
        .R(1'b0));
  FDRE \s_counter_reg[11] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_12 ),
        .Q(s_counter_reg[11]),
        .R(1'b0));
  FDRE \s_counter_reg[12] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_11 ),
        .Q(s_counter_reg[12]),
        .R(1'b0));
  FDRE \s_counter_reg[13] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_10 ),
        .Q(s_counter_reg[13]),
        .R(1'b0));
  FDRE \s_counter_reg[14] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_9 ),
        .Q(s_counter_reg[14]),
        .R(1'b0));
  FDRE \s_counter_reg[15] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_8 ),
        .Q(s_counter_reg[15]),
        .R(1'b0));
  FDRE \s_counter_reg[16] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[16]_i_1_n_15 ),
        .Q(s_counter_reg[16]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \s_counter_reg[16]_i_1 
       (.CI(\s_counter_reg[8]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_s_counter_reg[16]_i_1_CO_UNCONNECTED [7:1],\s_counter_reg[16]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_s_counter_reg[16]_i_1_O_UNCONNECTED [7:2],\s_counter_reg[16]_i_1_n_14 ,\s_counter_reg[16]_i_1_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s_counter_reg[17:16]}));
  FDRE \s_counter_reg[17] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[16]_i_1_n_14 ),
        .Q(s_counter_reg[17]),
        .R(1'b0));
  FDRE \s_counter_reg[1] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_14 ),
        .Q(s_counter_reg[1]),
        .R(1'b0));
  FDRE \s_counter_reg[2] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_13 ),
        .Q(s_counter_reg[2]),
        .R(1'b0));
  FDRE \s_counter_reg[3] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_12 ),
        .Q(s_counter_reg[3]),
        .R(1'b0));
  FDRE \s_counter_reg[4] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_11 ),
        .Q(s_counter_reg[4]),
        .R(1'b0));
  FDRE \s_counter_reg[5] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_10 ),
        .Q(s_counter_reg[5]),
        .R(1'b0));
  FDRE \s_counter_reg[6] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_9 ),
        .Q(s_counter_reg[6]),
        .R(1'b0));
  FDRE \s_counter_reg[7] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[0]_i_2_n_8 ),
        .Q(s_counter_reg[7]),
        .R(1'b0));
  FDRE \s_counter_reg[8] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_15 ),
        .Q(s_counter_reg[8]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \s_counter_reg[8]_i_1 
       (.CI(\s_counter_reg[0]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\s_counter_reg[8]_i_1_n_0 ,\s_counter_reg[8]_i_1_n_1 ,\s_counter_reg[8]_i_1_n_2 ,\s_counter_reg[8]_i_1_n_3 ,\s_counter_reg[8]_i_1_n_4 ,\s_counter_reg[8]_i_1_n_5 ,\s_counter_reg[8]_i_1_n_6 ,\s_counter_reg[8]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\s_counter_reg[8]_i_1_n_8 ,\s_counter_reg[8]_i_1_n_9 ,\s_counter_reg[8]_i_1_n_10 ,\s_counter_reg[8]_i_1_n_11 ,\s_counter_reg[8]_i_1_n_12 ,\s_counter_reg[8]_i_1_n_13 ,\s_counter_reg[8]_i_1_n_14 ,\s_counter_reg[8]_i_1_n_15 }),
        .S(s_counter_reg[15:8]));
  FDRE \s_counter_reg[9] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\s_counter_reg[8]_i_1_n_14 ),
        .Q(s_counter_reg[9]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \valid_counter[0]_i_2 
       (.I0(valid_counter_reg[0]),
        .O(\valid_counter[0]_i_2_n_0 ));
  FDRE \valid_counter_reg[0] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_15 ),
        .Q(valid_counter_reg[0]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \valid_counter_reg[0]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\valid_counter_reg[0]_i_1_n_0 ,\valid_counter_reg[0]_i_1_n_1 ,\valid_counter_reg[0]_i_1_n_2 ,\valid_counter_reg[0]_i_1_n_3 ,\valid_counter_reg[0]_i_1_n_4 ,\valid_counter_reg[0]_i_1_n_5 ,\valid_counter_reg[0]_i_1_n_6 ,\valid_counter_reg[0]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\valid_counter_reg[0]_i_1_n_8 ,\valid_counter_reg[0]_i_1_n_9 ,\valid_counter_reg[0]_i_1_n_10 ,\valid_counter_reg[0]_i_1_n_11 ,\valid_counter_reg[0]_i_1_n_12 ,\valid_counter_reg[0]_i_1_n_13 ,\valid_counter_reg[0]_i_1_n_14 ,\valid_counter_reg[0]_i_1_n_15 }),
        .S({valid_counter_reg[7:1],\valid_counter[0]_i_2_n_0 }));
  FDRE \valid_counter_reg[10] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_13 ),
        .Q(valid_counter_reg[10]),
        .R(1'b0));
  FDRE \valid_counter_reg[11] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_12 ),
        .Q(valid_counter_reg[11]),
        .R(1'b0));
  FDRE \valid_counter_reg[12] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_11 ),
        .Q(valid_counter_reg[12]),
        .R(1'b0));
  FDRE \valid_counter_reg[13] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_10 ),
        .Q(valid_counter_reg[13]),
        .R(1'b0));
  FDRE \valid_counter_reg[14] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_9 ),
        .Q(valid_counter_reg[14]),
        .R(1'b0));
  FDRE \valid_counter_reg[15] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_8 ),
        .Q(valid_counter_reg[15]),
        .R(1'b0));
  FDRE \valid_counter_reg[16] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_15 ),
        .Q(valid_counter_reg[16]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \valid_counter_reg[16]_i_1 
       (.CI(\valid_counter_reg[8]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_valid_counter_reg[16]_i_1_CO_UNCONNECTED [7],\valid_counter_reg[16]_i_1_n_1 ,\valid_counter_reg[16]_i_1_n_2 ,\valid_counter_reg[16]_i_1_n_3 ,\valid_counter_reg[16]_i_1_n_4 ,\valid_counter_reg[16]_i_1_n_5 ,\valid_counter_reg[16]_i_1_n_6 ,\valid_counter_reg[16]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\valid_counter_reg[16]_i_1_n_8 ,\valid_counter_reg[16]_i_1_n_9 ,\valid_counter_reg[16]_i_1_n_10 ,\valid_counter_reg[16]_i_1_n_11 ,\valid_counter_reg[16]_i_1_n_12 ,\valid_counter_reg[16]_i_1_n_13 ,\valid_counter_reg[16]_i_1_n_14 ,\valid_counter_reg[16]_i_1_n_15 }),
        .S(valid_counter_reg[23:16]));
  FDRE \valid_counter_reg[17] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_14 ),
        .Q(valid_counter_reg[17]),
        .R(1'b0));
  FDRE \valid_counter_reg[18] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_13 ),
        .Q(valid_counter_reg[18]),
        .R(1'b0));
  FDRE \valid_counter_reg[19] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_12 ),
        .Q(valid_counter_reg[19]),
        .R(1'b0));
  FDRE \valid_counter_reg[1] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_14 ),
        .Q(valid_counter_reg[1]),
        .R(1'b0));
  FDRE \valid_counter_reg[20] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_11 ),
        .Q(valid_counter_reg[20]),
        .R(1'b0));
  FDRE \valid_counter_reg[21] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_10 ),
        .Q(valid_counter_reg[21]),
        .R(1'b0));
  FDRE \valid_counter_reg[22] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_9 ),
        .Q(valid_counter_reg[22]),
        .R(1'b0));
  FDRE \valid_counter_reg[23] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[16]_i_1_n_8 ),
        .Q(valid_counter_reg[23]),
        .R(1'b0));
  FDRE \valid_counter_reg[2] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_13 ),
        .Q(valid_counter_reg[2]),
        .R(1'b0));
  FDRE \valid_counter_reg[3] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_12 ),
        .Q(valid_counter_reg[3]),
        .R(1'b0));
  FDRE \valid_counter_reg[4] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_11 ),
        .Q(valid_counter_reg[4]),
        .R(1'b0));
  FDRE \valid_counter_reg[5] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_10 ),
        .Q(valid_counter_reg[5]),
        .R(1'b0));
  FDRE \valid_counter_reg[6] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_9 ),
        .Q(valid_counter_reg[6]),
        .R(1'b0));
  FDRE \valid_counter_reg[7] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[0]_i_1_n_8 ),
        .Q(valid_counter_reg[7]),
        .R(1'b0));
  FDRE \valid_counter_reg[8] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_15 ),
        .Q(valid_counter_reg[8]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \valid_counter_reg[8]_i_1 
       (.CI(\valid_counter_reg[0]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\valid_counter_reg[8]_i_1_n_0 ,\valid_counter_reg[8]_i_1_n_1 ,\valid_counter_reg[8]_i_1_n_2 ,\valid_counter_reg[8]_i_1_n_3 ,\valid_counter_reg[8]_i_1_n_4 ,\valid_counter_reg[8]_i_1_n_5 ,\valid_counter_reg[8]_i_1_n_6 ,\valid_counter_reg[8]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\valid_counter_reg[8]_i_1_n_8 ,\valid_counter_reg[8]_i_1_n_9 ,\valid_counter_reg[8]_i_1_n_10 ,\valid_counter_reg[8]_i_1_n_11 ,\valid_counter_reg[8]_i_1_n_12 ,\valid_counter_reg[8]_i_1_n_13 ,\valid_counter_reg[8]_i_1_n_14 ,\valid_counter_reg[8]_i_1_n_15 }),
        .S(valid_counter_reg[15:8]));
  FDRE \valid_counter_reg[9] 
       (.C(s00_axis_aclk),
        .CE(valid_counter),
        .D(\valid_counter_reg[8]_i_1_n_14 ),
        .Q(valid_counter_reg[9]),
        .R(1'b0));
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
