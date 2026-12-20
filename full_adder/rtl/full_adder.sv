module full_adder (
	input logic a,b,c,
	output logic s,carry
	);

	assign s = a ^ b ^ c;
	assign carry = (a & b) | (b & c) | (c & a);

endmodule  
