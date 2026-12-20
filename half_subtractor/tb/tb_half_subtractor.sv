`timescale 1ns/1ps

module tb_half_subtractor;

	logic a, b;
	logic d, bw;
	
	half_subtractor dut (
		.a(a),
		.b(b),
		.d(d),
		.bw(bw) 
		);
	
	initial begin
		
		$dumpfile("half_subtractor.vcd");
		$dumpvars(0, tb_half_subtractor);
		$monitor("TIme = %0t a=%b b=%b d=%b b=%b", $time, a, b, d, bw);
	
		a=0; b=0; #10;
		a=0; b=1; #10;
		a=1; b=0; #10;
		a=1; b=1; #10;
		
		$finish;
	
	end
	
endmodule
	
