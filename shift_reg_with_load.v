`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/24/2025 05:52:28 PM
// Design Name: 
// Module Name: shift_reg_with_load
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

module shift_reg_with_load #(parameter N=4)
(
input    wire            clk,
input    wire            rst_n,   //serial input for register
input    wire            PI,
input    wire            load,
output   wire [N-1:0]    q,
output   wire            SO   //serial output 

);
 reg [N-1:0]q_reg,q_next;
 
always@(posedge clk, negedge rst_n )								   
	begin
	  if(!rst_n)
	    begin
		  q_reg=0;
		end
	  else
        begin	  
          q_reg<=q_next;
		end   
    end 	


always@(*)
  begin
    if(load)
	  begin
	    q_next=PI;	 //parallel load 
	  end
    else 
	  begin 
	    q_next={PI,q_reg[N-1:1]};  //shift right
	  end
  
  end
  
  assign SO=q_reg[0];
  assign q=q_reg;
  
  endmodule