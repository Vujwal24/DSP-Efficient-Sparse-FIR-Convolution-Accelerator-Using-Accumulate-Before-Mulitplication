module controller (

    input clk,
    input rst,
    input pixel_valid,

    output reg [4:0] row_counter,
    output reg [4:0] col_counter,

    output shift_valid,
    output write_sel,

    output window_valid
);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        row_counter <= 0;
        col_counter <= 0;
    end
    else if (pixel_valid) begin
        if (col_counter == 15) begin
            col_counter <= 0;
            row_counter <= row_counter + 1;
        end else begin
            col_counter <= col_counter + 1;
        end
    end
end

assign shift_valid = pixel_valid;
assign write_sel   = row_counter[0];

// FIXED condition
assign window_valid =
        (row_counter >= 2) &&
        (col_counter >= 2) &&
        (col_counter < 14);

endmodule