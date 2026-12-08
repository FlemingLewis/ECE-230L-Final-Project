`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/08/2026 09:25:40 AM
// Design Name: 
// Module Name: DFF
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module DFF(

input D,
input clk,
input rst,
output reg Q
);
initial begin
Q <= 0;
end
always @(posedge clk, posedge rst) begin
if (rst)
Q <= 0;
else
Q <= D;
end

endmodule
