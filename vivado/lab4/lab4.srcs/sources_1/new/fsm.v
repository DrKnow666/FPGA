`timescale 1ns / 1ns
module fsm(
input BTNU,
input BTNS,
input SW1,
output LED0,
output LED5,
output LED6,
output LED7
);
parameter S0 = 3'd0;
parameter S1 = 3'd1;
parameter S2 = 3'd2;
parameter S3 = 3'd3;
parameter S4 = 3'd4;
parameter S5 = 3'd5;
parameter S6 = 3'd6;
reg [2:0] state;
reg [2:0] next_state;
always @(posedge BTNS or posedge BTNU) begin
if (BTNU) begin
state <= S0;
end else begin
state <= next_state;
end
end
always @(*) begin
case (state)
S0: next_state = SW1 ? S1 : S0;
S1: next_state = SW1 ? S1 : S2;
S2: next_state = SW1 ? S3 : S0;
S3: next_state = SW1 ? S1 : S4;
S4: next_state = SW1 ? S5 : S0;
S5: next_state = SW1 ? S6 : S4;
S6: next_state = SW1 ? S1 : S2;
default: next_state = S0;
endcase
end
assign LED0 = (state == S6);
assign LED5 = state[0];
assign LED6 = state[1];
assign LED7 = state[2];
endmodule
