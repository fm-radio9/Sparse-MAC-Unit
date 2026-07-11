`timescale 1ns/1ps
module sparsity_calc
(input clk,reset,skip,
output reg [31:0] total,[31:0] zeros);

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        total <= 0;
        zeros <= 0;
    end
    else
    begin
        total <= total + 1;

        if(skip)
            zeros <= zeros + 1;
    end
end

endmodule