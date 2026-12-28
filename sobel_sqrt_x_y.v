`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/28 20:08:07
// Design Name: 
// Module Name: sobel_sqrt_x_y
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


module sobel_sqrt_x_y(//进行sobel 的x^2+y^2）开平方根
    input  wire        i_rest        ,
    input  wire        i_clk         ,
    
    input  wire        i_hs_sobel_x  ,  
    input  wire        i_hs_sobel_y  ,
    input  wire [18:0] i_sobel_x     ,
    input  wire [18:0] i_sobel_y     ,
    
    output wire        o_hs_sqrt     ,
    output reg  [16:0] o_sobel_sqrt  
    );
    reg [18:0] reg_sobel_x   ;
    reg [18:0] reg_sobel_y   ;
    
    reg [31:0] squ_x         ;
    reg [31:0] squ_y         ;
    
    reg [32:0] sum_x2_y2     ;
    wire[16:0] sobel_sqrt    ;

    reg [20:0] D             ;
    always @(posedge i_clk or negedge i_rest)begin//锁存数据
    if(!i_rest)begin
        reg_sobel_x<='d0;
        reg_sobel_y<='d0;
    end
    else begin
        reg_sobel_x<=i_sobel_x;
        reg_sobel_y<=i_sobel_y;
    end
    end
    
    always @(posedge i_clk)begin///相乘
    squ_x<=reg_sobel_x*reg_sobel_x;
    squ_y<=reg_sobel_y*reg_sobel_y;
    end
    
    always @(posedge i_clk)begin////相加
    sum_x2_y2<=squ_x+squ_y;
    end
    
    always @(posedge i_clk)begin
    o_sobel_sqrt<=sobel_sqrt;
    end
    
    always @(posedge i_clk)begin//hs同步延迟
    D<={D[19:0],(i_hs_sobel_x && i_hs_sobel_y)};
    end
    assign o_hs_sqrt=D[20];//hs同步延迟
cordic_0 cordic_0(///////////////////这个ip核开平方需要很多个周期，同步hs时需注意
    .aclk                     (i_clk),
    .s_axis_cartesian_tdata   (sum_x2_y2),
    .s_axis_cartesian_tvalid  (0),
    .m_axis_dout_tdata        (sobel_sqrt),
    .m_axis_dout_tvalid       ()
);
endmodule
