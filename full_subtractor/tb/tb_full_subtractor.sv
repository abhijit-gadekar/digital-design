`timescale 1ns/1ps

module tb_full_subtractor;

	logic a, b, c;
	logic d, bw;
	
	full_subtractor dut (
		.a(a),
		.b(b),
        .c(c),
		.d(d),
		.bw(bw)
		);
	
	initial begin
		
		$dumpfile("full_subtractor.vcd");
		$dumpvars(0, tb_full_subtractor);
		$monitor("TIme = %0t a=%b b=%b c=%b d=%b bw=%b", $time, a, b, c, d, bw);
	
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
	
