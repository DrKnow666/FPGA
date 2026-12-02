module shift_reg4(
    input        BTNC,
    input        BTNU,
    input        SW7,
    input        SW1,
    input        SW2,
    input        SW3,
    input        SW4,
    output reg   LD0,
    output reg   LD1,
    output reg   LD2,
    output reg   LD3
);
    always @(posedge BTNC or negedge BTNU)
        if (!BTNU)
            {LD3, LD2, LD1, LD0} <= 4'b0000;
        else if (SW7)
            {LD3, LD2, LD1, LD0} <= {SW4, SW3, SW2, SW1};
        else
            {LD3, LD2, LD1, LD0} <= {LD2, LD1, LD0, 1'b0};
endmodule