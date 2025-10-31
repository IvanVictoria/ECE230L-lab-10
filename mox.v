module mox(
    input [7:0] A, B, C, D,
    input [1:0] S,
    output [7:0] Y
);

    assign Y = (S[0] == 0 && S[1] == 0) ? A :
                (S[0] == 0 && S[1] == 1) ? B :
                (S[0] == 1 && S[1] == 0) ? C : 
                (S[0] == 1 && S[1] == 1) ? D : 0;
endmodule