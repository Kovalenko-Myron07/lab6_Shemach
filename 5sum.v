module fivebitsum (Ain, Bin, Cinfive, Sout, Coutfive);
    input [4:0] Ain, Bin;
    input Cinfive;
    output [4:0] Sout;
    output Coutfive;

    wire [4:0] C; 

    onebitsum sum1(Ain[0], Bin[0], Sout[0], Cinfive, C[0]);
    onebitsum sum2(Ain[1], Bin[1], Sout[1], C[0], C[1]);
    onebitsum sum3(Ain[2], Bin[2], Sout[2], C[1], C[2]);
    onebitsum sum4(Ain[3], Bin[3], Sout[3], C[2], C[3]);
    onebitsum sum5(Ain[4], Bin[4], Sout[4], C[3], C[4]);

    assign Coutfive = C[4];

endmodule