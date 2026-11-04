// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
// Date        : Wed Nov  4 12:16:06 2026
// Host        : SIM running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim docs/netlist_gate_level.v
// Design      : ntt_core
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module barrett_reduce
   (D,
    P,
    B,
    DOBDO,
    Q);
  output [11:0]D;
  input [23:0]P;
  input [11:0]B;
  input [11:0]DOBDO;
  input [0:0]Q;

  wire [12:0]A;
  wire [11:0]B;
  wire [11:0]D;
  wire [11:0]DOBDO;
  wire [23:0]P;
  wire [0:0]Q;
  wire [11:1]r_reduced0;
  wire r_reduced0_carry__0_i_1_n_0;
  wire r_reduced0_carry__0_i_2_n_0;
  wire r_reduced0_carry__0_i_3_n_0;
  wire r_reduced0_carry__0_n_0;
  wire r_reduced0_carry__0_n_1;
  wire r_reduced0_carry__0_n_2;
  wire r_reduced0_carry__0_n_3;
  wire r_reduced0_carry__1_i_1_n_0;
  wire r_reduced0_carry__1_n_2;
  wire r_reduced0_carry__1_n_3;
  wire r_reduced0_carry_i_1_n_0;
  wire r_reduced0_carry_i_2_n_0;
  wire r_reduced0_carry_i_3_n_0;
  wire r_reduced0_carry_i_4_n_0;
  wire r_reduced0_carry_n_0;
  wire r_reduced0_carry_n_1;
  wire r_reduced0_carry_n_2;
  wire r_reduced0_carry_n_3;
  wire r_reduced2_n_100;
  wire r_reduced2_n_101;
  wire r_reduced2_n_102;
  wire r_reduced2_n_103;
  wire r_reduced2_n_104;
  wire r_reduced2_n_105;
  wire r_reduced2_n_81;
  wire r_reduced2_n_82;
  wire r_reduced2_n_83;
  wire r_reduced2_n_84;
  wire r_reduced2_n_85;
  wire r_reduced2_n_86;
  wire r_reduced2_n_87;
  wire r_reduced2_n_88;
  wire r_reduced2_n_89;
  wire r_reduced2_n_90;
  wire r_reduced2_n_91;
  wire r_reduced2_n_92;
  wire r_reduced2_n_93;
  wire r_reduced2_n_94;
  wire r_reduced2_n_95;
  wire r_reduced2_n_96;
  wire r_reduced2_n_97;
  wire r_reduced2_n_98;
  wire r_reduced2_n_99;
  wire r_reduced3_n_100;
  wire r_reduced3_n_101;
  wire r_reduced3_n_102;
  wire r_reduced3_n_103;
  wire r_reduced3_n_104;
  wire r_reduced3_n_105;
  wire r_reduced3_n_81;
  wire r_reduced3_n_82;
  wire r_reduced3_n_83;
  wire r_reduced3_n_84;
  wire r_reduced3_n_85;
  wire r_reduced3_n_86;
  wire r_reduced3_n_87;
  wire r_reduced3_n_88;
  wire r_reduced3_n_89;
  wire r_reduced3_n_90;
  wire r_reduced3_n_91;
  wire r_reduced3_n_92;
  wire r_reduced3_n_93;
  wire r_reduced3_n_94;
  wire r_reduced3_n_95;
  wire r_reduced3_n_96;
  wire r_reduced3_n_97;
  wire r_reduced3_n_98;
  wire r_reduced3_n_99;
  wire r_reduced4_n_100;
  wire r_reduced4_n_101;
  wire r_reduced4_n_102;
  wire r_reduced4_n_103;
  wire r_reduced4_n_104;
  wire r_reduced4_n_105;
  wire r_reduced4_n_82;
  wire r_reduced4_n_83;
  wire r_reduced4_n_84;
  wire r_reduced4_n_85;
  wire r_reduced4_n_86;
  wire r_reduced4_n_87;
  wire r_reduced4_n_88;
  wire r_reduced4_n_89;
  wire r_reduced4_n_90;
  wire r_reduced4_n_91;
  wire r_reduced4_n_92;
  wire r_reduced4_n_93;
  wire r_reduced4_n_94;
  wire r_reduced4_n_95;
  wire r_reduced4_n_96;
  wire r_reduced4_n_97;
  wire r_reduced4_n_98;
  wire r_reduced4_n_99;
  wire \result[11]_i_2_n_0 ;
  wire \result[11]_i_3_n_0 ;
  wire \result[11]_i_4_n_0 ;
  wire \result[11]_i_5_n_0 ;
  wire \result[11]_i_6_n_0 ;
  wire \result[11]_i_7_n_0 ;
  wire [3:2]NLW_r_reduced0_carry__1_CO_UNCONNECTED;
  wire [3:3]NLW_r_reduced0_carry__1_O_UNCONNECTED;
  wire NLW_r_reduced2_CARRYCASCOUT_UNCONNECTED;
  wire NLW_r_reduced2_MULTSIGNOUT_UNCONNECTED;
  wire NLW_r_reduced2_OVERFLOW_UNCONNECTED;
  wire NLW_r_reduced2_PATTERNBDETECT_UNCONNECTED;
  wire NLW_r_reduced2_PATTERNDETECT_UNCONNECTED;
  wire NLW_r_reduced2_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_r_reduced2_ACOUT_UNCONNECTED;
  wire [17:0]NLW_r_reduced2_BCOUT_UNCONNECTED;
  wire [3:0]NLW_r_reduced2_CARRYOUT_UNCONNECTED;
  wire [47:25]NLW_r_reduced2_P_UNCONNECTED;
  wire [47:0]NLW_r_reduced2_PCOUT_UNCONNECTED;
  wire NLW_r_reduced3_CARRYCASCOUT_UNCONNECTED;
  wire NLW_r_reduced3_MULTSIGNOUT_UNCONNECTED;
  wire NLW_r_reduced3_OVERFLOW_UNCONNECTED;
  wire NLW_r_reduced3_PATTERNBDETECT_UNCONNECTED;
  wire NLW_r_reduced3_PATTERNDETECT_UNCONNECTED;
  wire NLW_r_reduced3_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_r_reduced3_ACOUT_UNCONNECTED;
  wire [17:0]NLW_r_reduced3_BCOUT_UNCONNECTED;
  wire [3:0]NLW_r_reduced3_CARRYOUT_UNCONNECTED;
  wire [47:25]NLW_r_reduced3_P_UNCONNECTED;
  wire [47:0]NLW_r_reduced3_PCOUT_UNCONNECTED;
  wire NLW_r_reduced4_CARRYCASCOUT_UNCONNECTED;
  wire NLW_r_reduced4_MULTSIGNOUT_UNCONNECTED;
  wire NLW_r_reduced4_OVERFLOW_UNCONNECTED;
  wire NLW_r_reduced4_PATTERNBDETECT_UNCONNECTED;
  wire NLW_r_reduced4_PATTERNDETECT_UNCONNECTED;
  wire NLW_r_reduced4_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_r_reduced4_ACOUT_UNCONNECTED;
  wire [17:0]NLW_r_reduced4_BCOUT_UNCONNECTED;
  wire [3:0]NLW_r_reduced4_CARRYOUT_UNCONNECTED;
  wire [47:37]NLW_r_reduced4_P_UNCONNECTED;
  wire [47:0]NLW_r_reduced4_PCOUT_UNCONNECTED;

  CARRY4 r_reduced0_carry
       (.CI(1'b0),
        .CO({r_reduced0_carry_n_0,r_reduced0_carry_n_1,r_reduced0_carry_n_2,r_reduced0_carry_n_3}),
        .CYINIT(r_reduced2_n_105),
        .DI({r_reduced2_n_101,r_reduced2_n_102,r_reduced2_n_103,r_reduced2_n_104}),
        .O(r_reduced0[4:1]),
        .S({r_reduced0_carry_i_1_n_0,r_reduced0_carry_i_2_n_0,r_reduced0_carry_i_3_n_0,r_reduced0_carry_i_4_n_0}));
  CARRY4 r_reduced0_carry__0
       (.CI(r_reduced0_carry_n_0),
        .CO({r_reduced0_carry__0_n_0,r_reduced0_carry__0_n_1,r_reduced0_carry__0_n_2,r_reduced0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,r_reduced2_n_98,r_reduced2_n_99,r_reduced2_n_100}),
        .O(r_reduced0[8:5]),
        .S({r_reduced2_n_97,r_reduced0_carry__0_i_1_n_0,r_reduced0_carry__0_i_2_n_0,r_reduced0_carry__0_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry__0_i_1
       (.I0(r_reduced2_n_98),
        .O(r_reduced0_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry__0_i_2
       (.I0(r_reduced2_n_99),
        .O(r_reduced0_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry__0_i_3
       (.I0(r_reduced2_n_100),
        .O(r_reduced0_carry__0_i_3_n_0));
  CARRY4 r_reduced0_carry__1
       (.CI(r_reduced0_carry__0_n_0),
        .CO({NLW_r_reduced0_carry__1_CO_UNCONNECTED[3:2],r_reduced0_carry__1_n_2,r_reduced0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,r_reduced2_n_96}),
        .O({NLW_r_reduced0_carry__1_O_UNCONNECTED[3],r_reduced0[11:9]}),
        .S({1'b0,r_reduced2_n_94,r_reduced2_n_95,r_reduced0_carry__1_i_1_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry__1_i_1
       (.I0(r_reduced2_n_96),
        .O(r_reduced0_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry_i_1
       (.I0(r_reduced2_n_101),
        .O(r_reduced0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry_i_2
       (.I0(r_reduced2_n_102),
        .O(r_reduced0_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry_i_3
       (.I0(r_reduced2_n_103),
        .O(r_reduced0_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    r_reduced0_carry_i_4
       (.I0(r_reduced2_n_104),
        .O(r_reduced0_carry_i_4_n_0));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    r_reduced2
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,DOBDO}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_r_reduced2_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b1}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_r_reduced2_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,r_reduced3_n_82,r_reduced3_n_83,r_reduced3_n_84,r_reduced3_n_85,r_reduced3_n_86,r_reduced3_n_87,r_reduced3_n_88,r_reduced3_n_89,r_reduced3_n_90,r_reduced3_n_91,r_reduced3_n_92,r_reduced3_n_93,r_reduced3_n_94,r_reduced3_n_95,r_reduced3_n_96,r_reduced3_n_97,r_reduced3_n_98,r_reduced3_n_99,r_reduced3_n_100,r_reduced3_n_101,r_reduced3_n_102,r_reduced3_n_103,r_reduced3_n_104,r_reduced3_n_105}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_r_reduced2_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b1),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_r_reduced2_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_r_reduced2_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_r_reduced2_OVERFLOW_UNCONNECTED),
        .P({NLW_r_reduced2_P_UNCONNECTED[47:25],r_reduced2_n_81,r_reduced2_n_82,r_reduced2_n_83,r_reduced2_n_84,r_reduced2_n_85,r_reduced2_n_86,r_reduced2_n_87,r_reduced2_n_88,r_reduced2_n_89,r_reduced2_n_90,r_reduced2_n_91,r_reduced2_n_92,r_reduced2_n_93,r_reduced2_n_94,r_reduced2_n_95,r_reduced2_n_96,r_reduced2_n_97,r_reduced2_n_98,r_reduced2_n_99,r_reduced2_n_100,r_reduced2_n_101,r_reduced2_n_102,r_reduced2_n_103,r_reduced2_n_104,r_reduced2_n_105}),
        .PATTERNBDETECT(NLW_r_reduced2_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_r_reduced2_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_r_reduced2_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_r_reduced2_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    r_reduced3
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_r_reduced3_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_r_reduced3_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_r_reduced3_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_r_reduced3_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_r_reduced3_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_r_reduced3_OVERFLOW_UNCONNECTED),
        .P({NLW_r_reduced3_P_UNCONNECTED[47:25],r_reduced3_n_81,r_reduced3_n_82,r_reduced3_n_83,r_reduced3_n_84,r_reduced3_n_85,r_reduced3_n_86,r_reduced3_n_87,r_reduced3_n_88,r_reduced3_n_89,r_reduced3_n_90,r_reduced3_n_91,r_reduced3_n_92,r_reduced3_n_93,r_reduced3_n_94,r_reduced3_n_95,r_reduced3_n_96,r_reduced3_n_97,r_reduced3_n_98,r_reduced3_n_99,r_reduced3_n_100,r_reduced3_n_101,r_reduced3_n_102,r_reduced3_n_103,r_reduced3_n_104,r_reduced3_n_105}),
        .PATTERNBDETECT(NLW_r_reduced3_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_r_reduced3_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_r_reduced3_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_r_reduced3_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    r_reduced4
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,P}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_r_reduced4_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_r_reduced4_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_r_reduced4_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_r_reduced4_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_r_reduced4_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_r_reduced4_OVERFLOW_UNCONNECTED),
        .P({NLW_r_reduced4_P_UNCONNECTED[47:37],A,r_reduced4_n_82,r_reduced4_n_83,r_reduced4_n_84,r_reduced4_n_85,r_reduced4_n_86,r_reduced4_n_87,r_reduced4_n_88,r_reduced4_n_89,r_reduced4_n_90,r_reduced4_n_91,r_reduced4_n_92,r_reduced4_n_93,r_reduced4_n_94,r_reduced4_n_95,r_reduced4_n_96,r_reduced4_n_97,r_reduced4_n_98,r_reduced4_n_99,r_reduced4_n_100,r_reduced4_n_101,r_reduced4_n_102,r_reduced4_n_103,r_reduced4_n_104,r_reduced4_n_105}),
        .PATTERNBDETECT(NLW_r_reduced4_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_r_reduced4_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_r_reduced4_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_r_reduced4_UNDERFLOW_UNCONNECTED));
  LUT4 #(
    .INIT(16'h02A8)) 
    \result[0]_i_1 
       (.I0(Q),
        .I1(\result[11]_i_3_n_0 ),
        .I2(\result[11]_i_2_n_0 ),
        .I3(r_reduced2_n_105),
        .O(D[0]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[10]_i_1 
       (.I0(Q),
        .I1(r_reduced0[10]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_95),
        .O(D[10]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[11]_i_1 
       (.I0(Q),
        .I1(r_reduced0[11]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_94),
        .O(D[11]));
  LUT6 #(
    .INIT(64'hFF8A000000000000)) 
    \result[11]_i_2 
       (.I0(r_reduced2_n_97),
        .I1(\result[11]_i_4_n_0 ),
        .I2(\result[11]_i_5_n_0 ),
        .I3(r_reduced2_n_96),
        .I4(r_reduced2_n_94),
        .I5(r_reduced2_n_95),
        .O(\result[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \result[11]_i_3 
       (.I0(\result[11]_i_6_n_0 ),
        .I1(\result[11]_i_7_n_0 ),
        .I2(r_reduced2_n_85),
        .I3(r_reduced2_n_87),
        .I4(r_reduced2_n_91),
        .O(\result[11]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \result[11]_i_4 
       (.I0(r_reduced2_n_99),
        .I1(r_reduced2_n_98),
        .I2(r_reduced2_n_105),
        .I3(r_reduced2_n_100),
        .O(\result[11]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \result[11]_i_5 
       (.I0(r_reduced2_n_104),
        .I1(r_reduced2_n_101),
        .I2(r_reduced2_n_103),
        .I3(r_reduced2_n_102),
        .O(\result[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \result[11]_i_6 
       (.I0(r_reduced2_n_82),
        .I1(r_reduced2_n_81),
        .I2(r_reduced2_n_84),
        .I3(r_reduced2_n_83),
        .I4(r_reduced2_n_92),
        .I5(r_reduced2_n_90),
        .O(\result[11]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \result[11]_i_7 
       (.I0(r_reduced2_n_88),
        .I1(r_reduced2_n_89),
        .I2(r_reduced2_n_93),
        .I3(r_reduced2_n_86),
        .O(\result[11]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[1]_i_1 
       (.I0(Q),
        .I1(r_reduced0[1]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_104),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[2]_i_1 
       (.I0(Q),
        .I1(r_reduced0[2]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_103),
        .O(D[2]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[3]_i_1 
       (.I0(Q),
        .I1(r_reduced0[3]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_102),
        .O(D[3]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[4]_i_1 
       (.I0(Q),
        .I1(r_reduced0[4]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_101),
        .O(D[4]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[5]_i_1 
       (.I0(Q),
        .I1(r_reduced0[5]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_100),
        .O(D[5]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[6]_i_1 
       (.I0(Q),
        .I1(r_reduced0[6]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_99),
        .O(D[6]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[7]_i_1 
       (.I0(Q),
        .I1(r_reduced0[7]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_98),
        .O(D[7]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[8]_i_1 
       (.I0(Q),
        .I1(r_reduced0[8]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_97),
        .O(D[8]));
  LUT5 #(
    .INIT(32'h888A8880)) 
    \result[9]_i_1 
       (.I0(Q),
        .I1(r_reduced0[9]),
        .I2(\result[11]_i_2_n_0 ),
        .I3(\result[11]_i_3_n_0 ),
        .I4(r_reduced2_n_96),
        .O(D[9]));
endmodule

module butterfly
   (bfly_valid_out,
    O,
    \a_pipe_reg[7]_0 ,
    \a_pipe_reg[11]_0 ,
    DIADI,
    DIBDI,
    CO,
    B,
    DOBDO,
    rst,
    Q,
    clk,
    S,
    mem_reg,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    load_data,
    read_data);
  output bfly_valid_out;
  output [3:0]O;
  output [3:0]\a_pipe_reg[7]_0 ;
  output [3:0]\a_pipe_reg[11]_0 ;
  output [10:0]DIADI;
  output [11:0]DIBDI;
  output [0:0]CO;
  input [11:0]B;
  input [11:0]DOBDO;
  input rst;
  input [0:0]Q;
  input clk;
  input [3:0]S;
  input [2:0]mem_reg;
  input [0:0]mem_reg_0;
  input mem_reg_1;
  input mem_reg_2;
  input [10:0]load_data;
  input [11:0]read_data;

  wire [11:0]B;
  wire [0:0]CO;
  wire [10:0]DIADI;
  wire [11:0]DIBDI;
  wire [11:0]DOBDO;
  wire [3:0]O;
  wire [0:0]Q;
  wire [3:0]S;
  wire [11:0]a_pipe;
  wire [3:0]\a_pipe_reg[11]_0 ;
  wire [3:0]\a_pipe_reg[7]_0 ;
  wire [10:0]b;
  wire bfly_valid_out;
  wire clk;
  wire [10:0]load_data;
  wire [2:0]mem_reg;
  wire [0:0]mem_reg_0;
  wire mem_reg_1;
  wire mem_reg_2;
  wire [1:1]p_0_in;
  wire [11:0]read_data;
  wire rst;
  wire u_mod_add_n_11;
  wire u_mod_add_n_12;
  wire u_mod_add_n_13;
  wire u_mod_add_n_14;
  wire u_mod_add_n_15;
  wire u_mod_add_n_16;
  wire u_mod_add_n_17;
  wire u_mod_add_n_18;
  wire u_mod_add_n_19;
  wire u_mod_add_n_20;
  wire u_mod_add_n_21;
  wire u_mod_mul_n_1;
  wire u_mod_mul_n_16;
  wire u_mod_mul_n_17;
  wire u_mod_mul_n_18;
  wire u_mod_mul_n_19;
  wire u_mod_mul_n_2;
  wire u_mod_mul_n_20;
  wire u_mod_mul_n_21;
  wire u_mod_mul_n_22;
  wire u_mod_mul_n_23;
  wire u_mod_mul_n_3;
  wire u_mod_mul_n_36;
  wire u_mod_mul_n_38;
  wire u_mod_mul_n_39;
  wire u_mod_mul_n_4;
  wire u_mod_mul_n_40;
  wire u_mod_mul_n_41;
  wire u_mod_mul_n_42;
  wire u_mod_mul_n_43;
  wire u_mod_mul_n_44;
  wire u_mod_mul_n_45;
  wire u_mod_mul_n_46;
  wire u_mod_mul_n_47;
  wire u_mod_mul_n_48;
  wire u_mod_mul_n_62;
  wire u_mod_mul_n_63;
  wire u_mod_mul_n_64;
  wire u_mod_mul_n_65;
  wire u_mod_mul_n_66;
  wire u_mod_mul_n_67;
  wire u_mod_mul_n_68;
  wire u_mod_mul_n_69;
  wire u_mod_sub_n_0;
  wire u_mod_sub_n_1;
  wire u_mod_sub_n_10;
  wire u_mod_sub_n_11;
  wire u_mod_sub_n_12;
  wire u_mod_sub_n_2;
  wire u_mod_sub_n_3;
  wire u_mod_sub_n_4;
  wire u_mod_sub_n_5;
  wire u_mod_sub_n_6;
  wire u_mod_sub_n_7;
  wire u_mod_sub_n_8;
  wire u_mod_sub_n_9;

  FDRE \a_pipe_reg[0] 
       (.C(clk),
        .CE(Q),
        .D(read_data[0]),
        .Q(a_pipe[0]),
        .R(rst));
  FDRE \a_pipe_reg[10] 
       (.C(clk),
        .CE(Q),
        .D(read_data[10]),
        .Q(a_pipe[10]),
        .R(rst));
  FDRE \a_pipe_reg[11] 
       (.C(clk),
        .CE(Q),
        .D(read_data[11]),
        .Q(a_pipe[11]),
        .R(rst));
  FDRE \a_pipe_reg[1] 
       (.C(clk),
        .CE(Q),
        .D(read_data[1]),
        .Q(a_pipe[1]),
        .R(rst));
  FDRE \a_pipe_reg[2] 
       (.C(clk),
        .CE(Q),
        .D(read_data[2]),
        .Q(a_pipe[2]),
        .R(rst));
  FDRE \a_pipe_reg[3] 
       (.C(clk),
        .CE(Q),
        .D(read_data[3]),
        .Q(a_pipe[3]),
        .R(rst));
  FDRE \a_pipe_reg[4] 
       (.C(clk),
        .CE(Q),
        .D(read_data[4]),
        .Q(a_pipe[4]),
        .R(rst));
  FDRE \a_pipe_reg[5] 
       (.C(clk),
        .CE(Q),
        .D(read_data[5]),
        .Q(a_pipe[5]),
        .R(rst));
  FDRE \a_pipe_reg[6] 
       (.C(clk),
        .CE(Q),
        .D(read_data[6]),
        .Q(a_pipe[6]),
        .R(rst));
  FDRE \a_pipe_reg[7] 
       (.C(clk),
        .CE(Q),
        .D(read_data[7]),
        .Q(a_pipe[7]),
        .R(rst));
  FDRE \a_pipe_reg[8] 
       (.C(clk),
        .CE(Q),
        .D(read_data[8]),
        .Q(a_pipe[8]),
        .R(rst));
  FDRE \a_pipe_reg[9] 
       (.C(clk),
        .CE(Q),
        .D(read_data[9]),
        .Q(a_pipe[9]),
        .R(rst));
  mod_add u_mod_add
       (.DIADI(DIADI),
        .O(O),
        .Q(a_pipe[10:0]),
        .S(S),
        .\a_pipe_reg[10] ({u_mod_add_n_19,u_mod_add_n_20,u_mod_add_n_21}),
        .\a_pipe_reg[3] ({u_mod_add_n_11,u_mod_add_n_12,u_mod_add_n_13,u_mod_add_n_14}),
        .\a_pipe_reg[7] ({u_mod_add_n_15,u_mod_add_n_16,u_mod_add_n_17,u_mod_add_n_18}),
        .load_data(load_data),
        .mem_reg(\a_pipe_reg[7]_0 ),
        .mem_reg_0(\a_pipe_reg[11]_0 ),
        .mem_reg_1(mem_reg),
        .mem_reg_2(mem_reg_0),
        .mem_reg_3(mem_reg_1),
        .mem_reg_4(mem_reg_2),
        .result1_carry__0_i_1__0(b));
  mod_mul u_mod_mul
       (.B(B),
        .CO(u_mod_sub_n_0),
        .DI({u_mod_mul_n_16,u_mod_mul_n_17,u_mod_mul_n_18,u_mod_mul_n_19}),
        .DIBDI(DIBDI),
        .DOBDO(DOBDO),
        .O({u_mod_sub_n_9,u_mod_sub_n_10,u_mod_sub_n_11,u_mod_sub_n_12}),
        .Q(Q),
        .S({u_mod_mul_n_1,u_mod_mul_n_2,u_mod_mul_n_3,u_mod_mul_n_4}),
        .\a_pipe_reg[11] (\a_pipe_reg[11]_0 ),
        .\a_pipe_reg[11]_0 (CO),
        .\a_pipe_reg[2] ({u_mod_mul_n_36,p_0_in}),
        .\a_pipe_reg[3] (O),
        .\a_pipe_reg[6] ({u_mod_mul_n_41,u_mod_mul_n_42,u_mod_mul_n_43,u_mod_mul_n_44}),
        .\a_pipe_reg[7] (\a_pipe_reg[7]_0 ),
        .\a_pipe_reg[9] ({u_mod_mul_n_38,u_mod_mul_n_39,u_mod_mul_n_40}),
        .bfly_valid_out(bfly_valid_out),
        .clk(clk),
        .mem_reg(a_pipe),
        .mem_reg_0(mem_reg_2),
        .mem_reg_1({u_mod_sub_n_5,u_mod_sub_n_6,u_mod_sub_n_7,u_mod_sub_n_8}),
        .mem_reg_2({u_mod_sub_n_1,u_mod_sub_n_2,u_mod_sub_n_3,u_mod_sub_n_4}),
        .mem_reg_3({u_mod_add_n_11,u_mod_add_n_12,u_mod_add_n_13,u_mod_add_n_14}),
        .mem_reg_4({u_mod_add_n_15,u_mod_add_n_16,u_mod_add_n_17,u_mod_add_n_18}),
        .mem_reg_5({u_mod_add_n_19,u_mod_add_n_20,u_mod_add_n_21}),
        .\result_reg[10]_0 (b),
        .\result_reg[10]_1 ({u_mod_mul_n_22,u_mod_mul_n_23}),
        .\result_reg[11]_0 ({u_mod_mul_n_20,u_mod_mul_n_21}),
        .\result_reg[11]_1 ({u_mod_mul_n_45,u_mod_mul_n_46,u_mod_mul_n_47,u_mod_mul_n_48}),
        .\result_reg[2]_0 ({u_mod_mul_n_62,u_mod_mul_n_63,u_mod_mul_n_64,u_mod_mul_n_65}),
        .\result_reg[6]_0 ({u_mod_mul_n_66,u_mod_mul_n_67,u_mod_mul_n_68,u_mod_mul_n_69}),
        .rst(rst));
  mod_sub u_mod_sub
       (.CO(u_mod_sub_n_0),
        .DI({u_mod_mul_n_16,u_mod_mul_n_17,u_mod_mul_n_18,u_mod_mul_n_19}),
        .O({u_mod_sub_n_9,u_mod_sub_n_10,u_mod_sub_n_11,u_mod_sub_n_12}),
        .S({u_mod_mul_n_1,u_mod_mul_n_2,u_mod_mul_n_3,u_mod_mul_n_4}),
        .mem_reg({u_mod_mul_n_22,u_mod_mul_n_23}),
        .mem_reg_0({u_mod_mul_n_20,u_mod_mul_n_21}),
        .mem_reg_1({u_mod_mul_n_36,p_0_in,b[1],a_pipe[0]}),
        .mem_reg_2({u_mod_mul_n_62,u_mod_mul_n_63,u_mod_mul_n_64,u_mod_mul_n_65}),
        .mem_reg_3({u_mod_mul_n_41,u_mod_mul_n_42,u_mod_mul_n_43,u_mod_mul_n_44}),
        .mem_reg_4({u_mod_mul_n_66,u_mod_mul_n_67,u_mod_mul_n_68,u_mod_mul_n_69}),
        .mem_reg_5({u_mod_mul_n_38,u_mod_mul_n_39,u_mod_mul_n_40}),
        .mem_reg_6({u_mod_mul_n_45,u_mod_mul_n_46,u_mod_mul_n_47,u_mod_mul_n_48}),
        .\result_reg[1] ({u_mod_sub_n_1,u_mod_sub_n_2,u_mod_sub_n_3,u_mod_sub_n_4}),
        .\result_reg[1]_0 ({u_mod_sub_n_5,u_mod_sub_n_6,u_mod_sub_n_7,u_mod_sub_n_8}));
endmodule

module mod_add
   (DIADI,
    \a_pipe_reg[3] ,
    \a_pipe_reg[7] ,
    \a_pipe_reg[10] ,
    O,
    mem_reg,
    S,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    load_data,
    Q,
    result1_carry__0_i_1__0);
  output [10:0]DIADI;
  output [3:0]\a_pipe_reg[3] ;
  output [3:0]\a_pipe_reg[7] ;
  output [2:0]\a_pipe_reg[10] ;
  input [3:0]O;
  input [3:0]mem_reg;
  input [3:0]S;
  input [3:0]mem_reg_0;
  input [2:0]mem_reg_1;
  input [0:0]mem_reg_2;
  input mem_reg_3;
  input mem_reg_4;
  input [10:0]load_data;
  input [10:0]Q;
  input [10:0]result1_carry__0_i_1__0;

  wire [10:0]DIADI;
  wire [3:0]O;
  wire [10:0]Q;
  wire [3:0]S;
  wire [2:0]\a_pipe_reg[10] ;
  wire [3:0]\a_pipe_reg[3] ;
  wire [3:0]\a_pipe_reg[7] ;
  wire [10:0]load_data;
  wire [3:0]mem_reg;
  wire [3:0]mem_reg_0;
  wire [2:0]mem_reg_1;
  wire [0:0]mem_reg_2;
  wire mem_reg_3;
  wire mem_reg_4;
  wire [11:1]result1;
  wire [10:0]result1_carry__0_i_1__0;
  wire result1_carry__0_n_0;
  wire result1_carry__0_n_1;
  wire result1_carry__0_n_2;
  wire result1_carry__0_n_3;
  wire result1_carry__1_n_2;
  wire result1_carry__1_n_3;
  wire result1_carry_n_0;
  wire result1_carry_n_1;
  wire result1_carry_n_2;
  wire result1_carry_n_3;
  wire [3:2]NLW_result1_carry__1_CO_UNCONNECTED;
  wire [3:3]NLW_result1_carry__1_O_UNCONNECTED;

  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_17
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_3),
        .I2(result1[11]),
        .I3(mem_reg_4),
        .I4(load_data[10]),
        .O(DIADI[10]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_18
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_3),
        .I2(result1[10]),
        .I3(mem_reg_4),
        .I4(load_data[9]),
        .O(DIADI[9]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_19
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_3),
        .I2(result1[9]),
        .I3(mem_reg_4),
        .I4(load_data[8]),
        .O(DIADI[8]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_20
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_3),
        .I2(result1[8]),
        .I3(mem_reg_4),
        .I4(load_data[7]),
        .O(DIADI[7]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_21
       (.I0(mem_reg[3]),
        .I1(mem_reg_3),
        .I2(result1[7]),
        .I3(mem_reg_4),
        .I4(load_data[6]),
        .O(DIADI[6]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_22
       (.I0(mem_reg[2]),
        .I1(mem_reg_3),
        .I2(result1[6]),
        .I3(mem_reg_4),
        .I4(load_data[5]),
        .O(DIADI[5]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_23
       (.I0(mem_reg[1]),
        .I1(mem_reg_3),
        .I2(result1[5]),
        .I3(mem_reg_4),
        .I4(load_data[4]),
        .O(DIADI[4]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_24
       (.I0(mem_reg[0]),
        .I1(mem_reg_3),
        .I2(result1[4]),
        .I3(mem_reg_4),
        .I4(load_data[3]),
        .O(DIADI[3]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_25
       (.I0(O[3]),
        .I1(mem_reg_3),
        .I2(result1[3]),
        .I3(mem_reg_4),
        .I4(load_data[2]),
        .O(DIADI[2]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_26
       (.I0(O[2]),
        .I1(mem_reg_3),
        .I2(result1[2]),
        .I3(mem_reg_4),
        .I4(load_data[1]),
        .O(DIADI[1]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    mem_reg_i_27
       (.I0(O[1]),
        .I1(mem_reg_3),
        .I2(result1[1]),
        .I3(mem_reg_4),
        .I4(load_data[0]),
        .O(DIADI[0]));
  CARRY4 result1_carry
       (.CI(1'b0),
        .CO({result1_carry_n_0,result1_carry_n_1,result1_carry_n_2,result1_carry_n_3}),
        .CYINIT(O[0]),
        .DI({mem_reg[0],O[3:1]}),
        .O(result1[4:1]),
        .S(S));
  CARRY4 result1_carry__0
       (.CI(result1_carry_n_0),
        .CO({result1_carry__0_n_0,result1_carry__0_n_1,result1_carry__0_n_2,result1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,mem_reg[3:1]}),
        .O(result1[8:5]),
        .S({mem_reg_0[0],mem_reg_1}));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry__0_i_6
       (.I0(Q[10]),
        .I1(result1_carry__0_i_1__0[10]),
        .O(\a_pipe_reg[10] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry__0_i_7
       (.I0(Q[9]),
        .I1(result1_carry__0_i_1__0[9]),
        .O(\a_pipe_reg[10] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry__0_i_8
       (.I0(Q[8]),
        .I1(result1_carry__0_i_1__0[8]),
        .O(\a_pipe_reg[10] [0]));
  CARRY4 result1_carry__1
       (.CI(result1_carry__0_n_0),
        .CO({NLW_result1_carry__1_CO_UNCONNECTED[3:2],result1_carry__1_n_2,result1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,mem_reg_0[1]}),
        .O({NLW_result1_carry__1_O_UNCONNECTED[3],result1[11:9]}),
        .S({1'b0,mem_reg_0[3:2],mem_reg_2}));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_10
       (.I0(Q[0]),
        .I1(result1_carry__0_i_1__0[0]),
        .O(\a_pipe_reg[3] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_11
       (.I0(Q[7]),
        .I1(result1_carry__0_i_1__0[7]),
        .O(\a_pipe_reg[7] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_12
       (.I0(Q[6]),
        .I1(result1_carry__0_i_1__0[6]),
        .O(\a_pipe_reg[7] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_13
       (.I0(Q[5]),
        .I1(result1_carry__0_i_1__0[5]),
        .O(\a_pipe_reg[7] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_14
       (.I0(Q[4]),
        .I1(result1_carry__0_i_1__0[4]),
        .O(\a_pipe_reg[7] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_7
       (.I0(Q[3]),
        .I1(result1_carry__0_i_1__0[3]),
        .O(\a_pipe_reg[3] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_8
       (.I0(Q[2]),
        .I1(result1_carry__0_i_1__0[2]),
        .O(\a_pipe_reg[3] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_9
       (.I0(Q[1]),
        .I1(result1_carry__0_i_1__0[1]),
        .O(\a_pipe_reg[3] [1]));
endmodule

module mod_mul
   (bfly_valid_out,
    S,
    \result_reg[10]_0 ,
    DI,
    \result_reg[11]_0 ,
    \result_reg[10]_1 ,
    DIBDI,
    \a_pipe_reg[2] ,
    \a_pipe_reg[9] ,
    \a_pipe_reg[6] ,
    \result_reg[11]_1 ,
    \a_pipe_reg[3] ,
    \a_pipe_reg[7] ,
    \a_pipe_reg[11] ,
    \a_pipe_reg[11]_0 ,
    \result_reg[2]_0 ,
    \result_reg[6]_0 ,
    B,
    DOBDO,
    rst,
    Q,
    clk,
    mem_reg,
    mem_reg_0,
    O,
    CO,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5);
  output bfly_valid_out;
  output [3:0]S;
  output [10:0]\result_reg[10]_0 ;
  output [3:0]DI;
  output [1:0]\result_reg[11]_0 ;
  output [1:0]\result_reg[10]_1 ;
  output [11:0]DIBDI;
  output [1:0]\a_pipe_reg[2] ;
  output [2:0]\a_pipe_reg[9] ;
  output [3:0]\a_pipe_reg[6] ;
  output [3:0]\result_reg[11]_1 ;
  output [3:0]\a_pipe_reg[3] ;
  output [3:0]\a_pipe_reg[7] ;
  output [3:0]\a_pipe_reg[11] ;
  output [0:0]\a_pipe_reg[11]_0 ;
  output [3:0]\result_reg[2]_0 ;
  output [3:0]\result_reg[6]_0 ;
  input [11:0]B;
  input [11:0]DOBDO;
  input rst;
  input [0:0]Q;
  input clk;
  input [11:0]mem_reg;
  input mem_reg_0;
  input [3:0]O;
  input [0:0]CO;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [3:0]mem_reg_3;
  input [3:0]mem_reg_4;
  input [2:0]mem_reg_5;

  wire [11:0]B;
  wire [0:0]CO;
  wire [3:0]DI;
  wire [11:0]DIBDI;
  wire [11:0]DOBDO;
  wire [3:0]O;
  wire [0:0]Q;
  wire [3:0]S;
  wire [3:0]\a_pipe_reg[11] ;
  wire [0:0]\a_pipe_reg[11]_0 ;
  wire [1:0]\a_pipe_reg[2] ;
  wire [3:0]\a_pipe_reg[3] ;
  wire [3:0]\a_pipe_reg[6] ;
  wire [3:0]\a_pipe_reg[7] ;
  wire [2:0]\a_pipe_reg[9] ;
  wire [11:11]b;
  wire bfly_valid_out;
  wire clk;
  wire [11:0]mem_reg;
  wire mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [3:0]mem_reg_2;
  wire [3:0]mem_reg_3;
  wire [3:0]mem_reg_4;
  wire [2:0]mem_reg_5;
  wire mem_reg_i_49_n_1;
  wire mem_reg_i_49_n_2;
  wire mem_reg_i_49_n_3;
  wire mem_reg_i_50_n_0;
  wire mem_reg_i_50_n_1;
  wire mem_reg_i_50_n_2;
  wire mem_reg_i_50_n_3;
  wire mem_reg_i_51_n_0;
  wire mem_reg_i_51_n_1;
  wire mem_reg_i_51_n_2;
  wire mem_reg_i_51_n_3;
  wire mem_reg_i_56_n_0;
  wire mem_reg_i_57_n_0;
  wire mem_reg_i_58_n_0;
  wire mem_reg_i_59_n_0;
  wire mem_reg_i_60_n_0;
  wire mem_reg_i_61_n_0;
  wire mem_reg_i_62_n_0;
  wire mem_reg_i_63_n_0;
  wire mem_reg_i_64_n_0;
  wire mem_reg_i_65_n_0;
  wire mem_reg_i_66_n_0;
  wire mem_reg_i_67_n_0;
  wire [23:0]prod_comb__0;
  wire [11:0]result10_in;
  wire result1_carry__0_i_1__0_n_0;
  wire result1_carry__0_i_1__0_n_1;
  wire result1_carry__0_i_1__0_n_2;
  wire result1_carry__0_i_1__0_n_3;
  wire result1_carry__0_i_5__0_n_0;
  wire result1_carry_i_1__0_n_0;
  wire result1_carry_i_1__0_n_1;
  wire result1_carry_i_1__0_n_2;
  wire result1_carry_i_1__0_n_3;
  wire result1_carry_i_2__0_n_0;
  wire result1_carry_i_2__0_n_1;
  wire result1_carry_i_2__0_n_2;
  wire result1_carry_i_2__0_n_3;
  wire [10:0]\result_reg[10]_0 ;
  wire [1:0]\result_reg[10]_1 ;
  wire [1:0]\result_reg[11]_0 ;
  wire [3:0]\result_reg[11]_1 ;
  wire [3:0]\result_reg[2]_0 ;
  wire [3:0]\result_reg[6]_0 ;
  wire rst;
  wire u_barrett_n_0;
  wire u_barrett_n_1;
  wire u_barrett_n_10;
  wire u_barrett_n_11;
  wire u_barrett_n_2;
  wire u_barrett_n_3;
  wire u_barrett_n_4;
  wire u_barrett_n_5;
  wire u_barrett_n_6;
  wire u_barrett_n_7;
  wire u_barrett_n_8;
  wire u_barrett_n_9;
  wire [3:3]NLW_mem_reg_i_49_CO_UNCONNECTED;
  wire [3:1]NLW_mem_reg_i_55_CO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_i_55_O_UNCONNECTED;
  wire NLW_prod_comb_CARRYCASCOUT_UNCONNECTED;
  wire NLW_prod_comb_MULTSIGNOUT_UNCONNECTED;
  wire NLW_prod_comb_OVERFLOW_UNCONNECTED;
  wire NLW_prod_comb_PATTERNBDETECT_UNCONNECTED;
  wire NLW_prod_comb_PATTERNDETECT_UNCONNECTED;
  wire NLW_prod_comb_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_prod_comb_ACOUT_UNCONNECTED;
  wire [17:0]NLW_prod_comb_BCOUT_UNCONNECTED;
  wire [3:0]NLW_prod_comb_CARRYOUT_UNCONNECTED;
  wire [47:24]NLW_prod_comb_P_UNCONNECTED;
  wire [47:0]NLW_prod_comb_PCOUT_UNCONNECTED;

  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_29
       (.I0(mem_reg_0),
        .I1(O[3]),
        .I2(CO),
        .I3(result10_in[11]),
        .O(DIBDI[11]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_30
       (.I0(mem_reg_0),
        .I1(O[2]),
        .I2(CO),
        .I3(result10_in[10]),
        .O(DIBDI[10]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_31
       (.I0(mem_reg_0),
        .I1(O[1]),
        .I2(CO),
        .I3(result10_in[9]),
        .O(DIBDI[9]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_32
       (.I0(mem_reg_0),
        .I1(O[0]),
        .I2(CO),
        .I3(result10_in[8]),
        .O(DIBDI[8]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_33
       (.I0(mem_reg_0),
        .I1(mem_reg_1[3]),
        .I2(CO),
        .I3(result10_in[7]),
        .O(DIBDI[7]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_34
       (.I0(mem_reg_0),
        .I1(mem_reg_1[2]),
        .I2(CO),
        .I3(result10_in[6]),
        .O(DIBDI[6]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_35
       (.I0(mem_reg_0),
        .I1(mem_reg_1[1]),
        .I2(CO),
        .I3(result10_in[5]),
        .O(DIBDI[5]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_36
       (.I0(mem_reg_0),
        .I1(mem_reg_1[0]),
        .I2(CO),
        .I3(result10_in[4]),
        .O(DIBDI[4]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_37
       (.I0(mem_reg_0),
        .I1(mem_reg_2[3]),
        .I2(CO),
        .I3(result10_in[3]),
        .O(DIBDI[3]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_38
       (.I0(mem_reg_0),
        .I1(mem_reg_2[2]),
        .I2(CO),
        .I3(result10_in[2]),
        .O(DIBDI[2]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_39
       (.I0(mem_reg_0),
        .I1(mem_reg_2[1]),
        .I2(CO),
        .I3(result10_in[1]),
        .O(DIBDI[1]));
  LUT4 #(
    .INIT(16'hA808)) 
    mem_reg_i_40
       (.I0(mem_reg_0),
        .I1(mem_reg_2[0]),
        .I2(CO),
        .I3(result10_in[0]),
        .O(DIBDI[0]));
  CARRY4 mem_reg_i_49
       (.CI(mem_reg_i_50_n_0),
        .CO({NLW_mem_reg_i_49_CO_UNCONNECTED[3],mem_reg_i_49_n_1,mem_reg_i_49_n_2,mem_reg_i_49_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,mem_reg[10:8]}),
        .O(result10_in[11:8]),
        .S({mem_reg_i_56_n_0,mem_reg_i_57_n_0,mem_reg_i_58_n_0,mem_reg_i_59_n_0}));
  CARRY4 mem_reg_i_50
       (.CI(mem_reg_i_51_n_0),
        .CO({mem_reg_i_50_n_0,mem_reg_i_50_n_1,mem_reg_i_50_n_2,mem_reg_i_50_n_3}),
        .CYINIT(1'b0),
        .DI(mem_reg[7:4]),
        .O(result10_in[7:4]),
        .S({mem_reg_i_60_n_0,mem_reg_i_61_n_0,mem_reg_i_62_n_0,mem_reg_i_63_n_0}));
  CARRY4 mem_reg_i_51
       (.CI(1'b0),
        .CO({mem_reg_i_51_n_0,mem_reg_i_51_n_1,mem_reg_i_51_n_2,mem_reg_i_51_n_3}),
        .CYINIT(1'b1),
        .DI(mem_reg[3:0]),
        .O(result10_in[3:0]),
        .S({mem_reg_i_64_n_0,mem_reg_i_65_n_0,mem_reg_i_66_n_0,mem_reg_i_67_n_0}));
  CARRY4 mem_reg_i_55
       (.CI(result1_carry__0_i_1__0_n_0),
        .CO({NLW_mem_reg_i_55_CO_UNCONNECTED[3:1],\a_pipe_reg[11]_0 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_mem_reg_i_55_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_56
       (.I0(b),
        .I1(mem_reg[11]),
        .O(mem_reg_i_56_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_57
       (.I0(\result_reg[10]_0 [10]),
        .I1(mem_reg[10]),
        .O(mem_reg_i_57_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_58
       (.I0(\result_reg[10]_0 [9]),
        .I1(mem_reg[9]),
        .O(mem_reg_i_58_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_59
       (.I0(\result_reg[10]_0 [8]),
        .I1(mem_reg[8]),
        .O(mem_reg_i_59_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_60
       (.I0(\result_reg[10]_0 [7]),
        .I1(mem_reg[7]),
        .O(mem_reg_i_60_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_61
       (.I0(\result_reg[10]_0 [6]),
        .I1(mem_reg[6]),
        .O(mem_reg_i_61_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_62
       (.I0(\result_reg[10]_0 [5]),
        .I1(mem_reg[5]),
        .O(mem_reg_i_62_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_63
       (.I0(\result_reg[10]_0 [4]),
        .I1(mem_reg[4]),
        .O(mem_reg_i_63_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_64
       (.I0(\result_reg[10]_0 [3]),
        .I1(mem_reg[3]),
        .O(mem_reg_i_64_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_65
       (.I0(\result_reg[10]_0 [2]),
        .I1(mem_reg[2]),
        .O(mem_reg_i_65_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_66
       (.I0(\result_reg[10]_0 [1]),
        .I1(mem_reg[1]),
        .O(mem_reg_i_66_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mem_reg_i_67
       (.I0(\result_reg[10]_0 [0]),
        .I1(mem_reg[0]),
        .O(mem_reg_i_67_n_0));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    prod_comb
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,DOBDO}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_prod_comb_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_prod_comb_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_prod_comb_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_prod_comb_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_prod_comb_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_prod_comb_OVERFLOW_UNCONNECTED),
        .P({NLW_prod_comb_P_UNCONNECTED[47:24],prod_comb__0}),
        .PATTERNBDETECT(NLW_prod_comb_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_prod_comb_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_prod_comb_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_prod_comb_UNDERFLOW_UNCONNECTED));
  LUT2 #(
    .INIT(4'h2)) 
    result1_carry__0_i_1
       (.I0(mem_reg[6]),
        .I1(\result_reg[10]_0 [6]),
        .O(\a_pipe_reg[6] [3]));
  CARRY4 result1_carry__0_i_1__0
       (.CI(result1_carry_i_2__0_n_0),
        .CO({result1_carry__0_i_1__0_n_0,result1_carry__0_i_1__0_n_1,result1_carry__0_i_1__0_n_2,result1_carry__0_i_1__0_n_3}),
        .CYINIT(1'b0),
        .DI(mem_reg[11:8]),
        .O(\a_pipe_reg[11] ),
        .S({result1_carry__0_i_5__0_n_0,mem_reg_5}));
  LUT2 #(
    .INIT(4'h2)) 
    result1_carry__0_i_2__0
       (.I0(mem_reg[5]),
        .I1(\result_reg[10]_0 [5]),
        .O(\a_pipe_reg[6] [2]));
  LUT2 #(
    .INIT(4'h2)) 
    result1_carry__0_i_3__0
       (.I0(mem_reg[4]),
        .I1(\result_reg[10]_0 [4]),
        .O(\a_pipe_reg[6] [1]));
  LUT2 #(
    .INIT(4'h2)) 
    result1_carry__0_i_4__0
       (.I0(mem_reg[3]),
        .I1(\result_reg[10]_0 [3]),
        .O(\a_pipe_reg[6] [0]));
  LUT4 #(
    .INIT(16'hB44B)) 
    result1_carry__0_i_5
       (.I0(\result_reg[10]_0 [6]),
        .I1(mem_reg[6]),
        .I2(mem_reg[7]),
        .I3(\result_reg[10]_0 [7]),
        .O(\result_reg[6]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry__0_i_5__0
       (.I0(mem_reg[11]),
        .I1(b),
        .O(result1_carry__0_i_5__0_n_0));
  LUT4 #(
    .INIT(16'hB44B)) 
    result1_carry__0_i_6
       (.I0(\result_reg[10]_0 [5]),
        .I1(mem_reg[5]),
        .I2(mem_reg[6]),
        .I3(\result_reg[10]_0 [6]),
        .O(\result_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'hB44B)) 
    result1_carry__0_i_7
       (.I0(\result_reg[10]_0 [4]),
        .I1(mem_reg[4]),
        .I2(mem_reg[5]),
        .I3(\result_reg[10]_0 [5]),
        .O(\result_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'hB44B)) 
    result1_carry__0_i_8
       (.I0(\result_reg[10]_0 [3]),
        .I1(mem_reg[3]),
        .I2(mem_reg[4]),
        .I3(\result_reg[10]_0 [4]),
        .O(\result_reg[6]_0 [0]));
  LUT2 #(
    .INIT(4'h2)) 
    result1_carry__1_i_1__0
       (.I0(mem_reg[9]),
        .I1(\result_reg[10]_0 [9]),
        .O(\a_pipe_reg[9] [2]));
  LUT2 #(
    .INIT(4'hB)) 
    result1_carry__1_i_2
       (.I0(mem_reg[8]),
        .I1(\result_reg[10]_0 [8]),
        .O(\a_pipe_reg[9] [1]));
  LUT2 #(
    .INIT(4'h2)) 
    result1_carry__1_i_3
       (.I0(mem_reg[7]),
        .I1(\result_reg[10]_0 [7]),
        .O(\a_pipe_reg[9] [0]));
  LUT4 #(
    .INIT(16'h9969)) 
    result1_carry__1_i_4
       (.I0(b),
        .I1(mem_reg[11]),
        .I2(\result_reg[10]_0 [10]),
        .I3(mem_reg[10]),
        .O(\result_reg[11]_1 [3]));
  LUT4 #(
    .INIT(16'h6966)) 
    result1_carry__1_i_5
       (.I0(mem_reg[10]),
        .I1(\result_reg[10]_0 [10]),
        .I2(\result_reg[10]_0 [9]),
        .I3(mem_reg[9]),
        .O(\result_reg[11]_1 [2]));
  LUT4 #(
    .INIT(16'h2DD2)) 
    result1_carry__1_i_6
       (.I0(\result_reg[10]_0 [8]),
        .I1(mem_reg[8]),
        .I2(mem_reg[9]),
        .I3(\result_reg[10]_0 [9]),
        .O(\result_reg[11]_1 [1]));
  LUT4 #(
    .INIT(16'h6966)) 
    result1_carry__1_i_7
       (.I0(mem_reg[8]),
        .I1(\result_reg[10]_0 [8]),
        .I2(\result_reg[10]_0 [7]),
        .I3(mem_reg[7]),
        .O(\result_reg[11]_1 [0]));
  LUT2 #(
    .INIT(4'h2)) 
    result1_carry_i_1
       (.I0(mem_reg[2]),
        .I1(\result_reg[10]_0 [2]),
        .O(\a_pipe_reg[2] [1]));
  CARRY4 result1_carry_i_1__0
       (.CI(1'b0),
        .CO({result1_carry_i_1__0_n_0,result1_carry_i_1__0_n_1,result1_carry_i_1__0_n_2,result1_carry_i_1__0_n_3}),
        .CYINIT(1'b0),
        .DI(mem_reg[3:0]),
        .O(\a_pipe_reg[3] ),
        .S(mem_reg_3));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry_i_2
       (.I0(\result_reg[10]_0 [1]),
        .O(\a_pipe_reg[2] [0]));
  CARRY4 result1_carry_i_2__0
       (.CI(result1_carry_i_1__0_n_0),
        .CO({result1_carry_i_2__0_n_0,result1_carry_i_2__0_n_1,result1_carry_i_2__0_n_2,result1_carry_i_2__0_n_3}),
        .CYINIT(1'b0),
        .DI(mem_reg[7:4]),
        .O(\a_pipe_reg[7] ),
        .S(mem_reg_4));
  LUT4 #(
    .INIT(16'hB44B)) 
    result1_carry_i_3__0
       (.I0(\result_reg[10]_0 [2]),
        .I1(mem_reg[2]),
        .I2(mem_reg[3]),
        .I3(\result_reg[10]_0 [3]),
        .O(\result_reg[2]_0 [3]));
  LUT3 #(
    .INIT(8'h96)) 
    result1_carry_i_4__0
       (.I0(\result_reg[10]_0 [1]),
        .I1(mem_reg[2]),
        .I2(\result_reg[10]_0 [2]),
        .O(\result_reg[2]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    result1_carry_i_5__0
       (.I0(\result_reg[10]_0 [1]),
        .I1(mem_reg[1]),
        .O(\result_reg[2]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    result1_carry_i_6__0
       (.I0(\result_reg[10]_0 [0]),
        .I1(mem_reg[0]),
        .O(\result_reg[2]_0 [0]));
  LUT4 #(
    .INIT(16'h40F4)) 
    result2_carry__0_i_1
       (.I0(\result_reg[10]_0 [10]),
        .I1(mem_reg[10]),
        .I2(mem_reg[11]),
        .I3(b),
        .O(\result_reg[10]_1 [1]));
  LUT4 #(
    .INIT(16'h22B2)) 
    result2_carry__0_i_2
       (.I0(mem_reg[9]),
        .I1(\result_reg[10]_0 [9]),
        .I2(mem_reg[8]),
        .I3(\result_reg[10]_0 [8]),
        .O(\result_reg[10]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    result2_carry__0_i_3
       (.I0(b),
        .I1(mem_reg[11]),
        .I2(\result_reg[10]_0 [10]),
        .I3(mem_reg[10]),
        .O(\result_reg[11]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    result2_carry__0_i_4
       (.I0(\result_reg[10]_0 [9]),
        .I1(mem_reg[9]),
        .I2(\result_reg[10]_0 [8]),
        .I3(mem_reg[8]),
        .O(\result_reg[11]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    result2_carry_i_1
       (.I0(mem_reg[6]),
        .I1(\result_reg[10]_0 [6]),
        .I2(\result_reg[10]_0 [7]),
        .I3(mem_reg[7]),
        .O(DI[3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    result2_carry_i_2
       (.I0(mem_reg[4]),
        .I1(\result_reg[10]_0 [4]),
        .I2(\result_reg[10]_0 [5]),
        .I3(mem_reg[5]),
        .O(DI[2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    result2_carry_i_3
       (.I0(mem_reg[2]),
        .I1(\result_reg[10]_0 [2]),
        .I2(\result_reg[10]_0 [3]),
        .I3(mem_reg[3]),
        .O(DI[1]));
  LUT4 #(
    .INIT(16'h22B2)) 
    result2_carry_i_4
       (.I0(mem_reg[1]),
        .I1(\result_reg[10]_0 [1]),
        .I2(mem_reg[0]),
        .I3(\result_reg[10]_0 [0]),
        .O(DI[0]));
  LUT4 #(
    .INIT(16'h9009)) 
    result2_carry_i_5
       (.I0(\result_reg[10]_0 [7]),
        .I1(mem_reg[7]),
        .I2(\result_reg[10]_0 [6]),
        .I3(mem_reg[6]),
        .O(S[3]));
  LUT4 #(
    .INIT(16'h9009)) 
    result2_carry_i_6
       (.I0(\result_reg[10]_0 [5]),
        .I1(mem_reg[5]),
        .I2(\result_reg[10]_0 [4]),
        .I3(mem_reg[4]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'h9009)) 
    result2_carry_i_7
       (.I0(\result_reg[10]_0 [3]),
        .I1(mem_reg[3]),
        .I2(\result_reg[10]_0 [2]),
        .I3(mem_reg[2]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'h9009)) 
    result2_carry_i_8
       (.I0(\result_reg[10]_0 [1]),
        .I1(mem_reg[1]),
        .I2(\result_reg[10]_0 [0]),
        .I3(mem_reg[0]),
        .O(S[0]));
  FDRE \result_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_11),
        .Q(\result_reg[10]_0 [0]),
        .R(rst));
  FDRE \result_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_1),
        .Q(\result_reg[10]_0 [10]),
        .R(rst));
  FDRE \result_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_0),
        .Q(b),
        .R(rst));
  FDRE \result_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_10),
        .Q(\result_reg[10]_0 [1]),
        .R(rst));
  FDRE \result_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_9),
        .Q(\result_reg[10]_0 [2]),
        .R(rst));
  FDRE \result_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_8),
        .Q(\result_reg[10]_0 [3]),
        .R(rst));
  FDRE \result_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_7),
        .Q(\result_reg[10]_0 [4]),
        .R(rst));
  FDRE \result_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_6),
        .Q(\result_reg[10]_0 [5]),
        .R(rst));
  FDRE \result_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_5),
        .Q(\result_reg[10]_0 [6]),
        .R(rst));
  FDRE \result_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_4),
        .Q(\result_reg[10]_0 [7]),
        .R(rst));
  FDRE \result_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_3),
        .Q(\result_reg[10]_0 [8]),
        .R(rst));
  FDRE \result_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(u_barrett_n_2),
        .Q(\result_reg[10]_0 [9]),
        .R(rst));
  barrett_reduce u_barrett
       (.B(B),
        .D({u_barrett_n_0,u_barrett_n_1,u_barrett_n_2,u_barrett_n_3,u_barrett_n_4,u_barrett_n_5,u_barrett_n_6,u_barrett_n_7,u_barrett_n_8,u_barrett_n_9,u_barrett_n_10,u_barrett_n_11}),
        .DOBDO(DOBDO),
        .P(prod_comb__0),
        .Q(Q));
  FDRE valid_out_reg
       (.C(clk),
        .CE(1'b1),
        .D(Q),
        .Q(bfly_valid_out),
        .R(rst));
endmodule

module mod_sub
   (CO,
    \result_reg[1] ,
    \result_reg[1]_0 ,
    O,
    DI,
    S,
    mem_reg,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6);
  output [0:0]CO;
  output [3:0]\result_reg[1] ;
  output [3:0]\result_reg[1]_0 ;
  output [3:0]O;
  input [3:0]DI;
  input [3:0]S;
  input [1:0]mem_reg;
  input [1:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [3:0]mem_reg_3;
  input [3:0]mem_reg_4;
  input [2:0]mem_reg_5;
  input [3:0]mem_reg_6;

  wire [0:0]CO;
  wire [3:0]DI;
  wire [3:0]O;
  wire [3:0]S;
  wire [1:0]mem_reg;
  wire [1:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [3:0]mem_reg_2;
  wire [3:0]mem_reg_3;
  wire [3:0]mem_reg_4;
  wire [2:0]mem_reg_5;
  wire [3:0]mem_reg_6;
  wire result1_carry__0_n_0;
  wire result1_carry__0_n_1;
  wire result1_carry__0_n_2;
  wire result1_carry__0_n_3;
  wire result1_carry__1_n_1;
  wire result1_carry__1_n_2;
  wire result1_carry__1_n_3;
  wire result1_carry_n_0;
  wire result1_carry_n_1;
  wire result1_carry_n_2;
  wire result1_carry_n_3;
  wire result2_carry__0_n_3;
  wire result2_carry_n_0;
  wire result2_carry_n_1;
  wire result2_carry_n_2;
  wire result2_carry_n_3;
  wire [3:0]\result_reg[1] ;
  wire [3:0]\result_reg[1]_0 ;
  wire [3:3]NLW_result1_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_result2_carry_O_UNCONNECTED;
  wire [3:2]NLW_result2_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_result2_carry__0_O_UNCONNECTED;

  CARRY4 result1_carry
       (.CI(1'b0),
        .CO({result1_carry_n_0,result1_carry_n_1,result1_carry_n_2,result1_carry_n_3}),
        .CYINIT(1'b0),
        .DI(mem_reg_1),
        .O(\result_reg[1] ),
        .S(mem_reg_2));
  CARRY4 result1_carry__0
       (.CI(result1_carry_n_0),
        .CO({result1_carry__0_n_0,result1_carry__0_n_1,result1_carry__0_n_2,result1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(mem_reg_3),
        .O(\result_reg[1]_0 ),
        .S(mem_reg_4));
  CARRY4 result1_carry__1
       (.CI(result1_carry__0_n_0),
        .CO({NLW_result1_carry__1_CO_UNCONNECTED[3],result1_carry__1_n_1,result1_carry__1_n_2,result1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,mem_reg_5}),
        .O(O),
        .S(mem_reg_6));
  CARRY4 result2_carry
       (.CI(1'b0),
        .CO({result2_carry_n_0,result2_carry_n_1,result2_carry_n_2,result2_carry_n_3}),
        .CYINIT(1'b1),
        .DI(DI),
        .O(NLW_result2_carry_O_UNCONNECTED[3:0]),
        .S(S));
  CARRY4 result2_carry__0
       (.CI(result2_carry_n_0),
        .CO({NLW_result2_carry__0_CO_UNCONNECTED[3:2],CO,result2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,mem_reg}),
        .O(NLW_result2_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,mem_reg_0}));
endmodule

module ntt_controller
   (\stage_q_reg[2]_0 ,
    \stage_q_reg[0]_0 ,
    \stage_q_reg[2]_1 ,
    \stage_q_reg[2]_2 ,
    \stage_q_reg[2]_3 ,
    \stage_q_reg[2]_4 ,
    \stage_q_reg[2]_5 ,
    \stage_q_reg[2]_6 ,
    \stage_q_reg[2]_7 ,
    \stage_q_reg[2]_8 ,
    \stage_q_reg[2]_9 ,
    \stage_q_reg[2]_10 ,
    \stage_q_reg[2]_11 ,
    \stage_q_reg[2]_12 ,
    \stage_q_reg[2]_13 ,
    \stage_q_reg[2]_14 ,
    \stage_q_reg[2]_15 ,
    \stage_q_reg[2]_16 ,
    \stage_q_reg[2]_17 ,
    \stage_q_reg[2]_18 ,
    \stage_q_reg[2]_19 ,
    \stage_q_reg[2]_20 ,
    \stage_q_reg[2]_21 ,
    \stage_q_reg[2]_22 ,
    \stage_q_reg[2]_23 ,
    Q,
    DIADI,
    \FSM_onehot_state_q_reg[2]_0 ,
    load_ready,
    WEA,
    ADDRARDADDR,
    ADDRBWRADDR,
    start,
    bfly_valid_out,
    O,
    mem_reg,
    load_data,
    load_valid,
    load_addr,
    read_addr,
    rst,
    clk);
  output \stage_q_reg[2]_0 ;
  output [0:0]\stage_q_reg[0]_0 ;
  output \stage_q_reg[2]_1 ;
  output \stage_q_reg[2]_2 ;
  output \stage_q_reg[2]_3 ;
  output \stage_q_reg[2]_4 ;
  output \stage_q_reg[2]_5 ;
  output \stage_q_reg[2]_6 ;
  output \stage_q_reg[2]_7 ;
  output \stage_q_reg[2]_8 ;
  output \stage_q_reg[2]_9 ;
  output \stage_q_reg[2]_10 ;
  output \stage_q_reg[2]_11 ;
  output \stage_q_reg[2]_12 ;
  output \stage_q_reg[2]_13 ;
  output \stage_q_reg[2]_14 ;
  output \stage_q_reg[2]_15 ;
  output \stage_q_reg[2]_16 ;
  output \stage_q_reg[2]_17 ;
  output \stage_q_reg[2]_18 ;
  output \stage_q_reg[2]_19 ;
  output \stage_q_reg[2]_20 ;
  output \stage_q_reg[2]_21 ;
  output \stage_q_reg[2]_22 ;
  output \stage_q_reg[2]_23 ;
  output [2:0]Q;
  output [0:0]DIADI;
  output \FSM_onehot_state_q_reg[2]_0 ;
  output load_ready;
  output [0:0]WEA;
  output [7:0]ADDRARDADDR;
  output [7:0]ADDRBWRADDR;
  input start;
  input bfly_valid_out;
  input [0:0]O;
  input mem_reg;
  input [0:0]load_data;
  input load_valid;
  input [7:0]load_addr;
  input [7:0]read_addr;
  input rst;
  input clk;

  wire [7:0]ADDRARDADDR;
  wire [7:0]ADDRBWRADDR;
  wire [0:0]DIADI;
  wire \FSM_onehot_state_q[1]_i_1_n_0 ;
  wire \FSM_onehot_state_q[1]_i_2_n_0 ;
  wire \FSM_onehot_state_q[4]_i_1_n_0 ;
  wire \FSM_onehot_state_q[4]_i_2_n_0 ;
  wire \FSM_onehot_state_q[4]_i_3_n_0 ;
  wire \FSM_onehot_state_q_reg[2]_0 ;
  wire \FSM_onehot_state_q_reg_n_0_[0] ;
  wire \FSM_onehot_state_q_reg_n_0_[1] ;
  wire [0:0]O;
  wire [2:0]Q;
  wire [0:0]WEA;
  wire bfly_d;
  wire \bfly_q[0]_i_1_n_0 ;
  wire \bfly_q[1]_i_1_n_0 ;
  wire \bfly_q[2]_i_1_n_0 ;
  wire \bfly_q[3]_i_1_n_0 ;
  wire \bfly_q[4]_i_1_n_0 ;
  wire \bfly_q[5]_i_1_n_0 ;
  wire \bfly_q[5]_i_2_n_0 ;
  wire \bfly_q[6]_i_2_n_0 ;
  wire \bfly_q_reg_n_0_[0] ;
  wire \bfly_q_reg_n_0_[1] ;
  wire \bfly_q_reg_n_0_[2] ;
  wire \bfly_q_reg_n_0_[3] ;
  wire \bfly_q_reg_n_0_[4] ;
  wire \bfly_q_reg_n_0_[5] ;
  wire \bfly_q_reg_n_0_[6] ;
  wire bfly_valid_out;
  wire clk;
  wire [6:0]ctrl_mem_addr_a;
  wire [7:0]ctrl_mem_addr_b;
  wire [5:0]ctrl_twiddle_addr;
  wire g0_b0_i_10_n_0;
  wire g0_b0_i_7_n_0;
  wire g0_b0_i_8_n_0;
  wire g0_b0_i_9_n_0;
  wire [7:0]load_addr;
  wire [0:0]load_data;
  wire load_ready;
  wire load_valid;
  wire mem_addr_b0_carry__0_i_1_n_0;
  wire mem_addr_b0_carry__0_i_3_n_0;
  wire mem_addr_b0_carry__0_i_4_n_0;
  wire mem_addr_b0_carry__0_i_5_n_0;
  wire mem_addr_b0_carry__0_i_6_n_0;
  wire mem_addr_b0_carry__0_i_7_n_0;
  wire mem_addr_b0_carry__0_i_8_n_0;
  wire mem_addr_b0_carry__0_i_9_n_0;
  wire mem_addr_b0_carry__0_n_1;
  wire mem_addr_b0_carry__0_n_2;
  wire mem_addr_b0_carry__0_n_3;
  wire mem_addr_b0_carry_i_10_n_0;
  wire mem_addr_b0_carry_i_2_n_0;
  wire mem_addr_b0_carry_i_3_n_0;
  wire mem_addr_b0_carry_i_4_n_0;
  wire mem_addr_b0_carry_i_5_n_0;
  wire mem_addr_b0_carry_i_6_n_0;
  wire mem_addr_b0_carry_i_7_n_0;
  wire mem_addr_b0_carry_i_8_n_0;
  wire mem_addr_b0_carry_i_9_n_0;
  wire mem_addr_b0_carry_n_0;
  wire mem_addr_b0_carry_n_1;
  wire mem_addr_b0_carry_n_2;
  wire mem_addr_b0_carry_n_3;
  wire mem_reg;
  wire mem_reg_i_42_n_0;
  wire [7:0]read_addr;
  wire rst;
  wire stage_d;
  wire \stage_q[0]_i_1_n_0 ;
  wire \stage_q[1]_i_1_n_0 ;
  wire \stage_q[2]_i_1_n_0 ;
  wire [0:0]\stage_q_reg[0]_0 ;
  wire \stage_q_reg[2]_0 ;
  wire \stage_q_reg[2]_1 ;
  wire \stage_q_reg[2]_10 ;
  wire \stage_q_reg[2]_11 ;
  wire \stage_q_reg[2]_12 ;
  wire \stage_q_reg[2]_13 ;
  wire \stage_q_reg[2]_14 ;
  wire \stage_q_reg[2]_15 ;
  wire \stage_q_reg[2]_16 ;
  wire \stage_q_reg[2]_17 ;
  wire \stage_q_reg[2]_18 ;
  wire \stage_q_reg[2]_19 ;
  wire \stage_q_reg[2]_2 ;
  wire \stage_q_reg[2]_20 ;
  wire \stage_q_reg[2]_21 ;
  wire \stage_q_reg[2]_22 ;
  wire \stage_q_reg[2]_23 ;
  wire \stage_q_reg[2]_3 ;
  wire \stage_q_reg[2]_4 ;
  wire \stage_q_reg[2]_5 ;
  wire \stage_q_reg[2]_6 ;
  wire \stage_q_reg[2]_7 ;
  wire \stage_q_reg[2]_8 ;
  wire \stage_q_reg[2]_9 ;
  wire \stage_q_reg_n_0_[0] ;
  wire \stage_q_reg_n_0_[1] ;
  wire \stage_q_reg_n_0_[2] ;
  wire start;
  wire [3:3]NLW_mem_addr_b0_carry__0_CO_UNCONNECTED;

  LUT5 #(
    .INIT(32'hFFFF70F0)) 
    \FSM_onehot_state_q[1]_i_1 
       (.I0(\FSM_onehot_state_q[4]_i_3_n_0 ),
        .I1(\bfly_q_reg_n_0_[6] ),
        .I2(Q[1]),
        .I3(\FSM_onehot_state_q[1]_i_2_n_0 ),
        .I4(\FSM_onehot_state_q_reg_n_0_[0] ),
        .O(\FSM_onehot_state_q[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \FSM_onehot_state_q[1]_i_2 
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(\stage_q_reg_n_0_[2] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .O(\FSM_onehot_state_q[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFEEE)) 
    \FSM_onehot_state_q[4]_i_1 
       (.I0(bfly_d),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(Q[0]),
        .I3(bfly_valid_out),
        .I4(Q[2]),
        .O(\FSM_onehot_state_q[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \FSM_onehot_state_q[4]_i_2 
       (.I0(\FSM_onehot_state_q[4]_i_3_n_0 ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[2] ),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(\bfly_q_reg_n_0_[6] ),
        .I5(Q[1]),
        .O(\FSM_onehot_state_q[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \FSM_onehot_state_q[4]_i_3 
       (.I0(\bfly_q_reg_n_0_[5] ),
        .I1(\bfly_q_reg_n_0_[4] ),
        .I2(\bfly_q_reg_n_0_[2] ),
        .I3(\bfly_q_reg_n_0_[0] ),
        .I4(\bfly_q_reg_n_0_[1] ),
        .I5(\bfly_q_reg_n_0_[3] ),
        .O(\FSM_onehot_state_q[4]_i_3_n_0 ));
  (* FSM_ENCODED_STATES = "STATE_IDLE:00001,STATE_CALC:00100,STATE_WRITE:01000,STATE_READ:00010,STATE_DONE:10000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_q_reg[0] 
       (.C(clk),
        .CE(\FSM_onehot_state_q[4]_i_1_n_0 ),
        .D(Q[2]),
        .Q(\FSM_onehot_state_q_reg_n_0_[0] ),
        .S(rst));
  (* FSM_ENCODED_STATES = "STATE_IDLE:00001,STATE_CALC:00100,STATE_WRITE:01000,STATE_READ:00010,STATE_DONE:10000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_q_reg[1] 
       (.C(clk),
        .CE(\FSM_onehot_state_q[4]_i_1_n_0 ),
        .D(\FSM_onehot_state_q[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_q_reg_n_0_[1] ),
        .R(rst));
  (* FSM_ENCODED_STATES = "STATE_IDLE:00001,STATE_CALC:00100,STATE_WRITE:01000,STATE_READ:00010,STATE_DONE:10000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_q_reg[2] 
       (.C(clk),
        .CE(\FSM_onehot_state_q[4]_i_1_n_0 ),
        .D(\FSM_onehot_state_q_reg_n_0_[1] ),
        .Q(Q[0]),
        .R(rst));
  (* FSM_ENCODED_STATES = "STATE_IDLE:00001,STATE_CALC:00100,STATE_WRITE:01000,STATE_READ:00010,STATE_DONE:10000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_q_reg[3] 
       (.C(clk),
        .CE(\FSM_onehot_state_q[4]_i_1_n_0 ),
        .D(Q[0]),
        .Q(Q[1]),
        .R(rst));
  (* FSM_ENCODED_STATES = "STATE_IDLE:00001,STATE_CALC:00100,STATE_WRITE:01000,STATE_READ:00010,STATE_DONE:10000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_q_reg[4] 
       (.C(clk),
        .CE(\FSM_onehot_state_q[4]_i_1_n_0 ),
        .D(\FSM_onehot_state_q[4]_i_2_n_0 ),
        .Q(Q[2]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \bfly_q[0]_i_1 
       (.I0(Q[1]),
        .I1(\bfly_q_reg_n_0_[0] ),
        .O(\bfly_q[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \bfly_q[1]_i_1 
       (.I0(\bfly_q_reg_n_0_[1] ),
        .I1(\bfly_q_reg_n_0_[0] ),
        .I2(Q[1]),
        .O(\bfly_q[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \bfly_q[2]_i_1 
       (.I0(Q[1]),
        .I1(\bfly_q_reg_n_0_[0] ),
        .I2(\bfly_q_reg_n_0_[1] ),
        .I3(\bfly_q_reg_n_0_[2] ),
        .O(\bfly_q[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \bfly_q[3]_i_1 
       (.I0(Q[1]),
        .I1(\bfly_q_reg_n_0_[1] ),
        .I2(\bfly_q_reg_n_0_[0] ),
        .I3(\bfly_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[3] ),
        .O(\bfly_q[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \bfly_q[4]_i_1 
       (.I0(Q[1]),
        .I1(\bfly_q_reg_n_0_[2] ),
        .I2(\bfly_q_reg_n_0_[0] ),
        .I3(\bfly_q_reg_n_0_[1] ),
        .I4(\bfly_q_reg_n_0_[3] ),
        .I5(\bfly_q_reg_n_0_[4] ),
        .O(\bfly_q[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \bfly_q[5]_i_1 
       (.I0(Q[1]),
        .I1(\bfly_q[5]_i_2_n_0 ),
        .I2(\bfly_q_reg_n_0_[5] ),
        .O(\bfly_q[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \bfly_q[5]_i_2 
       (.I0(\bfly_q_reg_n_0_[3] ),
        .I1(\bfly_q_reg_n_0_[1] ),
        .I2(\bfly_q_reg_n_0_[0] ),
        .I3(\bfly_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[4] ),
        .O(\bfly_q[5]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hEA)) 
    \bfly_q[6]_i_1 
       (.I0(Q[1]),
        .I1(start),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .O(bfly_d));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \bfly_q[6]_i_2 
       (.I0(Q[1]),
        .I1(\FSM_onehot_state_q[4]_i_3_n_0 ),
        .I2(\bfly_q_reg_n_0_[6] ),
        .O(\bfly_q[6]_i_2_n_0 ));
  FDRE \bfly_q_reg[0] 
       (.C(clk),
        .CE(bfly_d),
        .D(\bfly_q[0]_i_1_n_0 ),
        .Q(\bfly_q_reg_n_0_[0] ),
        .R(rst));
  FDRE \bfly_q_reg[1] 
       (.C(clk),
        .CE(bfly_d),
        .D(\bfly_q[1]_i_1_n_0 ),
        .Q(\bfly_q_reg_n_0_[1] ),
        .R(rst));
  FDRE \bfly_q_reg[2] 
       (.C(clk),
        .CE(bfly_d),
        .D(\bfly_q[2]_i_1_n_0 ),
        .Q(\bfly_q_reg_n_0_[2] ),
        .R(rst));
  FDRE \bfly_q_reg[3] 
       (.C(clk),
        .CE(bfly_d),
        .D(\bfly_q[3]_i_1_n_0 ),
        .Q(\bfly_q_reg_n_0_[3] ),
        .R(rst));
  FDRE \bfly_q_reg[4] 
       (.C(clk),
        .CE(bfly_d),
        .D(\bfly_q[4]_i_1_n_0 ),
        .Q(\bfly_q_reg_n_0_[4] ),
        .R(rst));
  FDRE \bfly_q_reg[5] 
       (.C(clk),
        .CE(bfly_d),
        .D(\bfly_q[5]_i_1_n_0 ),
        .Q(\bfly_q_reg_n_0_[5] ),
        .R(rst));
  FDRE \bfly_q_reg[6] 
       (.C(clk),
        .CE(bfly_d),
        .D(\bfly_q[6]_i_2_n_0 ),
        .Q(\bfly_q_reg_n_0_[6] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFFFFEEE)) 
    busy_INST_0
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(start),
        .I3(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I4(\FSM_onehot_state_q_reg_n_0_[1] ),
        .O(\FSM_onehot_state_q_reg[2]_0 ));
  LUT6 #(
    .INIT(64'h4707B6D7B4864E4B)) 
    g0_b0
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_0 ));
  LUT5 #(
    .INIT(32'hFFF100F1)) 
    g0_b0_i_1
       (.I0(\stage_q_reg_n_0_[2] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(g0_b0_i_7_n_0),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(g0_b0_i_8_n_0),
        .O(ctrl_twiddle_addr[0]));
  LUT4 #(
    .INIT(16'h773F)) 
    g0_b0_i_10
       (.I0(\bfly_q_reg_n_0_[3] ),
        .I1(\stage_q_reg_n_0_[2] ),
        .I2(\bfly_q_reg_n_0_[5] ),
        .I3(\stage_q_reg_n_0_[1] ),
        .O(g0_b0_i_10_n_0));
  LUT5 #(
    .INIT(32'hFFF011F0)) 
    g0_b0_i_2
       (.I0(\stage_q_reg_n_0_[1] ),
        .I1(\stage_q_reg_n_0_[2] ),
        .I2(g0_b0_i_9_n_0),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(g0_b0_i_7_n_0),
        .O(ctrl_twiddle_addr[1]));
  LUT6 #(
    .INIT(64'hAAFCAAF0AA3CAA30)) 
    g0_b0_i_3
       (.I0(g0_b0_i_9_n_0),
        .I1(\stage_q_reg_n_0_[2] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(\bfly_q_reg_n_0_[5] ),
        .I5(\bfly_q_reg_n_0_[3] ),
        .O(ctrl_twiddle_addr[2]));
  LUT6 #(
    .INIT(64'h72777222AA22AA22)) 
    g0_b0_i_4
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(g0_b0_i_10_n_0),
        .I2(\bfly_q_reg_n_0_[4] ),
        .I3(\stage_q_reg_n_0_[1] ),
        .I4(\bfly_q_reg_n_0_[6] ),
        .I5(\stage_q_reg_n_0_[2] ),
        .O(ctrl_twiddle_addr[3]));
  LUT6 #(
    .INIT(64'hCAFFCA0F00000000)) 
    g0_b0_i_5
       (.I0(\bfly_q_reg_n_0_[6] ),
        .I1(\bfly_q_reg_n_0_[4] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(\bfly_q_reg_n_0_[5] ),
        .I5(\stage_q_reg_n_0_[2] ),
        .O(ctrl_twiddle_addr[4]));
  LUT5 #(
    .INIT(32'h8CC080C0)) 
    g0_b0_i_6
       (.I0(\bfly_q_reg_n_0_[5] ),
        .I1(\stage_q_reg_n_0_[2] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[1] ),
        .I4(\bfly_q_reg_n_0_[6] ),
        .O(ctrl_twiddle_addr[5]));
  LUT5 #(
    .INIT(32'hB8CCB800)) 
    g0_b0_i_7
       (.I0(\bfly_q_reg_n_0_[1] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\bfly_q_reg_n_0_[3] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[5] ),
        .O(g0_b0_i_7_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    g0_b0_i_8
       (.I0(\bfly_q_reg_n_0_[0] ),
        .I1(\bfly_q_reg_n_0_[4] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\bfly_q_reg_n_0_[2] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .I5(\bfly_q_reg_n_0_[6] ),
        .O(g0_b0_i_8_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    g0_b0_i_9
       (.I0(\bfly_q_reg_n_0_[2] ),
        .I1(\bfly_q_reg_n_0_[6] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[4] ),
        .O(g0_b0_i_9_n_0));
  LUT6 #(
    .INIT(64'hF1D781826F169330)) 
    g0_b1
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_1 ));
  LUT6 #(
    .INIT(64'h6452C21C418CA34A)) 
    g0_b10
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_10 ));
  LUT6 #(
    .INIT(64'h33A114E43A52301C)) 
    g0_b11
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_11 ));
  LUT6 #(
    .INIT(64'hA17D00DCE69A2B24)) 
    g0_b2
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_2 ));
  LUT6 #(
    .INIT(64'hDE53CB1A32276A48)) 
    g0_b3
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_3 ));
  LUT6 #(
    .INIT(64'h03729E0CF5A4EABC)) 
    g0_b4
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_4 ));
  LUT6 #(
    .INIT(64'h32E4FA55E2B57360)) 
    g0_b5
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_5 ));
  LUT6 #(
    .INIT(64'h45C88C4A185896FA)) 
    g0_b6
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_6 ));
  LUT6 #(
    .INIT(64'hDC5A075C415AB40A)) 
    g0_b7
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_7 ));
  LUT6 #(
    .INIT(64'h94FFD623F99F0AC0)) 
    g0_b8
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_8 ));
  LUT6 #(
    .INIT(64'h8B249B08EC10DAF6)) 
    g0_b9
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_9 ));
  LUT6 #(
    .INIT(64'h68543FB4B5DF4D3F)) 
    g1_b0
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_12 ));
  LUT6 #(
    .INIT(64'hB5FCD3520193C224)) 
    g1_b1
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_13 ));
  LUT6 #(
    .INIT(64'h0F1A018D005B0590)) 
    g1_b10
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_22 ));
  LUT6 #(
    .INIT(64'hB061D46A2E84E64A)) 
    g1_b11
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_23 ));
  LUT6 #(
    .INIT(64'h7AF30FBC5EDD7294)) 
    g1_b2
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_14 ));
  LUT6 #(
    .INIT(64'h930002C251A8A88A)) 
    g1_b3
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_15 ));
  LUT6 #(
    .INIT(64'h77D53E3F18FA1469)) 
    g1_b4
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_16 ));
  LUT6 #(
    .INIT(64'hF3B1FBF721FFBA50)) 
    g1_b5
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_17 ));
  LUT6 #(
    .INIT(64'hE4F30CB6188EFEFE)) 
    g1_b6
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_18 ));
  LUT6 #(
    .INIT(64'h03454C2E956DDD62)) 
    g1_b7
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_19 ));
  LUT6 #(
    .INIT(64'h648442346F70C100)) 
    g1_b8
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_20 ));
  LUT6 #(
    .INIT(64'h65C1AC8591BFD23E)) 
    g1_b9
       (.I0(ctrl_twiddle_addr[0]),
        .I1(ctrl_twiddle_addr[1]),
        .I2(ctrl_twiddle_addr[2]),
        .I3(ctrl_twiddle_addr[3]),
        .I4(ctrl_twiddle_addr[4]),
        .I5(ctrl_twiddle_addr[5]),
        .O(\stage_q_reg[2]_21 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000015)) 
    load_ready_INST_0
       (.I0(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I2(start),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(load_ready));
  CARRY4 mem_addr_b0_carry
       (.CI(1'b0),
        .CO({mem_addr_b0_carry_n_0,mem_addr_b0_carry_n_1,mem_addr_b0_carry_n_2,mem_addr_b0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({ctrl_mem_addr_a[3],mem_addr_b0_carry_i_2_n_0,mem_addr_b0_carry_i_3_n_0,mem_addr_b0_carry_i_4_n_0}),
        .O(ctrl_mem_addr_b[3:0]),
        .S({mem_addr_b0_carry_i_5_n_0,mem_addr_b0_carry_i_6_n_0,mem_addr_b0_carry_i_7_n_0,mem_addr_b0_carry_i_8_n_0}));
  CARRY4 mem_addr_b0_carry__0
       (.CI(mem_addr_b0_carry_n_0),
        .CO({NLW_mem_addr_b0_carry__0_CO_UNCONNECTED[3],mem_addr_b0_carry__0_n_1,mem_addr_b0_carry__0_n_2,mem_addr_b0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,mem_addr_b0_carry__0_i_1_n_0,ctrl_mem_addr_a[5],mem_addr_b0_carry__0_i_3_n_0}),
        .O(ctrl_mem_addr_b[7:4]),
        .S({mem_addr_b0_carry__0_i_4_n_0,mem_addr_b0_carry__0_i_5_n_0,mem_addr_b0_carry__0_i_6_n_0,mem_addr_b0_carry__0_i_7_n_0}));
  LUT5 #(
    .INIT(32'hFF00F202)) 
    mem_addr_b0_carry__0_i_1
       (.I0(\bfly_q_reg_n_0_[6] ),
        .I1(\stage_q_reg_n_0_[0] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\bfly_q_reg_n_0_[5] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFB800B8EE302230)) 
    mem_addr_b0_carry__0_i_2
       (.I0(mem_addr_b0_carry__0_i_8_n_0),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\bfly_q_reg_n_0_[5] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[4] ),
        .I5(\stage_q_reg_n_0_[0] ),
        .O(ctrl_mem_addr_a[5]));
  LUT5 #(
    .INIT(32'hAA3FAA00)) 
    mem_addr_b0_carry__0_i_3
       (.I0(\bfly_q_reg_n_0_[3] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[4] ),
        .O(mem_addr_b0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'hFF01)) 
    mem_addr_b0_carry__0_i_4
       (.I0(\stage_q_reg_n_0_[2] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(mem_reg_i_42_n_0),
        .O(mem_addr_b0_carry__0_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAFAC)) 
    mem_addr_b0_carry__0_i_5
       (.I0(\bfly_q_reg_n_0_[5] ),
        .I1(\bfly_q_reg_n_0_[6] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'hAA9A)) 
    mem_addr_b0_carry__0_i_6
       (.I0(ctrl_mem_addr_a[5]),
        .I1(\stage_q_reg_n_0_[0] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'hCCCCFAAA)) 
    mem_addr_b0_carry__0_i_7
       (.I0(\bfly_q_reg_n_0_[4] ),
        .I1(\bfly_q_reg_n_0_[3] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'hB8F3FCC0B8C030C0)) 
    mem_addr_b0_carry__0_i_8
       (.I0(\bfly_q_reg_n_0_[0] ),
        .I1(\stage_q_reg_n_0_[0] ),
        .I2(mem_addr_b0_carry__0_i_9_n_0),
        .I3(\stage_q_reg_n_0_[1] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .I5(\bfly_q_reg_n_0_[4] ),
        .O(mem_addr_b0_carry__0_i_8_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_addr_b0_carry__0_i_9
       (.I0(\bfly_q_reg_n_0_[2] ),
        .I1(\stage_q_reg_n_0_[2] ),
        .I2(\bfly_q_reg_n_0_[6] ),
        .O(mem_addr_b0_carry__0_i_9_n_0));
  LUT5 #(
    .INIT(32'hE0FFE010)) 
    mem_addr_b0_carry_i_1
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(mem_addr_b0_carry_i_9_n_0),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[3] ),
        .O(ctrl_mem_addr_a[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h45400000)) 
    mem_addr_b0_carry_i_10
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(\bfly_q_reg_n_0_[4] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\bfly_q_reg_n_0_[6] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry_i_10_n_0));
  LUT5 #(
    .INIT(32'hAA0CCCCC)) 
    mem_addr_b0_carry_i_2
       (.I0(\bfly_q_reg_n_0_[1] ),
        .I1(\bfly_q_reg_n_0_[2] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[1] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry_i_2_n_0));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    mem_addr_b0_carry_i_3
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(\bfly_q_reg_n_0_[0] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[1] ),
        .O(mem_addr_b0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2AAA)) 
    mem_addr_b0_carry_i_4
       (.I0(\bfly_q_reg_n_0_[0] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hA9AA)) 
    mem_addr_b0_carry_i_5
       (.I0(ctrl_mem_addr_a[3]),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry_i_5_n_0));
  LUT5 #(
    .INIT(32'hCFCAAAAA)) 
    mem_addr_b0_carry_i_6
       (.I0(\bfly_q_reg_n_0_[2] ),
        .I1(\bfly_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[0] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry_i_6_n_0));
  LUT5 #(
    .INIT(32'hCAAAFAAA)) 
    mem_addr_b0_carry_i_7
       (.I0(\bfly_q_reg_n_0_[1] ),
        .I1(\bfly_q_reg_n_0_[0] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\stage_q_reg_n_0_[0] ),
        .O(mem_addr_b0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'hEAAA)) 
    mem_addr_b0_carry_i_8
       (.I0(\bfly_q_reg_n_0_[0] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .O(mem_addr_b0_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hEFE3EC20)) 
    mem_addr_b0_carry_i_9
       (.I0(g0_b0_i_8_n_0),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(g0_b0_i_9_n_0),
        .I4(mem_addr_b0_carry_i_10_n_0),
        .O(mem_addr_b0_carry_i_9_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_1
       (.I0(mem_reg_i_42_n_0),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[7]),
        .I3(load_valid),
        .I4(read_addr[7]),
        .O(ADDRARDADDR[7]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_10
       (.I0(ctrl_mem_addr_b[6]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[6]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_11
       (.I0(ctrl_mem_addr_b[5]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[5]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_12
       (.I0(ctrl_mem_addr_b[4]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[4]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_13
       (.I0(ctrl_mem_addr_b[3]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[3]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_14
       (.I0(ctrl_mem_addr_b[2]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[2]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_15
       (.I0(ctrl_mem_addr_b[1]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[1]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_16
       (.I0(ctrl_mem_addr_b[0]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_2
       (.I0(ctrl_mem_addr_a[6]),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[6]),
        .I3(load_valid),
        .I4(read_addr[6]),
        .O(ADDRARDADDR[6]));
  LUT4 #(
    .INIT(16'h9F90)) 
    mem_reg_i_28
       (.I0(O),
        .I1(mem_reg),
        .I2(\FSM_onehot_state_q_reg[2]_0 ),
        .I3(load_data),
        .O(DIADI));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_3
       (.I0(ctrl_mem_addr_a[5]),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[5]),
        .I3(load_valid),
        .I4(read_addr[5]),
        .O(ADDRARDADDR[5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_4
       (.I0(ctrl_mem_addr_a[4]),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[4]),
        .I3(load_valid),
        .I4(read_addr[4]),
        .O(ADDRARDADDR[4]));
  LUT6 #(
    .INIT(64'hCCCCCDDDCCCCCCCC)) 
    mem_reg_i_41
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(start),
        .I3(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I4(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I5(load_valid),
        .O(WEA));
  LUT5 #(
    .INIT(32'hFEA802A8)) 
    mem_reg_i_42
       (.I0(mem_addr_b0_carry_i_9_n_0),
        .I1(\stage_q_reg_n_0_[0] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[6] ),
        .O(mem_reg_i_42_n_0));
  LUT5 #(
    .INIT(32'hFF00F202)) 
    mem_reg_i_43
       (.I0(\bfly_q_reg_n_0_[6] ),
        .I1(\stage_q_reg_n_0_[0] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\bfly_q_reg_n_0_[5] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(ctrl_mem_addr_a[6]));
  LUT5 #(
    .INIT(32'hAA3FAA00)) 
    mem_reg_i_44
       (.I0(\bfly_q_reg_n_0_[3] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[4] ),
        .O(ctrl_mem_addr_a[4]));
  LUT5 #(
    .INIT(32'hAA0CCCCC)) 
    mem_reg_i_45
       (.I0(\bfly_q_reg_n_0_[1] ),
        .I1(\bfly_q_reg_n_0_[2] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[1] ),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(ctrl_mem_addr_a[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    mem_reg_i_46
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(\bfly_q_reg_n_0_[0] ),
        .I2(\stage_q_reg_n_0_[1] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .I4(\bfly_q_reg_n_0_[1] ),
        .O(ctrl_mem_addr_a[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h2AAA)) 
    mem_reg_i_47
       (.I0(\bfly_q_reg_n_0_[0] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(\stage_q_reg_n_0_[2] ),
        .O(ctrl_mem_addr_a[0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_5
       (.I0(ctrl_mem_addr_a[3]),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[3]),
        .I3(load_valid),
        .I4(read_addr[3]),
        .O(ADDRARDADDR[3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_6
       (.I0(ctrl_mem_addr_a[2]),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[2]),
        .I3(load_valid),
        .I4(read_addr[2]),
        .O(ADDRARDADDR[2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_7
       (.I0(ctrl_mem_addr_a[1]),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[1]),
        .I3(load_valid),
        .I4(read_addr[1]),
        .O(ADDRARDADDR[1]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_i_8
       (.I0(ctrl_mem_addr_a[0]),
        .I1(\FSM_onehot_state_q_reg[2]_0 ),
        .I2(load_addr[0]),
        .I3(load_valid),
        .I4(read_addr[0]),
        .O(ADDRARDADDR[0]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAA888)) 
    mem_reg_i_9
       (.I0(ctrl_mem_addr_b[7]),
        .I1(\FSM_onehot_state_q_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I3(start),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(ADDRBWRADDR[7]));
  LUT4 #(
    .INIT(16'hC040)) 
    prod_comb_i_13
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[2] ),
        .I3(\bfly_q_reg_n_0_[6] ),
        .O(\stage_q_reg[0]_0 ));
  LUT3 #(
    .INIT(8'h38)) 
    \stage_q[0]_i_1 
       (.I0(Q[1]),
        .I1(stage_d),
        .I2(\stage_q_reg_n_0_[0] ),
        .O(\stage_q[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h4F80)) 
    \stage_q[1]_i_1 
       (.I0(\stage_q_reg_n_0_[0] ),
        .I1(Q[1]),
        .I2(stage_d),
        .I3(\stage_q_reg_n_0_[1] ),
        .O(\stage_q[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h2AFF8000)) 
    \stage_q[2]_i_1 
       (.I0(Q[1]),
        .I1(\stage_q_reg_n_0_[1] ),
        .I2(\stage_q_reg_n_0_[0] ),
        .I3(stage_d),
        .I4(\stage_q_reg_n_0_[2] ),
        .O(\stage_q[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h88F8888888888888)) 
    \stage_q[2]_i_2 
       (.I0(start),
        .I1(\FSM_onehot_state_q_reg_n_0_[0] ),
        .I2(Q[1]),
        .I3(\FSM_onehot_state_q[1]_i_2_n_0 ),
        .I4(\FSM_onehot_state_q[4]_i_3_n_0 ),
        .I5(\bfly_q_reg_n_0_[6] ),
        .O(stage_d));
  FDRE \stage_q_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\stage_q[0]_i_1_n_0 ),
        .Q(\stage_q_reg_n_0_[0] ),
        .R(rst));
  FDRE \stage_q_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\stage_q[1]_i_1_n_0 ),
        .Q(\stage_q_reg_n_0_[1] ),
        .R(rst));
  FDRE \stage_q_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\stage_q[2]_i_1_n_0 ),
        .Q(\stage_q_reg_n_0_[2] ),
        .R(rst));
endmodule

(* ADDR_WIDTH = "8" *) (* N = "256" *) (* NUM_STAGES = "7" *) 
(* Q = "3329" *) (* WIDTH = "12" *) 
(* NotValidForBitStream *)
module ntt_core
   (clk,
    rst,
    start,
    busy,
    done,
    load_valid,
    load_addr,
    load_data,
    load_ready,
    read_addr,
    read_data);
  input clk;
  input rst;
  input start;
  output busy;
  output done;
  input load_valid;
  input [7:0]load_addr;
  input [11:0]load_data;
  output load_ready;
  input [7:0]read_addr;
  output [11:0]read_data;

  wire bfly_valid_out;
  wire busy;
  wire clk;
  wire ctrl_bfly_valid_in;
  wire ctrl_mem_we;
  wire [6:6]ctrl_twiddle_addr;
  wire done;
  wire [7:0]load_addr;
  wire [11:0]load_data;
  wire load_ready;
  wire load_valid;
  wire [7:0]mem_addr_a;
  wire [7:0]mem_addr_b;
  wire [11:0]mem_rdata_b;
  wire [11:0]mem_wdata_a;
  wire [11:0]mem_wdata_b;
  wire mem_we_a;
  wire [7:0]read_addr;
  wire [11:0]read_data;
  wire rst;
  wire start;
  wire u_butterfly_n_1;
  wire u_butterfly_n_10;
  wire u_butterfly_n_11;
  wire u_butterfly_n_12;
  wire u_butterfly_n_2;
  wire u_butterfly_n_3;
  wire u_butterfly_n_36;
  wire u_butterfly_n_4;
  wire u_butterfly_n_5;
  wire u_butterfly_n_6;
  wire u_butterfly_n_7;
  wire u_butterfly_n_8;
  wire u_butterfly_n_9;
  wire u_controller_n_0;
  wire u_controller_n_10;
  wire u_controller_n_11;
  wire u_controller_n_12;
  wire u_controller_n_13;
  wire u_controller_n_14;
  wire u_controller_n_15;
  wire u_controller_n_16;
  wire u_controller_n_17;
  wire u_controller_n_18;
  wire u_controller_n_19;
  wire u_controller_n_2;
  wire u_controller_n_20;
  wire u_controller_n_21;
  wire u_controller_n_22;
  wire u_controller_n_23;
  wire u_controller_n_24;
  wire u_controller_n_3;
  wire u_controller_n_4;
  wire u_controller_n_5;
  wire u_controller_n_6;
  wire u_controller_n_7;
  wire u_controller_n_8;
  wire u_controller_n_9;
  wire u_memory_n_24;
  wire u_memory_n_25;
  wire u_memory_n_26;
  wire u_memory_n_27;
  wire u_memory_n_28;
  wire u_memory_n_29;
  wire u_memory_n_30;
  wire u_memory_n_31;
  wire u_memory_n_32;
  wire u_twiddle_rom_n_0;
  wire u_twiddle_rom_n_1;
  wire u_twiddle_rom_n_10;
  wire u_twiddle_rom_n_11;
  wire u_twiddle_rom_n_2;
  wire u_twiddle_rom_n_3;
  wire u_twiddle_rom_n_4;
  wire u_twiddle_rom_n_5;
  wire u_twiddle_rom_n_6;
  wire u_twiddle_rom_n_7;
  wire u_twiddle_rom_n_8;
  wire u_twiddle_rom_n_9;

  butterfly u_butterfly
       (.B({u_twiddle_rom_n_0,u_twiddle_rom_n_1,u_twiddle_rom_n_2,u_twiddle_rom_n_3,u_twiddle_rom_n_4,u_twiddle_rom_n_5,u_twiddle_rom_n_6,u_twiddle_rom_n_7,u_twiddle_rom_n_8,u_twiddle_rom_n_9,u_twiddle_rom_n_10,u_twiddle_rom_n_11}),
        .CO(u_butterfly_n_36),
        .DIADI(mem_wdata_a[11:1]),
        .DIBDI(mem_wdata_b),
        .DOBDO(mem_rdata_b),
        .O({u_butterfly_n_1,u_butterfly_n_2,u_butterfly_n_3,u_butterfly_n_4}),
        .Q(ctrl_bfly_valid_in),
        .S({u_memory_n_28,u_memory_n_29,u_memory_n_30,u_memory_n_31}),
        .\a_pipe_reg[11]_0 ({u_butterfly_n_9,u_butterfly_n_10,u_butterfly_n_11,u_butterfly_n_12}),
        .\a_pipe_reg[7]_0 ({u_butterfly_n_5,u_butterfly_n_6,u_butterfly_n_7,u_butterfly_n_8}),
        .bfly_valid_out(bfly_valid_out),
        .clk(clk),
        .load_data(load_data[11:1]),
        .mem_reg({u_memory_n_25,u_memory_n_26,u_memory_n_27}),
        .mem_reg_0(u_memory_n_24),
        .mem_reg_1(u_memory_n_32),
        .mem_reg_2(busy),
        .read_data(read_data),
        .rst(rst));
  ntt_controller u_controller
       (.ADDRARDADDR(mem_addr_a),
        .ADDRBWRADDR(mem_addr_b),
        .DIADI(mem_wdata_a[0]),
        .\FSM_onehot_state_q_reg[2]_0 (busy),
        .O(u_butterfly_n_4),
        .Q({done,ctrl_mem_we,ctrl_bfly_valid_in}),
        .WEA(mem_we_a),
        .bfly_valid_out(bfly_valid_out),
        .clk(clk),
        .load_addr(load_addr),
        .load_data(load_data[0]),
        .load_ready(load_ready),
        .load_valid(load_valid),
        .mem_reg(u_memory_n_32),
        .read_addr(read_addr),
        .rst(rst),
        .\stage_q_reg[0]_0 (ctrl_twiddle_addr),
        .\stage_q_reg[2]_0 (u_controller_n_0),
        .\stage_q_reg[2]_1 (u_controller_n_2),
        .\stage_q_reg[2]_10 (u_controller_n_11),
        .\stage_q_reg[2]_11 (u_controller_n_12),
        .\stage_q_reg[2]_12 (u_controller_n_13),
        .\stage_q_reg[2]_13 (u_controller_n_14),
        .\stage_q_reg[2]_14 (u_controller_n_15),
        .\stage_q_reg[2]_15 (u_controller_n_16),
        .\stage_q_reg[2]_16 (u_controller_n_17),
        .\stage_q_reg[2]_17 (u_controller_n_18),
        .\stage_q_reg[2]_18 (u_controller_n_19),
        .\stage_q_reg[2]_19 (u_controller_n_20),
        .\stage_q_reg[2]_2 (u_controller_n_3),
        .\stage_q_reg[2]_20 (u_controller_n_21),
        .\stage_q_reg[2]_21 (u_controller_n_22),
        .\stage_q_reg[2]_22 (u_controller_n_23),
        .\stage_q_reg[2]_23 (u_controller_n_24),
        .\stage_q_reg[2]_3 (u_controller_n_4),
        .\stage_q_reg[2]_4 (u_controller_n_5),
        .\stage_q_reg[2]_5 (u_controller_n_6),
        .\stage_q_reg[2]_6 (u_controller_n_7),
        .\stage_q_reg[2]_7 (u_controller_n_8),
        .\stage_q_reg[2]_8 (u_controller_n_9),
        .\stage_q_reg[2]_9 (u_controller_n_10),
        .start(start));
  ntt_memory u_memory
       (.ADDRARDADDR(mem_addr_a),
        .ADDRBWRADDR(mem_addr_b),
        .CO(u_butterfly_n_36),
        .DIADI(mem_wdata_a),
        .DIBDI(mem_wdata_b),
        .DOBDO(mem_rdata_b),
        .O({u_butterfly_n_1,u_butterfly_n_2,u_butterfly_n_3,u_butterfly_n_4}),
        .Q(ctrl_mem_we),
        .S({u_memory_n_28,u_memory_n_29,u_memory_n_30,u_memory_n_31}),
        .WEA(mem_we_a),
        .\a_pipe_reg[11] (u_memory_n_24),
        .\a_pipe_reg[11]_0 (u_memory_n_32),
        .\a_pipe_reg[7] ({u_memory_n_25,u_memory_n_26,u_memory_n_27}),
        .clk(clk),
        .mem_reg_i_48_0({u_butterfly_n_9,u_butterfly_n_10,u_butterfly_n_11,u_butterfly_n_12}),
        .mem_reg_i_48_1({u_butterfly_n_5,u_butterfly_n_6,u_butterfly_n_7,u_butterfly_n_8}),
        .read_data(read_data));
  twiddle_rom u_twiddle_rom
       (.B({u_twiddle_rom_n_0,u_twiddle_rom_n_1,u_twiddle_rom_n_2,u_twiddle_rom_n_3,u_twiddle_rom_n_4,u_twiddle_rom_n_5,u_twiddle_rom_n_6,u_twiddle_rom_n_7,u_twiddle_rom_n_8,u_twiddle_rom_n_9,u_twiddle_rom_n_10,u_twiddle_rom_n_11}),
        .r_reduced2(ctrl_twiddle_addr),
        .r_reduced2_0(u_controller_n_0),
        .r_reduced2_1(u_controller_n_13),
        .r_reduced2_10(u_controller_n_6),
        .r_reduced2_11(u_controller_n_18),
        .r_reduced2_12(u_controller_n_7),
        .r_reduced2_13(u_controller_n_19),
        .r_reduced2_14(u_controller_n_8),
        .r_reduced2_15(u_controller_n_20),
        .r_reduced2_16(u_controller_n_9),
        .r_reduced2_17(u_controller_n_21),
        .r_reduced2_18(u_controller_n_10),
        .r_reduced2_19(u_controller_n_22),
        .r_reduced2_2(u_controller_n_2),
        .r_reduced2_20(u_controller_n_11),
        .r_reduced2_21(u_controller_n_23),
        .r_reduced2_22(u_controller_n_12),
        .r_reduced2_23(u_controller_n_24),
        .r_reduced2_3(u_controller_n_14),
        .r_reduced2_4(u_controller_n_3),
        .r_reduced2_5(u_controller_n_15),
        .r_reduced2_6(u_controller_n_4),
        .r_reduced2_7(u_controller_n_16),
        .r_reduced2_8(u_controller_n_5),
        .r_reduced2_9(u_controller_n_17));
endmodule

module ntt_memory
   (read_data,
    DOBDO,
    \a_pipe_reg[11] ,
    \a_pipe_reg[7] ,
    S,
    \a_pipe_reg[11]_0 ,
    clk,
    ADDRARDADDR,
    ADDRBWRADDR,
    DIADI,
    DIBDI,
    WEA,
    Q,
    mem_reg_i_48_0,
    mem_reg_i_48_1,
    O,
    CO);
  output [11:0]read_data;
  output [11:0]DOBDO;
  output [0:0]\a_pipe_reg[11] ;
  output [2:0]\a_pipe_reg[7] ;
  output [3:0]S;
  output \a_pipe_reg[11]_0 ;
  input clk;
  input [7:0]ADDRARDADDR;
  input [7:0]ADDRBWRADDR;
  input [11:0]DIADI;
  input [11:0]DIBDI;
  input [0:0]WEA;
  input [0:0]Q;
  input [3:0]mem_reg_i_48_0;
  input [3:0]mem_reg_i_48_1;
  input [3:0]O;
  input [0:0]CO;

  wire [7:0]ADDRARDADDR;
  wire [7:0]ADDRBWRADDR;
  wire [0:0]CO;
  wire [11:0]DIADI;
  wire [11:0]DIBDI;
  wire [11:0]DOBDO;
  wire [3:0]O;
  wire [0:0]Q;
  wire [3:0]S;
  wire [0:0]WEA;
  wire [0:0]\a_pipe_reg[11] ;
  wire \a_pipe_reg[11]_0 ;
  wire [2:0]\a_pipe_reg[7] ;
  wire clk;
  wire [3:0]mem_reg_i_48_0;
  wire [3:0]mem_reg_i_48_1;
  wire mem_reg_i_52_n_0;
  wire mem_reg_i_53_n_0;
  wire mem_reg_i_54_n_0;
  wire [11:0]read_data;
  wire [15:12]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [15:12]NLW_mem_reg_DOBDO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;

  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d12" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d12" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}} {SYNTH-7 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "3072" *) 
  (* RTL_RAM_NAME = "mem" *) 
  (* bram_addr_begin = "0" *) 
  (* bram_addr_end = "1023" *) 
  (* bram_slice_begin = "0" *) 
  (* bram_slice_end = "11" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "11" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(18),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("READ_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(18)) 
    mem_reg
       (.ADDRARDADDR({1'b1,1'b1,ADDRARDADDR,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,1'b1,ADDRBWRADDR,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DIADI({1'b0,1'b0,1'b0,1'b0,DIADI}),
        .DIBDI({1'b0,1'b0,1'b0,1'b0,DIBDI}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0}),
        .DOADO({NLW_mem_reg_DOADO_UNCONNECTED[15:12],read_data}),
        .DOBDO({NLW_mem_reg_DOBDO_UNCONNECTED[15:12],DOBDO}),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b1),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({WEA,WEA}),
        .WEBWE({1'b0,1'b0,Q,Q}));
  LUT6 #(
    .INIT(64'h00000000FFFF0455)) 
    mem_reg_i_48
       (.I0(mem_reg_i_48_0[1]),
        .I1(mem_reg_i_52_n_0),
        .I2(mem_reg_i_53_n_0),
        .I3(mem_reg_i_48_0[0]),
        .I4(mem_reg_i_54_n_0),
        .I5(CO),
        .O(\a_pipe_reg[11]_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    mem_reg_i_52
       (.I0(O[1]),
        .I1(mem_reg_i_48_1[0]),
        .I2(O[2]),
        .I3(O[3]),
        .O(mem_reg_i_52_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    mem_reg_i_53
       (.I0(mem_reg_i_48_1[2]),
        .I1(mem_reg_i_48_1[3]),
        .I2(O[0]),
        .I3(mem_reg_i_48_1[1]),
        .O(mem_reg_i_53_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    mem_reg_i_54
       (.I0(mem_reg_i_48_0[2]),
        .I1(mem_reg_i_48_0[3]),
        .O(mem_reg_i_54_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry__0_i_2
       (.I0(mem_reg_i_48_1[3]),
        .O(\a_pipe_reg[7] [2]));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry__0_i_3
       (.I0(mem_reg_i_48_1[2]),
        .O(\a_pipe_reg[7] [1]));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry__0_i_4
       (.I0(mem_reg_i_48_1[1]),
        .O(\a_pipe_reg[7] [0]));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry__1_i_1
       (.I0(mem_reg_i_48_0[1]),
        .O(\a_pipe_reg[11] ));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry_i_3
       (.I0(mem_reg_i_48_1[0]),
        .O(S[3]));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry_i_4
       (.I0(O[3]),
        .O(S[2]));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry_i_5
       (.I0(O[2]),
        .O(S[1]));
  LUT1 #(
    .INIT(2'h1)) 
    result1_carry_i_6
       (.I0(O[1]),
        .O(S[0]));
endmodule

module twiddle_rom
   (B,
    r_reduced2,
    r_reduced2_0,
    r_reduced2_1,
    r_reduced2_2,
    r_reduced2_3,
    r_reduced2_4,
    r_reduced2_5,
    r_reduced2_6,
    r_reduced2_7,
    r_reduced2_8,
    r_reduced2_9,
    r_reduced2_10,
    r_reduced2_11,
    r_reduced2_12,
    r_reduced2_13,
    r_reduced2_14,
    r_reduced2_15,
    r_reduced2_16,
    r_reduced2_17,
    r_reduced2_18,
    r_reduced2_19,
    r_reduced2_20,
    r_reduced2_21,
    r_reduced2_22,
    r_reduced2_23);
  output [11:0]B;
  input [0:0]r_reduced2;
  input r_reduced2_0;
  input r_reduced2_1;
  input r_reduced2_2;
  input r_reduced2_3;
  input r_reduced2_4;
  input r_reduced2_5;
  input r_reduced2_6;
  input r_reduced2_7;
  input r_reduced2_8;
  input r_reduced2_9;
  input r_reduced2_10;
  input r_reduced2_11;
  input r_reduced2_12;
  input r_reduced2_13;
  input r_reduced2_14;
  input r_reduced2_15;
  input r_reduced2_16;
  input r_reduced2_17;
  input r_reduced2_18;
  input r_reduced2_19;
  input r_reduced2_20;
  input r_reduced2_21;
  input r_reduced2_22;
  input r_reduced2_23;

  wire [11:0]B;
  wire [0:0]r_reduced2;
  wire r_reduced2_0;
  wire r_reduced2_1;
  wire r_reduced2_10;
  wire r_reduced2_11;
  wire r_reduced2_12;
  wire r_reduced2_13;
  wire r_reduced2_14;
  wire r_reduced2_15;
  wire r_reduced2_16;
  wire r_reduced2_17;
  wire r_reduced2_18;
  wire r_reduced2_19;
  wire r_reduced2_2;
  wire r_reduced2_20;
  wire r_reduced2_21;
  wire r_reduced2_22;
  wire r_reduced2_23;
  wire r_reduced2_3;
  wire r_reduced2_4;
  wire r_reduced2_5;
  wire r_reduced2_6;
  wire r_reduced2_7;
  wire r_reduced2_8;
  wire r_reduced2_9;

  MUXF7 prod_comb_i_1
       (.I0(r_reduced2_22),
        .I1(r_reduced2_23),
        .O(B[11]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_10
       (.I0(r_reduced2_4),
        .I1(r_reduced2_5),
        .O(B[2]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_11
       (.I0(r_reduced2_2),
        .I1(r_reduced2_3),
        .O(B[1]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_12
       (.I0(r_reduced2_0),
        .I1(r_reduced2_1),
        .O(B[0]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_2
       (.I0(r_reduced2_20),
        .I1(r_reduced2_21),
        .O(B[10]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_3
       (.I0(r_reduced2_18),
        .I1(r_reduced2_19),
        .O(B[9]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_4
       (.I0(r_reduced2_16),
        .I1(r_reduced2_17),
        .O(B[8]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_5
       (.I0(r_reduced2_14),
        .I1(r_reduced2_15),
        .O(B[7]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_6
       (.I0(r_reduced2_12),
        .I1(r_reduced2_13),
        .O(B[6]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_7
       (.I0(r_reduced2_10),
        .I1(r_reduced2_11),
        .O(B[5]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_8
       (.I0(r_reduced2_8),
        .I1(r_reduced2_9),
        .O(B[4]),
        .S(r_reduced2));
  MUXF7 prod_comb_i_9
       (.I0(r_reduced2_6),
        .I1(r_reduced2_7),
        .O(B[3]),
        .S(r_reduced2));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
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

endmodule
`endif
