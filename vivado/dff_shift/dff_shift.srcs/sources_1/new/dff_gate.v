`timescale 1ns / 1ps
//============================================================================
// 带异步置位/复位（低电平有效）的上升沿 D 触发器 —— 门级设计
// 结构：主锁存（CLK=0 时透明，采样 D）+ 从锁存（CLK=1 时透明，带异步 S_n/R_n）
// 全部使用 Verilog 门级原语（nand / not）搭建
//============================================================================
module dff_gate(
    input  D,     // 数据输入
    input  CLK,   // 时钟输入（上升沿触发）
    input  S_n,   // 异步置位端，低电平有效
    input  R_n,   // 异步复位端，低电平有效
    output Q,     // 同相输出
    output Qn     // 反相输出
);
  wire Dn, CLKn;              // D 与 CLK 的反相信号
  wire n1, n2, Qm, Qmn;       // 主锁存内部节点
  wire x1, x2;                // 从锁存数据门输出

  not u_not_d (Dn,   D);
  not u_not_c (CLKn, CLK);

  // ---- 主锁存：CLK = 0 时透明采样 D，CLK = 1 时锁存 ----
  nand u_m1  (n1,  D,   CLKn);
  nand u_m2  (n2,  Dn,  CLKn);
  nand u_mq  (Qm,  n1,  Qmn);
  nand u_mqn (Qmn, n2,  Qm);

  // ---- 从锁存：CLK = 1 时透明输出，带异步置位/复位（低有效） ----
  nand u_s1  (x1, CLK, Qm,  R_n);   // R_n = 0 时 x1 = 1，封锁数据通路
  nand u_s2  (x2, CLK, Qmn, S_n);   // S_n = 0 时 x2 = 1，封锁数据通路
  nand u_sq  (Q,  S_n, x1,  Qn);
  nand u_sqn (Qn, R_n, x2,  Q);

endmodule
