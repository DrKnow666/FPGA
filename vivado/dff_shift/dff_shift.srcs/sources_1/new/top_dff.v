`timescale 1ns / 1ps
//============================================================================
// D 触发器上板演示顶层
// 连接：SW1 → D，BTNC → 时钟，BTNU → 复位(R_n)，BTND → 置位(S_n)
//       LD0 → Q，LD1 → Qn
//============================================================================
module top_dff(
    input  CLK,     // BTNC 按键，作为时钟输入
    input  D,       // SW1，D 触发器输入
    input  S_n,     // BTND，置位（低有效）
    input  R_n,     // BTNU，复位（低有效）
    output Q,       // LD0，D 触发器输出
    output Qn       // LD1，D 触发器反相输出
);
  // 默认使用门级设计；如需验证行为级设计，将 dff_gate 改为 dff_behav 即可
  dff_gate u_dff (
    .D   (D),
    .CLK (CLK),
    .S_n (S_n),
    .R_n (R_n),
    .Q   (Q),
    .Qn  (Qn)
  );

endmodule
