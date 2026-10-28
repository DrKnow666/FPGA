`timescale 1ns / 1ps

module tb_display_7seg;

  reg         CLK;
  reg         SW_in;
  wire [10:0] display_out;

  display_7seg uut (
    .CLK        (CLK),
    .SW_in      (SW_in),
    .display_out(display_out)
  );

  defparam uut.T1MS = 20;

  initial CLK = 1'b0;
  always #10 CLK = ~CLK;

  integer errors = 0;

  task check_state;
    input [2:0]  exp_sel;
    input [10:0] exp_out;
    begin
      if (uut.sel === exp_sel && display_out === exp_out) begin
        $display("[%0t] PASS  sel=%0d  display_out=%b",
                 $time, uut.sel, display_out);
      end else begin
        $display("[%0t] FAIL  sel=%0d (exp %0d)  display_out=%b (exp %b)",
                 $time, uut.sel, exp_sel, display_out, exp_out);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("tb_display_7seg.vcd");
    $dumpvars(0, tb_display_7seg);

    SW_in = 1'b0;
    #200;

    $display("\n--- Test 1: SW_in = 0 ---");
    wait(uut.sel == 3'd0); @(posedge CLK); #1; check_state(3'd0, 11'b0111_1001111);
    wait(uut.sel == 3'd1); @(posedge CLK); #1; check_state(3'd1, 11'b1011_0010010);
    wait(uut.sel == 3'd2); @(posedge CLK); #1; check_state(3'd2, 11'b1101_0000110);
    wait(uut.sel == 3'd3); @(posedge CLK); #1; check_state(3'd3, 11'b1110_1001100);

    $display("\n--- Test 2: SW_in = 1 ---");
    @(posedge CLK); SW_in = 1'b1; #100;

    wait(uut.sel == 3'd0); @(posedge CLK); #1; check_state(3'd0, 11'b1110_1001111);
    wait(uut.sel == 3'd1); @(posedge CLK); #1; check_state(3'd1, 11'b1101_0010010);
    wait(uut.sel == 3'd2); @(posedge CLK); #1; check_state(3'd2, 11'b1011_0000110);
    wait(uut.sel == 3'd3); @(posedge CLK); #1; check_state(3'd3, 11'b0111_1001100);

    $display("\n--- Test 3: Switch back SW_in = 0 ---");
    @(posedge CLK); SW_in = 1'b0; #100;

    wait(uut.sel == 3'd0); @(posedge CLK); #1; check_state(3'd0, 11'b0111_1001111);

    $display("\n============================");
    if (errors == 0)
      $display("===  ALL TESTS PASSED  ===");
    else
      $display("===  %0d TEST(S) FAILED  ===", errors);
    $display("============================\n");
    $finish;
  end

  initial begin
    #1_000_000;
    $display("ERROR: Testbench timeout!");
    $finish;
  end

endmodule