module CLA4 (
    input [3:0] a, b,
    input c0,
    output [3:0] s,
    output Cout
);

    wire [3:0] g, p;
    wire t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15, t16;

    and (g[0], a[0], b[0]);
    xor (p[0], a[0], b[0]);
    and (g[1], a[1], b[1]);
    xor (p[1], a[1], b[1]);
    and (g[2], a[2], b[2]);
    xor (p[2], a[2], b[2]);
    and (g[3], a[3], b[3]);
    xor (p[3], a[3], b[3]);

    and (t1, p[0], p[1]);
    and (t2, g[0], p[1]);
    and (t4, p[0], p[1], p[2]);
    and (t5, g[0], p[1], p[2]);
    and (t6, g[1], p[2]);
    and (t8, p[0], p[1], p[2], p[3]);
    and (t9, g[0], p[1], p[2], p[3]);
    and (t10, g[1], p[2], p[3]);
    and (t11, g[2], p[3]);

    or (t3, t2, g[1]);
    or (t7, t5, t6, g[2]);
    or (t12, t9, t10, t11, g[3]);

    or (t13, g[0], c0 & p[0]);
    or (t14, t3, c0 & t1);
    or (t15, t7, c0 & t4);
    or (t16, t12, c0 & t8);

    xor (s[0], p[0], c0);
    xor (s[1], t13, p[1]);
    xor (s[2], t14, p[2]);
    xor (s[3], t15, p[3]);

    assign Cout = t16;

endmodule

module SIMD_Adder (
    input clk, c0, simd,
    input [7:0] a, b,
    output reg [7:0] s,
    output reg Cout_lo,
    output reg Cout
);

    reg [7:0] a_reg, b_reg;
    reg c0_reg, simd_reg;
    wire [3:0] s_lo, s_hi;
    wire c4, c_in_hi, c8;

    always @(posedge clk) begin
        a_reg <= a;
        b_reg <= b;
        c0_reg <= c0;
        simd_reg <= simd;
    end

    CLA4 lo (.a(a_reg[3:0]), .b(b_reg[3:0]), .c0(c0_reg), .s(s_lo), .Cout(c4));

    and (c_in_hi, c4, ~simd_reg);

    CLA4 hi (.a(a_reg[7:4]), .b(b_reg[7:4]), .c0(c_in_hi), .s(s_hi), .Cout(c8));

    always @(posedge clk) begin
        s <= {s_hi, s_lo};
        Cout_lo <= c4;
        Cout <= c8;
    end

endmodule
