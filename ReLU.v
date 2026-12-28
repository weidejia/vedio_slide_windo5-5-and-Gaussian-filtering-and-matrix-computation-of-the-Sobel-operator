`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/28 21:26:24
// Design Name: 
// Module Name: ReLU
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


module ReLU#(
    parameter DATAW = 17

)(
    input  wire             i_clk   ,

    input  wire             i_hs    ,
    input  wire[DATAW-1:0]  i_data  ,
    
    output reg [DATAW-1:0]  o_data  ,
    output reg              o_hs
    );
    
    always @(posedge i_clk)begin//只取正不取负数
    if(!o_data[DATAW-1])
        o_data<=0;
    else
        o_data<=i_data;
    end

    always @(posedge i_clk)begin
    o_hs<=i_hs;
    end
endmodule
