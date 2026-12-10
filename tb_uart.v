`timescale 1ns/1ps

module tb_uart;
    localparam integer CLKS_PER_BIT = 16;

    reg clk = 1'b0;
    reg rst = 1'b1;
    reg tx_start = 1'b0;
    reg [7:0] tx_data = 8'h00;
    wire tx;
    wire tx_busy;
    wire tx_done;
    wire [7:0] rx_data;
    wire rx_valid;

    always #5 clk = ~clk;

    uart_tx #(.CLKS_PER_BIT(CLKS_PER_BIT)) uut_tx (
        .clk(clk), .rst(rst), .tx_start(tx_start),
        .tx_data(tx_data), .tx(tx), .tx_busy(tx_busy), .tx_done(tx_done)
    );

    uart_rx #(.CLKS_PER_BIT(CLKS_PER_BIT)) uut_rx (
        .clk(clk), .rst(rst), .rx(tx), .rx_data(rx_data), .rx_valid(rx_valid)
    );

    initial begin
        $dumpfile("uart.vcd");
        $dumpvars(0, tb_uart);

        repeat (4) @(posedge clk);
        rst = 1'b0;
        repeat (4) @(posedge clk);

        tx_data = 8'hA5;
        tx_start = 1'b1;
        @(posedge clk);
        tx_start = 1'b0;

        wait (rx_valid);
        if (rx_data === 8'hA5)
            $display("PASS: UART loopback received 0x%02h", rx_data);
        else
            $display("FAIL: expected 0xA5, received 0x%02h", rx_data);

        repeat (5) @(posedge clk);
        $finish;
    end

    initial begin
        #10000;
        $display("TIMEOUT");
        $finish;
    end
endmodule
