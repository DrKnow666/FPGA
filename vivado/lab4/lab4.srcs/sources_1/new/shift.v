`timescale 1ns / 1ns
module shift(
input BTNU,
input BTNS,
input SW1,
output LED0,
output LED1,
output LED2,
output LED3,
output LED4,
output LED5,
output LED6,
output LED7
);

reg [6:0] sr;

always @(posedge BTNS or posedge BTNU) begin
    if (BTNU) begin
        sr <= 7'd0;
    end else begin
        sr <= {sr[5:0], SW1};
    end
end

assign LED0 = (sr[5:0] == 6'b101011);
assign LED1 = sr[0];
assign LED2 = sr[1];
assign LED3 = sr[2];
assign LED4 = sr[3];
assign LED5 = sr[4];
assign LED6 = sr[5];
assign LED7 = sr[6];

endmodule
