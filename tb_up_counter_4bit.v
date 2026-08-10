`timescale 1ns/1ps

module tb_up_counter_4bit;

    reg clk;
    reg reset;

    wire [3:0] Q;

    // Instantiate 4-bit up counter
    up_counter_4bit uut (
        .clk   (clk),
        .reset (reset),
        .Q     (Q)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk   = 1'b0;
        reset = 1'b1;

        $display("Time\tReset\tQ");

        $monitor("%0t\t%b\t%b", $time, reset, Q);

        // Reset counter
        #10;
        reset = 1'b0;

        // Allow counter to count
        #160;

        $finish;
    end

endmodule