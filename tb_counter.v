`timescale 1ns/1ps

module tb_counter;
    reg clk;
    reg rst;
    wire [3:0] count;

    counter uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    always #5 clk = ~clk; // Clock with 10ns period

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_counter);
        $display("Starting simulation...");

        clk = 0;
        rst = 1;
        #12 rst = 0;

        #100;
        $display("Finished simulation.");
        $finish;
    end
endmodule
