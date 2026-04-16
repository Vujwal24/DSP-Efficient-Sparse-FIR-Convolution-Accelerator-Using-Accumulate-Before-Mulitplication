module window_3x3 (
    input clk,
    input rst,
    input shift_valid,

    input [7:0] d0, d1, d2,

    output reg [7:0] w00, w01, w02,
    output reg [7:0] w10, w11, w12,
    output reg [7:0] w20, w21, w22
);

always @(posedge clk or posedge rst) begin
    if (rst)
        {w00,w01,w02,w10,w11,w12,w20,w21,w22} <= 0;
    else if (shift_valid) begin
        w00 <= w01; w01 <= w02; w02 <= d0;
        w10 <= w11; w11 <= w12; w12 <= d1;
        w20 <= w21; w21 <= w22; w22 <= d2;
    end
end

endmodule