`timescale 1ns / 1ps
//============================================================================
// 带异步置位/复位（低电平有效）的上升沿 D 触发器 —— 行为级设计
// 特性方程：Q(n+1) = D(n)；S_n、R_n 为异步置位/复位端，低电平有效
// 与 dff_gate 的端口完全一致，便于相互替换与对比验证
//============================================================================
module dff_behav(
    input  D,     // 数据输入
    input  CLK,   // 时钟输入（上升沿触发）
    input  S_n,   // 异步置位端，低电平有效
    input  R_n,   // 异步复位端，低电平有效
    output reg Q, // 同相输出
    output Qn     // 反相输出
);
  assign Qn = ~Q;

  // 异步复位/置位与上升沿采样在同一敏感列表中描述
  always @(posedge CLK or negedge S_n or negedge R_n) begin
    if (!R_n)        Q <= 1'b0;   // 异步复位（优先级最高）
    else if (!S_n)   Q <= 1'b1;   // 异步置位
    else             Q <= D;      // 时钟上升沿采样输入
  end

endmodule
