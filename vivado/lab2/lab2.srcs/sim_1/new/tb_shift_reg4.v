`timescale 1ns/1ns
module tb_shift_reg4;
    reg  BTNC, BTNU, SW7;
    reg  SW1, SW2, SW3, SW4;
    wire LD0, LD1, LD2, LD3;

    shift_reg4 u(
        .BTNC(BTNC), .BTNU(BTNU), .SW7(SW7),
        .SW1(SW1), .SW2(SW2), .SW3(SW3), .SW4(SW4),
        .LD0(LD0), .LD1(LD1), .LD2(LD2), .LD3(LD3)
    );

    always #5 BTNC = ~BTNC;

    initial begin
        BTNC = 0; BTNU = 0; SW7 = 0;
        SW1 = 0; SW2 = 0; SW3 = 0; SW4 = 0;

        #12 BTNU = 1;

        #10 SW7 = 1; SW1 = 1; SW2 = 1; SW3 = 0; SW4 = 1;
        #10 SW7 = 0;

        #40;
        BTNU = 0; #10 BTNU = 1;
        #20 $finish;
    end

    initial $monitor("t=%0t BTNC=%b BTNU=%b SW7=%b SW=%b%b%b%b LD=%b%b%b%b",
                     $time, BTNC, BTNU, SW7, SW4, SW3, SW2, SW1,
                     LD3, LD2, LD1, LD0);
endmodule