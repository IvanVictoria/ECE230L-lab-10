module top(
    input [15:0] sw,
    input btnC,
    output [15:0] led
    );
    
    d_latch d_latch(
        .D(sw[0]),
        .En(btnC),
        .Q(led[0]),
        .notQ(led[1])
    );
    
    data_block data_block (
        .Addr(sw[7:6]),
        .En(btnC),
        .D(sw[15:8]),
        .Q(led[15:8])
    );

endmodule