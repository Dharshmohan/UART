`timescale 1ns/1ps

module loopback_tb;

reg clk;
reg rst;
reg tx_start;
reg [7:0] data_in;

wire tx;
wire tx_done;
wire [7:0] data_out;
wire rx_done;

// Transmitter
uart_design transmitter (
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .data_in(data_in),
    .tx(tx),
    .tx_done(tx_done)
);

// Receiver
uart_receiver receiver (
    .clk(clk),
    .rst(rst),
    .rx(tx),
    .data_out(data_out),
    .rx_done(rx_done)
);

// Clock
always #5 clk = ~clk;

initial begin
    $dumpfile("loopback.vcd");
    $dumpvars(0, loopback_tb);

    clk = 0;
    rst = 1;
    tx_start = 0;
    data_in = 0;

    #20;
    rst = 0;

    data_in = 8'b10100101;
    tx_start = 1;

    #10;
    tx_start = 0;

    wait(rx_done == 1);
    #1;

    $display("TX Data = %b", data_in);
    $display("RX Data = %b", data_out);

    if (data_in == data_out)
        $display("LOOPBACK PASS");
    else
        $display("LOOPBACK FAIL");

    $finish;
end

endmodule
