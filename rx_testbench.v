`timescale 1ns/1ps

module rx_testbench;

reg clk;
reg rst;
reg rx;

wire [7:0] data_out;
wire rx_done;

uart_receiver uut (
    .clk(clk),
    .rst(rst),
    .rx(rx),
    .data_out(data_out),
    .rx_done(rx_done)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("uart_rx.vcd");
    $dumpvars(0, rx_testbench);

    clk = 0;
    rst = 1;
    rx = 1;

    #20;
    rst = 0;

    #10;
    rx = 0;  // Start bit

    #10;
    rx = 1;  // D0
    #10;
    rx = 0;  // D1
    #10;
    rx = 1;  // D2
    #10;
    rx = 0;  // D3
    #10;
    rx = 0;  // D4
    #10;
    rx = 1;  // D5
    #10;
    rx = 0;  // D6
    #10;
    rx = 1;  // D7

    #10;
    rx = 1;  // Stop bit

    #6;

    if (rx_done && data_out == 8'b10100101)
        $display("RX PASS: %b", data_out);
    else
        $display("RX FAIL: %b", data_out);

    $finish;
end

endmodule
