module fa_using_ha (
	input logic a,b,c,
	output logic s,carry
	);

    logic s1, c1, c2; 

    half_adder ha1 (
        .a(a),
        .b(b),
        .sum(s1),
        .carry(c1)
    );

    half_adder ha2 (
        .a(s1),
        .b(c),
        .sum(s),
        .carry(c2)
    );

    assign carry = c1 | c2; 

endmodule  