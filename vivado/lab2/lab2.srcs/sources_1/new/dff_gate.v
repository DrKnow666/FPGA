module dff_gate(
    input  BTNC,
    input  BTNU,
    input  BTND,
    input  SW1,
    output LD0
);
    wire clk_n, s1, r1, m, mn, s2, r2, q_int, qn_int;
    wire BTND_n, q_or;

    not (clk_n, BTNC);
    not (BTND_n, BTND);

    nand (s1, SW1, clk_n);
    nand (r1, s1, clk_n);
    nand (m,  s1, mn);
    nand (mn, r1, m);

    nand (s2, m,  BTNC);
    nand (r2, s2, BTNC);
    nand (q_int, s2, qn_int);
    nand (qn_int, r2, q_int);

    or  (q_or, BTND_n, q_int);
    and (LD0, BTNU, q_or);
endmodule