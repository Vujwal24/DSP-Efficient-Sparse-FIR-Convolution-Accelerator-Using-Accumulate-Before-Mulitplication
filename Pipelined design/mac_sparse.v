module mac_sparse (
    input clk,
    input rst,

    input signed [8:0] pre1, pre2, pre3, pre4, pre5,
    input signed [7:0] h00, h02, h01, h10, h11,

    output reg signed [21:0] result
);

// Stage 1
reg signed [8:0] p1,p2,p3,p4,p5;

always @(posedge clk or posedge rst) begin
    if (rst)
        {p1,p2,p3,p4,p5} <= 0;
    else begin
        p1<=pre1; p2<=pre2; p3<=pre3; p4<=pre4; p5<=pre5;
    end
end

// Stage 2
reg signed [17:0] m1,m2,m3,m4,m5;

always @(posedge clk or posedge rst) begin
    if (rst)
        {m1,m2,m3,m4,m5} <= 0;
    else begin
        m1<=p1*h00;
        m2<=p2*h02;
        m3<=p3*h01;
        m4<=p4*h10;
        m5<=p5*h11;
    end
end

// Stage 3
reg signed [18:0] s1,s2;

always @(posedge clk or posedge rst) begin
    if (rst)
        {s1,s2} <= 0;
    else begin
        s1 <= m1 + m2;
        s2 <= m3 + m4;
    end
end

// Stage 4
reg signed [19:0] s3;

always @(posedge clk or posedge rst) begin
    if (rst)
        s3 <= 0;
    else
        s3 <= s1 + s2;
end

// Stage 5
always @(posedge clk or posedge rst) begin
    if (rst)
        result <= 0;
    else
        result <= s3 + m5;
end

endmodule