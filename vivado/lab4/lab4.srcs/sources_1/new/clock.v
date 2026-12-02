`timescale 1ns / 1ns

module clock(
    input        clk,
    input        SW0,
    input        BTNU,
    input        BTND,
    input        BTNL,
    input        BTNR,
    input        BTNS,
    output reg [3:0] AN,
    output reg [7:0] Cathodes
);

    reg [16:0] cnt_ms     = 17'd0;
    reg [9:0]  cnt_1000ms = 10'd0;
    reg        tick_1ms   = 1'b0;
    reg        tick_1s    = 1'b0;

    always @(posedge clk) begin
        tick_1ms <= 1'b0;
        tick_1s  <= 1'b0;
        if (BTNS) begin
            cnt_ms     <= 17'd0;
            cnt_1000ms <= 10'd0;
        end else if (cnt_ms == 17'd9) begin
            cnt_ms   <= 17'd0;
            tick_1ms <= 1'b1;
            if (cnt_1000ms == 10'd9) begin
                cnt_1000ms <= 10'd0;
                tick_1s    <= 1'b1;
            end else begin
                cnt_1000ms <= cnt_1000ms + 1'b1;
            end
        end else begin
            cnt_ms <= cnt_ms + 1'b1;
        end
    end

    reg [3:0] key_d = 4'b0000;
    wire p_min_up    = BTNU & ~key_d[0];
    wire p_min_down  = BTND & ~key_d[1];
    wire p_hour_up   = BTNL & ~key_d[2];
    wire p_hour_down = BTNR & ~key_d[3];

    always @(posedge clk)
        key_d <= {BTNR, BTNL, BTND, BTNU};

    reg [7:0] hour = 8'h00;
    reg [7:0] min  = 8'h00;
    reg [7:0] sec  = 8'h00;

    always @(posedge clk) begin
        if (BTNS) begin
            hour <= 8'h00;
            min  <= 8'h00;
            sec  <= 8'h00;
        end else begin
            if (tick_1s) begin
                if (sec == 8'h59) begin
                    sec <= 8'h00;
                    if (min == 8'h59) begin
                        min <= 8'h00;
                        if (hour == 8'h23) begin
                            hour <= 8'h00;
                        end else if (hour[3:0] == 4'd9) begin
                            hour <= {hour[7:4] + 4'd1, 4'd0};
                        end else begin
                            hour <= {hour[7:4], hour[3:0] + 4'd1};
                        end
                    end else if (min[3:0] == 4'd9) begin
                        min <= {min[7:4] + 4'd1, 4'd0};
                    end else begin
                        min <= {min[7:4], min[3:0] + 4'd1};
                    end
                end else if (sec[3:0] == 4'd9) begin
                    sec <= {sec[7:4] + 4'd1, 4'd0};
                end else begin
                    sec <= {sec[7:4], sec[3:0] + 4'd1};
                end
            end

            if (p_min_up) begin
                if (min == 8'h59)          min <= 8'h00;
                else if (min[3:0] == 4'd9) min <= {min[7:4] + 4'd1, 4'd0};
                else                       min <= {min[7:4], min[3:0] + 4'd1};
            end

            if (p_min_down) begin
                if (min == 8'h00)          min <= 8'h59;
                else if (min[3:0] == 4'd0) min <= {min[7:4] - 4'd1, 4'd9};
                else                       min <= {min[7:4], min[3:0] - 4'd1};
            end

            if (p_hour_up) begin
                if (hour == 8'h23)          hour <= 8'h00;
                else if (hour[3:0] == 4'd9) hour <= {hour[7:4] + 4'd1, 4'd0};
                else                        hour <= {hour[7:4], hour[3:0] + 4'd1};
            end

            if (p_hour_down) begin
                if (hour == 8'h00)          hour <= 8'h23;
                else if (hour[3:0] == 4'd0) hour <= {hour[7:4] - 4'd1, 4'd9};
                else                        hour <= {hour[7:4], hour[3:0] - 4'd1};
            end
        end
    end

    wire [7:0] left_val  = SW0 ? hour : min;
    wire [7:0] right_val = SW0 ? min  : sec;
    wire [3:0] d3 = left_val[7:4];
    wire [3:0] d2 = left_val[3:0];
    wire [3:0] d1 = right_val[7:4];
    wire [3:0] d0 = right_val[3:0];

    reg [1:0] scan  = 2'd0;
    reg [3:0] digit;

    always @(posedge clk) begin
        if (BTNS)
            scan <= 2'd0;
        else if (tick_1ms)
            scan <= scan + 1'b1;
    end

    always @(*) begin
        AN = ~(4'b0001 << scan);

        case (scan)
            2'd0:    digit = d0;
            2'd1:    digit = d1;
            2'd2:    digit = d2;
            default: digit = d3;
        endcase

        case (digit)
            4'd0:    Cathodes = 8'hC0;
            4'd1:    Cathodes = 8'hF9;
            4'd2:    Cathodes = 8'hA4;
            4'd3:    Cathodes = 8'hB0;
            4'd4:    Cathodes = 8'h99;
            4'd5:    Cathodes = 8'h92;
            4'd6:    Cathodes = 8'h82;
            4'd7:    Cathodes = 8'hF8;
            4'd8:    Cathodes = 8'h80;
            4'd9:    Cathodes = 8'h90;
            default: Cathodes = 8'hFF;
        endcase
    end

endmodule