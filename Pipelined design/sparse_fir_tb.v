`timescale 1ns/1ps

module sparse_fir_tb;

reg clk;
reg rst;
reg pixel_valid;
reg [7:0] pixel_in;

reg signed [7:0] h00,h02,h01,h10,h11;

wire signed [21:0] pixel_out;
wire output_valid;

integer i;

sparse_fir_top dut (
    .clk(clk),
    .rst(rst),
    .pixel_valid(pixel_valid),
    .pixel_in(pixel_in),
    .h00(h00),
    .h02(h02),
    .h01(h01),
    .h10(h10),
    .h11(h11),
    .pixel_out(pixel_out),
    .output_valid(output_valid)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    pixel_valid = 0;

    h00 = 1;
    h02 = -1;
    h01 = 2;
    h10 = 1;
    h11 = 0;

    #20 rst = 0;

    pixel_valid = 1;

    for (i = 0; i < 256; i = i + 1) begin
        pixel_in = i;
        #10;
    end

    pixel_valid = 0;

    #200 $finish;
end

always @(posedge clk) begin
    if (output_valid)
        $display("%d", pixel_out);
end

endmodule