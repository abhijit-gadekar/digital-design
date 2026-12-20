module half_subtractor (
    input logic a, b,
    output logic d, bw
);

    assign d = a ^ b; 
    assign bw = ~a & b;

endmodule