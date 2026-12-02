module dff_behavior(
    input  BTNC,
    input  BTNU,
    input  BTND,
    input  SW1,
    output reg LD0
);
    always @(posedge BTNC or negedge BTNU or negedge BTND)
        if (!BTNU)      LD0 <= 1'b0;
        else if (!BTND) LD0 <= 1'b1;
        else            LD0 <= SW1;
endmodule