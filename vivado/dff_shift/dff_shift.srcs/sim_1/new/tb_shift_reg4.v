`timescale 1ns / 1ps
//============================================================================
// 4 位移位寄存器测试平台
// 验证：异步清零、同步置数、循环右移、移位过程中异步清零与再次置数
//============================================================================
module tb_shift_reg4;

  reg        CLK, rst_n, load;
  reg  [3:0] data_in;
  wire [3:0] Q;

  shift_reg4 uut (
    .CLK     (CLK),
    .rst_n   (rst_n),
    .load    (load),
    .data_in (data_in),
    .Q       (Q)
  );

  initial CLK = 1'b0;
  always #10 CLK = ~CLK;          // 测试时钟：周期 20 ns（50 MHz）

  integer errors = 0;

  task check;
    input [3:0]    exp;
    input [8*40:1] msg;
    begin
      if (Q === exp) begin
        $display("[%0t] PASS  Q=%b  %s", $time, Q, msg);
      end else begin
        $display("[%0t] FAIL  Q=%b (exp %b)  %s", $time, Q, exp, msg);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("tb_shift_reg4.vcd");
    $dumpvars(0, tb_shift_reg4);

    rst_n = 1'b1; load = 1'b0; data_in = 4'b0000;
    #50;

    $display("\n--- T1: 异步清零（rst_n=0 立即清零，与时钟无关） ---");
    rst_n = 1'b0; #15; check(4'b0000, "  异步清零");
    rst_n = 1'b1;

    $display("\n--- T2: 同步置数（load=1，上升沿置入 1010） ---");
    load = 1'b1; data_in = 4'b1010;
    @(posedge CLK); #1; check(4'b1010, "  同步置数 1010");

    $display("\n--- T3: 循环左移（load=0，每拍左移一位） ---");
    load = 1'b0;
    @(posedge CLK); #1; check(4'b0101, "  循环左移 1 拍");
    @(posedge CLK); #1; check(4'b1010, "  循环左移 2 拍");
    @(posedge CLK); #1; check(4'b0101, "  循环左移 3 拍");
    @(posedge CLK); #1; check(4'b1010, "  循环左移 4 拍");

    $display("\n--- T4: 移位过程中同步置数（load=1 置入 1100） ---");
    load = 1'b1; data_in = 4'b1100;
    @(posedge CLK); #1; check(4'b1100, "  移位中同步置数 1100");
    load = 1'b0;
    @(posedge CLK); #1; check(4'b1001, "  置数后左移 1 拍");
    @(posedge CLK); #1; check(4'b0011, "  置数后左移 2 拍");

    $display("\n--- T5: 移位过程中异步清零 ---");
    rst_n = 1'b0; #9; check(4'b0000, "  移位中异步清零");
    rst_n = 1'b1;

    $display("\n--- T6: 清零后重新同步置数 ---");
    load = 1'b1; data_in = 4'b1001;
    @(posedge CLK); #1; check(4'b1001, "  清零后重新置数 1001");
    load = 1'b0;
    @(posedge CLK); #1; check(4'b0011, "  重新左移（1001→0011）");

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
