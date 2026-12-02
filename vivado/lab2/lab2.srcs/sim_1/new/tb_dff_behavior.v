`timescale 1ns/1ns
module tb_dff_behavior;
    reg  BTNC, BTNU, BTND, SW1;
    wire LD0;

    dff_behavior u(
        .BTNC(BTNC), .BTNU(BTNU), .BTND(BTND),
        .SW1(SW1), .LD0(LD0)
    );

    always #5 BTNC = ~BTNC;

    initial begin
        BTNC = 0; BTNU = 0; BTND = 1; SW1 = 0;
        #12 BTNU = 1;
        #10 SW1 = 1; #10 SW1 = 0; #10 SW1 = 1;
        #20 BTND = 0; #10 BTND = 1;
        #20 $finish;
    end

    initial $monitor("t=%0t BTNC=%b BTNU=%b BTND=%b SW1=%b LD0=%b",
                     $time, BTNC, BTNU, BTND, SW1, LD0);
endmodule