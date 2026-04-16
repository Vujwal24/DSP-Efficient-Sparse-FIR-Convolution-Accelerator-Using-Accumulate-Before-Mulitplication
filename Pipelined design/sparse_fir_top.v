module sparse_fir_top (

    input clk,
    input rst,
    input pixel_valid,
    input [7:0] pixel_in,

    input signed [7:0] h00,h02,h01,h10,h11,

    output signed [21:0] pixel_out,
    output output_valid
);

wire [4:0] row,col;
wire shift_valid, write_sel, window_valid;

wire [7:0] d0,d1,d2;
wire [7:0] w00,w01,w02,w10,w11,w12,w20,w21,w22;
wire [8:0] pre1,pre2,pre3,pre4,pre5;

controller ctrl (
    .clk(clk), .rst(rst), .pixel_valid(pixel_valid),
    .row_counter(row), .col_counter(col),
    .shift_valid(shift_valid),
    .write_sel(write_sel),
    .window_valid(window_valid)
);

line_buffer lb (
    .clk(clk), .rst(rst),
    .shift_valid(shift_valid),
    .write_sel(write_sel),
    .pixel_in(pixel_in),
    .d0(d0), .d1(d1), .d2(d2)
);

window_3x3 win (
    .clk(clk), .rst(rst),
    .shift_valid(shift_valid),
    .d0(d0), .d1(d1), .d2(d2),
    .w00(w00), .w01(w01), .w02(w02),
    .w10(w10), .w11(w11), .w12(w12),
    .w20(w20), .w21(w21), .w22(w22)
);

sparse_preadd pre (
    .w00(w00), .w01(w01), .w02(w02),
    .w10(w10), .w11(w11), .w12(w12),
    .w20(w20), .w21(w21), .w22(w22),
    .pre1(pre1), .pre2(pre2), .pre3(pre3),
    .pre4(pre4), .pre5(pre5)
);

mac_sparse mac (
    .clk(clk), .rst(rst),
    .pre1(pre1), .pre2(pre2), .pre3(pre3),
    .pre4(pre4), .pre5(pre5),
    .h00(h00), .h02(h02), .h01(h01),
    .h10(h10), .h11(h11),
    .result(pixel_out)
);

// VALID PIPELINE
reg [4:0] vpipe;

always @(posedge clk or posedge rst) begin
    if (rst)
        vpipe <= 0;
    else
        vpipe <= {vpipe[3:0], window_valid};
end

assign output_valid = vpipe[4];

endmodule