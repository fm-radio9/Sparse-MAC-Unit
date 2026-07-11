`timescale 1ns/1ps
module zdu #(parameter WIDTH=8)
(input  [WIDTH-1:0] data,weight,
output skip);

assign skip = (data==0) || (weight==0);

endmodule