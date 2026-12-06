module top_module (
    input [99:0] a,
    input [99:0] b,
    input cin,
    output [99:0] cout,
    output [99:0] sum
);

    assign {cout[0], sum[0]} = a[0] + b[0] + cin;

    genvar i;

    generate
        for (i = 1; i < 100; i = i + 1) begin : adder
            assign {cout[i], sum[i]} = a[i] + b[i] + cout[i-1];
        end
    endgenerate

endmodule
