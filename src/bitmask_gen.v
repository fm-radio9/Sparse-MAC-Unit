`timescale 1ns/1ps
module bitmask_gen
(input clk, reset, skip,
output reg [3:0] bitmask);

always @(posedge clk or posedge reset)
begin
    if(reset)
        bitmask <= 4'b1111;
    else
        bitmask <= {bitmask[2:0], ~skip};
end

endmodule