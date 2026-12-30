`timescale 1ns/1ps

module uart_testbench;

reg clk;
reg rst;
reg tx_start;
reg [7:0] data_in;

wire tx;
wire tx_done;

uart_design uut (
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .data_in(data_in),
    .tx(tx),
    .tx_done(tx_done)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $dumpfile("uart_tx.vcd");
    $dumpvars(0, uart_tx_tb);

    clk = 0;
    rst = 1;
    tx_start = 0;
    data_in = 0;

    #20;
    rst = 0;

    // Send 8-bit data
    data_in = 8'b10100101;
    tx_start = 1;

    #10;
    tx_start = 0;

    // Wait for transmission
    #120;

    $finish;
end

initial begin
    $monitor("Time=%0t tx=%b done=%b",
             $time, tx, tx_done);
end

endmodule
