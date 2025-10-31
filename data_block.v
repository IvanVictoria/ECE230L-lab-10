module data_block(
    input [1:0] Addr,
    input En,
    input [7:0] D,
    output [7:0] Q
    );
        wire [7:0] D0, D1, D2, D3;
        wire Y0, Y1, Y2, Y3;
        wire [7:0] reg0, reg1, reg2, reg3;
        
        two_four_demox data_demox (
            .In(D),
            .S(Addr),
            .Y0(D0),
            .Y1(D1),
            .Y2(D2),
            .Y3(D3)
        );
        
        demox enable_demox (
            .S(Addr),
            .In(En),
            .Y0(Y0),
            .Y1(Y1),
            .Y2(Y2),
            .Y3(Y3)
        );
        
        eight_bit_d_latch eight_bit_d_latch_0(
            .En(Y0),
            .D(D0),
            .Q(reg0)
        );
 
        eight_bit_d_latch eight_bit_d_latch_1(
            .En(Y1),
            .D(D1),
            .Q(reg1)        
        );
        
        eight_bit_d_latch eight_bit_d_latch_2(
            .En(Y2),
            .D(D2),
            .Q(reg2) 
        );
        
        eight_bit_d_latch eight_bit_d_latch_3(
            .En(Y3),
            .D(D3),
            .Q(reg3) 
        );
        
        mox output_mox (
            .S(Addr),
            .A(reg0),
            .B(reg1),
            .C(reg2),
            .D(reg3),
            .Y(Q)
        );
endmodule
