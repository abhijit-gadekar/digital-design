module four_bit_even_parity (
	input logic b0,
	input logic b1,
	input logic b2,
	input logic b3,
	output logic p0
	);

	assign p0 = b0 ^ b1 ^ b2 ^ b3;
endmodule
