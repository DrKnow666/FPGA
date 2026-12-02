`timescale 1ns / 1ns
module tb_shift;

reg  BTNS = 1'b1;
reg  BTNU;
reg  SW1;
wire LED1;
wire LED2;
wire LED3;
wire LED4;
wire LED5;
wire LED6;
wire LED7;
wire LED0;

shift uut(
.BTNU(BTNU), .BTNS(BTNS), .SW1(SW1),
.LED0(LED0), .LED1(LED1), .LED2(LED2), .LED3(LED3),
.LED4(LED4), .LED5(LED5), .LED6(LED6), .LED7(LED7)
);

always #2 BTNS = ~BTNS;

initial begin : stim
    reg [24:0] v;
    integer k;

    BTNU = 1'b0;
    SW1  = 1'b0;

    @(negedge BTNS); BTNU = 1'b1;
    @(posedge BTNS); #1; BTNU = 1'b0;

    v = 25'b0010101101011100010101100;
    for (k = 24; k >= 0; k = k - 1) begin
        @(negedge BTNS); SW1 = v[k];
        @(posedge BTNS);
    end

    @(negedge BTNS);

    $stop;
end
endmodule
