module fs_using_hs (
	input logic a, b, c,
	output logic d, bw
	);

    logic d1, bw1, bw2; 

    half_subtractor hs1 (
        .a(a),
        .b(b),
        .d(d1),
        .bw(bw1)
    );

    half_subtractor hs2 (
        .a(d1),
        .b(c),
        .d(d),
        .bw(bw2)
    );

    assign bw = bw1 | bw2; 

endmodule  