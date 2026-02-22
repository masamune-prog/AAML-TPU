module PE(
    rst_n,
    clk,
    up_in,
    left_in,
    right_out,
    down_out,
    result_out
);

input clk;
input rst_n;
input signed [7:0] up_in, left_in;
output reg signed [7:0] right_out, down_out;
output signed [31:0] result_out;

reg signed [31:0] ans;

assign result_out = ans;

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        ans <= 0;
        right_out <= 0;
        down_out <= 0;
    end
    else begin
        ans <= ans + (up_in * left_in);
        right_out <= left_in;
        down_out <= up_in;
    end
end



endmodule