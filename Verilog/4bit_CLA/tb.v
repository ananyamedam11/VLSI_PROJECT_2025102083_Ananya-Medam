// `timescale 1ns / 1ps
`include "design.v"
module CLA_Adder_tb;

    // Testbench signals
    reg clk;                   // Clock signal
    reg c0;                    // Initial carry input
    reg [3:0] a, b;            // Inputs to the adder
    wire [3:0] s;              // Sum output
    wire Cout;                 // Carry-out output
    CLA_Adder fn (
        .clk(clk),
        .c0(c0),
        .a(a),
        .b(b),
        .s(s),
        .Cout(Cout)
    );
    initial begin
        clk = 0;
         // 50 MHz clock
    end
    initial forever #5 clk = ~clk;
    initial begin
        #2
         a = 4'b0000; b = 4'b0000; c0 = 0;
         #20; 
         a = 4'b0001; b = 4'b0010; c0 = 0; 
         #20;
         a = 4'b1010; b = 4'b0101; c0 = 1; 
         #20;
         a = 4'b1111; b = 4'b1111; c0 = 0; 
         #20;
         a = 4'b1100; b = 4'b0011; c0 = 1; 
         #20;
         a = 4'b1001; b = 4'b0110; c0 = 0; 
         #20;
         a = 4'b0000; b = 4'b0000; c0 = 0; 
         #20;
         a = 4'b0111; b = 4'b0001; c0 = 0; 
        /*a = 4'b0001; b = 4'b0111; c0 = 0;
        #20; 
        a = 4'b0001; b = 4'b0001; c0 = 0; 
        #20;
        a = 4'b1010; b = 4'b1010; c0 = 0; 
        #20;
        a = 4'b1011; b = 4'b0010; c0 = 0; 
        #20;
        a = 4'b0010; b = 4'b0011; c0 = 0; 
        #20;
        a = 4'b0100; b = 4'b0100; c0 = 0; 
        #20;
        a = 4'b1100; b = 4'b0111; c0 = 0; 
        #20;
        a = 4'b0111; b = 4'b0111; c0 = 0; 
        #20;*/
        #20 $finish;
    end
    // initial 
    initial begin
    $dumpfile("add.vcd");
    $dumpvars(0,CLA_Adder_tb);
    end
endmodule
    
