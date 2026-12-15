`timescale 1ns / 1ps

module simple_sar_4bit_tb;
    reg clk;
    reg rst;
    reg start;
    reg [3:0] target_vin; 
    wire comp_in;
    wire [3:0] result;
    wire done;

   
    simple_sar_4bit uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .comp_in(comp_in),
        .result(result),
        .done(done)
    );

   
    assign comp_in = (target_vin >= result) ? 1'b1 : 1'b0;

    
    always #5 clk = ~clk;

    initial begin
       
        $dumpfile("sar_wave.vcd");
        $dumpvars(0, simple_sar_4bit_tb);

       
        clk = 0;
        rst = 1;
        start = 0;
        target_vin = 4'b1010;

        
        #12 rst = 0;
        #10 start = 1;
        #10 start = 0;

        
        #60;
        $display("Target: %b | Final Result: %b | Done: %b", target_vin, result, done);
        $finish;
    end
endmodule
