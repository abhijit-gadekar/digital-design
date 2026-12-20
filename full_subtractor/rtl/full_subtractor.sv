module full_subtractor (
    input logic a, b, c,
    output logic d, bw
);

    assign d = a ^ b ^ c; 
    assign bw = ~a & b | ~a & c | b & c;

endmodule