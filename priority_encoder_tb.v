`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/09/2025 10:26:22 PM
// Design Name: 
// Module Name: priority_encoder_tb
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

module priority_encoder_tb;
reg  [3:0] x_tb;
wire [1:0] y_dut;
reg  [1:0] y_expected;


priority_encoder DUT(.x(x_tb),
                     .y(y_dut) 
                       
 );
integer i;
initial  
 begin 
  
  for(i=0 ; i < 1000 ; i = i+1 )
    begin 
     x_tb = $random;
	casex(x_tb)
	 4'b1xxx:y_expected=3;
	 4'b01xx:y_expected=2;
	 4'b001x:y_expected=1;
	 4'b000x:y_expected=0;
	 endcase
     #10;
	 if(y_dut != y_expected)
	   begin 
	    $display("Error");
		$stop;
		end 
    end
    $stop;	
 end 

initial $monitor("x_tb = %b,y_dut = %b,y_expected = %b",x_tb,y_dut,y_expected);
endmodule 