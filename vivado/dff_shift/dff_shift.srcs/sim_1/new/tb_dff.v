`timescale 1ns / 1ps
//============================================================================
// D 触发器测试平台
// 同时例化门级（dff_gate）与行为级（dff_behav）两个触发器，
// 施加完全相同的激励，逐项自动比对二者输出与期望值
//============================================================================
module tb_dff;

  reg D, CLK, S_n, R_n;
  wire Q_gate,  Qn_gate;
  wire Q_behav, Qn_behav;

  dff_gate  u_gate (.D(D), .CLK(CLK), .S_n(S_n), .R_n(R_n),
                    .Q(Q_gate), .Qn(Qn_gate));
  dff_behav u_behav(.D(D), .CLK(CLK), .S_n(S_n), .R_n(R_n),
                    .Q(Q_behav), .Qn(Qn_behav));

  initial CLK = 1'b0;
  always #10 CLK = ~CLK;          // 测试时钟：周期 20 ns（50 MHz）

  integer errors = 0;

  // 自动检查：门级与行为级输出必须一致，且等于期望值
  task check;
    input            exp;
    input [8*40:1]   msg;
    begin
      if (Q_gate === exp && Q_behav === exp) begin
        $display("[%0t] PASS  Q=%b  （门级与行为级一致）%s", $time, Q_gate, msg);
      end else begin
        $display("[%0t] FAIL  Q_gate=%b Q_behav=%b (exp %b)  %s",
                 $time, Q_gate, Q_behav, exp, msg);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("tb_dff.vcd");
    $dumpvars(0, tb_dff);

    D = 1'b0; S_n = 1'b1; R_n = 1'b1;
    #50;

    $display("\n--- T1: 异步复位（时钟任意相位，R_n=0 立即清零） ---");
    R_n = 1'b0; #37; check(1'b0, "  异步复位");

    $display("\n--- T2: 异步置位（S_n=0 立即置 1） ---");
    R_n = 1'b1; S_n = 1'b0; #23; check(1'b1, "  异步置位");
    S_n = 1'b1;

    $display("\n--- T3/T4: 时钟上升沿采样 D=0 / D=1 ---");
    D = 1'b0; @(posedge CLK); #1; check(1'b0, "  上升沿采样 D=0");
    D = 1'b1; @(posedge CLK); #1; check(1'b1, "  上升沿采样 D=1");

    $display("\n--- T5: CLK=1 期间 D 变化不影响输出（边沿触发特性） ---");
    D = 1'b0; #3; check(1'b1, "  CLK=1 期间 D 变化不影响");

    $display("\n--- T6: CLK=0 期间 D 变化不影响输出 ---");
    @(negedge CLK); D = 1'b0; #5; check(1'b1, "  CLK=0 期间 D 变化不影响");

    $display("\n--- T7: 再次上升沿采样 D=0 ---");
    D = 1'b0; @(posedge CLK); #1; check(1'b0, "  上升沿采样 D=0");

    $display("\n--- T8: CLK=1 期间异步复位立即生效 ---");
    R_n = 1'b0; #11; check(1'b0, "  CLK=1 期间异步复位");
    R_n = 1'b1;

    $display("\n--- T9: CLK=0 期间异步置位立即生效 ---");
    @(negedge CLK); S_n = 1'b0; #8; check(1'b1, "  CLK=0 期间异步置位");
    S_n = 1'b1;

    $display("\n--- T10: 复位释放后恢复正常采样 ---");
    R_n = 1'b0; #15; R_n = 1'b1;
    D = 1'b1; @(posedge CLK); #1; check(1'b1, "  复位释放后正常采样 D=1");
    D = 1'b0; @(posedge CLK); #1; check(1'b0, "  正常采样 D=0");

    $display("\n============================");
    if (errors == 0)
      $display("===  ALL TESTS PASSED  ===");
    else
      $display("===  %0d TEST(S) FAILED  ===", errors);
    $display("============================\n");
    $finish;
  end

  initial begin
    #10_000_000;
    $display("ERROR: Testbench timeout!");
    $finish;
  end

endmodule
