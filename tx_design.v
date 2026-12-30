`timescale 1ns/1ps
module uart_design(
    input clk,
    input rst,
    input tx_start,
    input [7:0] data_in,
    output reg tx,
    output reg tx_done
);

reg [9:0] shift_reg;
reg [3:0] count;
reg busy;

always @(posedge clk) begin
    if (rst) begin
        tx <= 1'b1;
        tx_done <= 1'b0;
        count <= 0;
        busy <= 0;
        shift_reg <= 10'b1111111111;
    end
    else begin
        tx_done <= 1'b0;

        if (tx_start && !busy) begin
            shift_reg <= {1'b1, data_in, 1'b0};
            count <= 0;
            busy <= 1;
        end
        else if (busy) begin
            tx <= shift_reg[0];
            shift_reg <= shift_reg >> 1;

            if (count == 9) begin
                busy <= 0;
                tx_done <= 1'b1;
            end
            else begin
                count <= count + 1;
            end
        end
    end
end

endmodule
