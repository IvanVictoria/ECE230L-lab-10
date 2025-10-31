module eight_bit_d_latch(
    input [7:0] D,
    input En,
    output reg [7:0] Q
    );
    always @(*) begin
        if (En)
            Q <= D;
    end
endmodule
