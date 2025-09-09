`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/09/2025 09:55:33 PM
// Design Name: 
// Module Name: priority_encoder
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
module priority_encoder(
input  wire  [3:0] x,
output reg  [1:0] y

);
always@(*)
 begin
    if(x[3])
	   y=2'b11;
	else if(x[2])
       y=2'b10;
    else if(x[1])
       y=2'b01;
    	   	   
    else 
	   y=2'b00;
 
 end 

endmodule