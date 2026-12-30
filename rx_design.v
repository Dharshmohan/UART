`timescale 1ns/1ps
module uart_receiver (
    input clk,
    input rst,
    input rx,
    output reg [7:0] data_out,
    output reg rx_done
);

reg [2:0] count;
reg [1:0] state;

always @(posedge clk) begin
    if (rst) begin
        data_out <= 0;
        rx_done <= 0;
        count <= 0;
        state <= 0;
    end
    else begin
        rx_done <= 0;

        case (state)

            0: begin
                if (rx == 0) begin
                    count <= 0;
                    state <= 1;
                end
            end

            1: begin
                data_out[count] <= rx;

                if (count == 7)
                    state <= 2;
                else
                    count <= count + 1;
            end

            2: begin
                if (rx == 1)
                    rx_done <= 1;

                state <= 0;
            end

        endcase
    end
end

endmodule
