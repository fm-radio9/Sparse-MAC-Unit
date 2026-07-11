`timescale 1ns/1ps
module mac_unit #(parameter WIDTH=8)
(input clk,reset,enable,
input [WIDTH-1:0] data,weight,
output reg [2*WIDTH-1:0] acc);

always @(posedge clk or posedge reset)
begin
    if(reset)
        acc <= 0;

    else if(enable)
        acc <= acc + (data * weight);
end

endmodule