module parallel_adder (
    input logic [3:0] a, b,
    input logic cin,
    output logic [3:0] s,
    output logic cout
);

    logic c0, c1, c2, c3;

    fa_using_ha fa0 (
        .a(a[0]),
        .b(b[0]),
        .c(cin),
        .s(s[0]),
        .carry(c0)
    );

    fa_using_ha fa1 (
        .a(a[1]),
        .b(b[1]),
        .c(c0),
        .s(s[1]),
        .carry(c1)
    );

    fa_using_ha fa2 (
        .a(a[2]),
        .b(b[2]),
        .c(c1),
        .s(s[2]),
        .carry(c2)
    );

    fa_using_ha fa3 (
        .a(a[3]),
        .b(b[3]),
        .c(c2),
        .s(s[3]),
        .carry(c3)
    );

    assign cout = c3;

endmodule











