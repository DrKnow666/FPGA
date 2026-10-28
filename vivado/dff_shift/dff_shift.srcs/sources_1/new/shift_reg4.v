`timescale 1ns / 1ps
//============================================================================
// 4 位移位寄存器 —— 由 4 个门级 D 触发器（dff_gate）级联构成
// 功能：异步清零（rst_n 低电平有效）+ 同步置数（load 高电平有效）
//       load = 1：在时钟上升沿同步置入 data_in；
//       load = 0：数据循环左移（Q[0]→Q[1]→Q[2]→Q[3]→Q[0]）
//============================================================================
module shift_reg4(
    input        CLK,      // 时钟输入（上升沿触发）
    input        rst_n,    // 异步清零端，低电平有效
    input        load,     // 同步置数使能，高电平有效
    input  [3:0] data_in,  // 4 位并行置数数据
    output [3:0] Q         // 4 位状态输出
);
  wire [3:0] d;            // 各触发器数据输入

  // 同步置数 / 循环左移 的数据选择（由组合逻辑完成）
  assign d[0] = load ? data_in[0] : Q[3];
  assign d[1] = load ? data_in[1] : Q[0];
  assign d[2] = load ? data_in[2] : Q[1];
  assign d[3] = load ? data_in[3] : Q[2];

  // 4 个 D 触发器级联（置位端 S_n 不使用，接高电平）
  dff_gate d0 (.D(d[0]), .CLK(CLK), .S_n(1'b1), .R_n(rst_n), .Q(Q[0]), .Qn());
  dff_gate d1 (.D(d[1]), .CLK(CLK), .S_n(1'b1), .R_n(rst_n), .Q(Q[1]), .Qn());
  dff_gate d2 (.D(d[2]), .CLK(CLK), .S_n(1'b1), .R_n(rst_n), .Q(Q[2]), .Qn());
  dff_gate d3 (.D(d[3]), .CLK(CLK), .S_n(1'b1), .R_n(rst_n), .Q(Q[3]), .Qn());

endmodule
