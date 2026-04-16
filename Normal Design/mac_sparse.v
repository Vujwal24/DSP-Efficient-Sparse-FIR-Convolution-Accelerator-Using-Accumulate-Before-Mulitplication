module mac_sparse (
    input signed [8:0] pre1, pre2, pre3, pre4, pre5,
    input signed [7:0] h00, h02, h01, h10, h11,
    output signed [21:0] result
);

assign result =
      pre1 * h00 +
      pre2 * h02 +
      pre3 * h01 +
      pre4 * h10 +
      pre5 * h11;

endmodule
