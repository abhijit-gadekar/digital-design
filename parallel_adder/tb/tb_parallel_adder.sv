`timescale 1ns/1ps

module tb_parallel_adder;

    logic [3:0] a, b;
    logic cin;
    logic [3:0] s;
    logic cout;
    logic [4:0] expected;

    parallel_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .s(s),
        .cout(cout)
    );

    initial begin

        $dumpfile("parallel_adder.vcd");
        $dumpvars(0, tb_parallel_adder);

        $monitor("Time=%0t A=%b B=%b Cin=%b s=%b Cout=%b", $time, a, b, cin, s, cout);

        for (int i=0;i<512 ;i++) begin
            {cin,a,b}= i[8:0];
            #10;
            expected =cin + a + b;
            if ({cout,s} == expected)
                $display("Test Pass");
            else
                $display("FAIL");
        end
        $finish;
    end

endmodule