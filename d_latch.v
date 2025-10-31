module d_latch(
    input D, En,
    output reg Q,
    output notQ
);
    always @(*) begin
        if (En)
            Q <= D;
    end
    
    assign notQ = ~Q;
    
endmodule