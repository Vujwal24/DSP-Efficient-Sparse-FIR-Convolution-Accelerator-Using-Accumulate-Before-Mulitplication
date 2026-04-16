module line_buffer (
    input clk,
    input rst,
    input shift_valid,
    input write_sel,
    input [7:0] pixel_in,

    output [7:0] d0, d1, d2
);

reg [7:0] line0 [0:15];
reg [7:0] line1 [0:15];
reg [4:0] col;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        col <= 0;
    end else if (shift_valid) begin
        col <= (col == 15) ? 0 : col + 1;

        if (write_sel == 0)
            line0[col] <= pixel_in;
        else
            line1[col] <= pixel_in;
    end
end

assign d0 = pixel_in;
assign d1 = (write_sel == 0) ? line1[col] : line0[col];
assign d2 = (write_sel == 0) ? line0[col] : line1[col];

endmodule