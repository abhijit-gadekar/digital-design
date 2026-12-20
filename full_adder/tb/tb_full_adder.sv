`timescale 1ns/1ps

module tb_full_adder;

	logic a, b, c;
	logic s, carry;
	
	full_adder dut (
		.a(a),
		.b(b),
		.c(c),
		.s(s),
		.carry(carry) 
		);
	
	initial begin
		
		$dumpfile("full_adder.vcd");
		$dumpvars(0, tb_full_adder);
		$monitor("TIme = %0t a=%b b=%b c=%b s=%b carry=%b", $time, a, b, c, s, carry);
	
		a=0; b=0; c=0; #10;
		a=0; b=0; c=1; #10;
		a=0; b=1; c=0; #10;
		a=0; b=1; c=1; #10;
		a=1; b=0; c=0; #10;
		a=1; b=0; c=1; #10;
		a=1; b=1; c=0; #10;
		a=1; b=1; c=1; #10;
		
		$finish;
	
	end
	
endmodule
	
