`include "simd_design.v"
module SIMD_Adder_tb;

    reg clk, c0, simd;
    reg [7:0] a, b;
    wire [7:0] s;
    wire Cout_lo, Cout;

    SIMD_Adder fn (
        .clk(clk),
        .c0(c0),
        .simd(simd),
        .a(a),
        .b(b),
        .s(s),
        .Cout_lo(Cout_lo),
        .Cout(Cout)
    );

    initial clk = 0;
    initial forever #5 clk = ~clk;

    initial begin
        #2
        simd = 0; a = 8'h00; b = 8'h00; c0 = 0;
        #20;
        simd = 0; a = 8'h0F; b = 8'h01; c0 = 0;
        #20;
        simd = 0; a = 8'h3C; b = 8'h25; c0 = 0;
        #20;
        simd = 0; a = 8'hFF; b = 8'h00; c0 = 1;
        #20;
        simd = 0; a = 8'hA5; b = 8'h5A; c0 = 0;
        #20;
        simd = 1; a = 8'h0F; b = 8'h01; c0 = 0;
        #20;
        simd = 1; a = 8'h3C; b = 8'h25; c0 = 0;
        #20;
        simd = 1; a = 8'hFF; b = 8'h00; c0 = 1;
        #20;
        simd = 1; a = 8'h97; b = 8'h68; c0 = 0;
        #20;
        #20 $finish;
    end

    initial begin
        $dumpfile("simd.vcd");
        $dumpvars(0, SIMD_Adder_tb);
    end

    initial begin
        $monitor("t=%0t simd=%b a=%h b=%h c0=%b | s=%h Cout_lo=%b Cout=%b", $time, simd, a, b, c0, s, Cout_lo, Cout);
    end

endmodule
