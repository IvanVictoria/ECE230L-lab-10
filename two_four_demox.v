module two_four_demox(
    input [7:0] In, 
    input [1:0] S, 
    output [7:0] Y0, Y1, Y2, Y3
);

    assign Y0 = (S[0] == 0 && S[1] == 0) ? In : 0;
    assign Y1 = (S[0] == 0 && S[1] == 1) ? In : 0;
    assign Y2 = (S[0] == 1 && S[1] == 0) ? In : 0;
    assign Y3 = (S[0] == 1 && S[1] == 1) ? In : 0;

endmodule
