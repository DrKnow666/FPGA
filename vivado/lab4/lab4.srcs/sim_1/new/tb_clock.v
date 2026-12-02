`timescale 1ps / 1ps

module tb_clock;

    reg        clk;
    reg        SW0;
    reg        BTNU;
    reg        BTND;
    reg        BTNL;
    reg        BTNR;
    reg        BTNS;
    wire [3:0] AN;
    wire [7:0] Cathodes;

    clock uut (
        .clk      (clk),
        .SW0      (SW0),
        .BTNU     (BTNU),
        .BTND     (BTND),
        .BTNL     (BTNL),
        .BTNR     (BTNR),
        .BTNS     (BTNS),
        .AN       (AN),
        .Cathodes (Cathodes)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    function [3:0] seg2digit;
        input [7:0] seg;
        begin
            case (seg)
                8'hC0: seg2digit = 4'd0;
                8'hF9: seg2digit = 4'd1;
                8'hA4: seg2digit = 4'd2;
                8'hB0: seg2digit = 4'd3;
                8'h99: seg2digit = 4'd4;
                8'h92: seg2digit = 4'd5;
                8'h82: seg2digit = 4'd6;
                8'hF8: seg2digit = 4'd7;
                8'h80: seg2digit = 4'd8;
                8'h90: seg2digit = 4'd9;
                default: seg2digit = 4'hF;
            endcase
        end
    endfunction

    reg [3:0] digit3 = 4'd0;
    reg [3:0] digit2 = 4'd0;
    reg [3:0] digit1 = 4'd0;
    reg [3:0] digit0 = 4'd0;

    always @(AN) begin
        #1;
        case (AN)
            4'b1110: digit0 = seg2digit(Cathodes);
            4'b1101: digit1 = seg2digit(Cathodes);
            4'b1011: digit2 = seg2digit(Cathodes);
            4'b0111: digit3 = seg2digit(Cathodes);
            default: ;
        endcase
    end

    task press;
        input [4:0] b;
        begin
            @(negedge clk);
            {BTNS, BTNR, BTNL, BTND, BTNU} = b;
            repeat (4) @(negedge clk);
            {BTNS, BTNR, BTNL, BTND, BTNU} = 5'b00000;
            repeat (93) @(negedge clk);
        end
    endtask

    initial begin
        SW0  = 1'b0;
        BTNU = 1'b0;
        BTND = 1'b0;
        BTNL = 1'b0;
        BTNR = 1'b0;
        BTNS = 1'b0;

        #3900000;

        SW0 = 1'b1;
        #2000;

        press(5'b00001);
        press(5'b00010);
        press(5'b00100);
        press(5'b01000);
        press(5'b10000);

        #2000;

        $finish;
    end

endmodule
