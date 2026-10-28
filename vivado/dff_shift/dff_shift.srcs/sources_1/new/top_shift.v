`timescale 1ns / 1ps
//============================================================================
// 4 位移位寄存器上板演示顶层
// 连接：SW1~SW4 → 置数数据，SW7 → 同步置数，BTNU → 异步清零，
//       BTNC → 时钟，LD0~LD3 → 状态输出
//============================================================================
module top_shift(
    input        CLK,      // BTNC 按键，作为时钟输入
    input        rst_n,    // BTNU，异步清零（低有效）
    input        load,     // SW7，同步置数（高有效）
    input  [3:0] data_in,  // SW4~SW1，4 位并行置数数据
    output [3:0] Q         // LD3~LD0，状态输出
);
  shift_reg4 u_reg (
    .CLK     (CLK),
    .rst_n   (rst_n),
    .load    (load),
    .data_in (data_in),
    .Q       (Q)
  );

endmodule
