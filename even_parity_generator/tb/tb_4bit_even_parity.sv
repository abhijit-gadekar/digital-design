`timescale 1ns/1ps

module tb_four_bit_even_parity;

	logic b0, b1, b2, b3;
	logic p0;
	
	integer i;
	
	four_bit_even_parity dut (
		.b0(b0),
		.b1(b1),
		.b2(b2),
		.b3(b3),
		.p0(p0)
		);
	
	initial begin
	
		$dumpfile("sim/four_bit_even_parity.vcd");
		$dumpvars(0, tb_four_bit_even_parity);
		
		$monitor("TIme = %0t | Input = %b%b%b%b | Parity = %b", $time, b3, b2, b1, b0, p0);
	
		for ( i=0; i < 16; i=i+1) begin
			{b3, b2, b1, b0} = i[3:0];
			#10;
		end
		
		$finish;
	end
	
endmodule
		
