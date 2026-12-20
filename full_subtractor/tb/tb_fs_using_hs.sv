`timescale 1ns/1ps

module tb_fs_using_hs;

	logic a, b, c;
	logic d, bw;
	
	fs_using_hs dut (
		.a(a),
		.b(b),
		.c(c),
		.d(d),
		.bw(bw) 
		);
	
	initial begin
		
		$dumpfile("fs_using_hs.vcd");
		$dumpvars(0, tb_fs_using_hs);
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
	
