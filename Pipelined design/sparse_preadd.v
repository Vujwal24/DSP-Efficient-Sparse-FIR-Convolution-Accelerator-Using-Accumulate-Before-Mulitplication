module sparse_preadd (
    input [7:0] w00,w01,w02,
    input [7:0] w10,w11,w12,
    input [7:0] w20,w21,w22,

    output [8:0] pre1,pre2,pre3,pre4,pre5
);

assign pre1 = w00 + w22;
assign pre2 = w02 + w20;
assign pre3 = w01 + w21;
assign pre4 = w10 + w12;
assign pre5 = w11;

endmodule