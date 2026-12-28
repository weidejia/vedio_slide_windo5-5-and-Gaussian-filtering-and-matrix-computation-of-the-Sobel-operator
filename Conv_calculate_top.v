`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/28 15:44:19
// Design Name: 
// Module Name: Conv_calculate_top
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


module Conv_calculate_top(
    input  wire       i_rest  ,
    input  wire       i_clk   ,

    input  wire       i_hs    ,
    input  wire[7:0]  i_data  ,
    
    output wire       o_hs    ,  
    output wire [16:0]o_conv_out   
    );
    wire hs[2:0];
    wire hs_ker_x,hs_ker_y;
    wire [18:0] conv_out_gas_out;
    wire [7:0] conv_out_sobel_in;
    assign conv_out_sobel_in=conv_out_gas_out[15:8];
    wire [18:0] conv_out_sobel_x_out;
    wire [18:0] conv_out_sobel_y_out;
    wire [7:0] matrix5_5_1 [5:1][5:1];
    wire [7:0] matrix5_5_2 [5:1][5:1];
    wire [7:0] matrix5_5_3 [5:1][5:1];
    
    wire       hs_sqrt   ;
    wire [16:0]sobel_sqrt;
    
sliding_win_5_5 sliding_win1(
    .i_rest      (i_rest  ),
    .i_clk       (i_clk   ),

    .i_hs        (i_hs    ),
    .i_data      (i_data  ),

    .o_hs        (hs[0]),
    .o_data11    (matrix5_5_1[1][1]),
    .o_data12    (matrix5_5_1[1][2]),
    .o_data13    (matrix5_5_1[1][3]),
    .o_data14    (matrix5_5_1[1][4]),
    .o_data15    (matrix5_5_1[1][5]),
    .o_data21    (matrix5_5_1[2][1]),
    .o_data22    (matrix5_5_1[2][2]),
    .o_data23    (matrix5_5_1[2][3]),
    .o_data24    (matrix5_5_1[2][4]),
    .o_data25    (matrix5_5_1[2][5]),
    .o_data31    (matrix5_5_1[3][1]),
    .o_data32    (matrix5_5_1[3][2]),
    .o_data33    (matrix5_5_1[3][3]),
    .o_data34    (matrix5_5_1[3][4]),
    .o_data35    (matrix5_5_1[3][5]),
    .o_data41    (matrix5_5_1[4][1]),
    .o_data42    (matrix5_5_1[4][2]),
    .o_data43    (matrix5_5_1[4][3]),
    .o_data44    (matrix5_5_1[4][4]),
    .o_data45    (matrix5_5_1[4][5]),
    .o_data51    (matrix5_5_1[5][1]),
    .o_data52    (matrix5_5_1[5][2]),
    .o_data53    (matrix5_5_1[5][3]),
    .o_data54    (matrix5_5_1[5][4]),
    .o_data55    (matrix5_5_1[5][5])
    );
    
Conv_Kernel#(
              .conv11(1),.conv12(4),.conv13(6),.conv14(4),.conv15(1),
              .conv21(4),.conv22(16),.conv23(24),.conv24(6),.conv25(4),
              .conv31(6),.conv32(24),.conv33(36),.conv34(24),.conv35(6),
              .conv41(4),.conv42(16),.conv43(24),.conv44(6),.conv45(4),
              .conv51(1),.conv52(4),.conv53(6),.conv54(4),.conv55(1)
)Conv_Kernel_gas(
    .i_rest   (i_rest  ),
    .i_clk    (i_clk   ),
              
    .i_hs     (hs[0]   ),

    .i_data11 (matrix5_5_1[1][1]),
    .i_data12 (matrix5_5_1[1][2]),
    .i_data13 (matrix5_5_1[1][3]),
    .i_data14 (matrix5_5_1[1][4]),
    .i_data15 (matrix5_5_1[1][5]),
    .i_data21 (matrix5_5_1[2][1]),
    .i_data22 (matrix5_5_1[2][2]),
    .i_data23 (matrix5_5_1[2][3]),
    .i_data24 (matrix5_5_1[2][4]),
    .i_data25 (matrix5_5_1[2][5]),
    .i_data31 (matrix5_5_1[3][1]),
    .i_data32 (matrix5_5_1[3][2]),
    .i_data33 (matrix5_5_1[3][3]),
    .i_data34 (matrix5_5_1[3][4]),
    .i_data35 (matrix5_5_1[3][5]),
    .i_data41 (matrix5_5_1[4][1]),
    .i_data42 (matrix5_5_1[4][2]),
    .i_data43 (matrix5_5_1[4][3]),
    .i_data44 (matrix5_5_1[4][4]),
    .i_data45 (matrix5_5_1[4][5]),
    .i_data51 (matrix5_5_1[5][1]),
    .i_data52 (matrix5_5_1[5][2]),
    .i_data53 (matrix5_5_1[5][3]),
    .i_data54 (matrix5_5_1[5][4]),
    .i_data55 (matrix5_5_1[5][5]),

    .o_hs_ker       (hs[1]),  
    .o_conv_out_ker (conv_out_gas_out)      
    ); 
sliding_win_5_5 sliding_win2(
    .i_rest      (i_rest  ),
    .i_clk       (i_clk   ),

    .i_hs        (hs[1] ),
    .i_data      (conv_out_sobel_in  ),

    .o_hs        (hs[2]),
    .o_data11    (matrix5_5_2[1][1]),
    .o_data12    (matrix5_5_2[1][2]),
    .o_data13    (matrix5_5_2[1][3]),
    .o_data14    (matrix5_5_2[1][4]),
    .o_data15    (matrix5_5_2[1][5]),
    .o_data21    (matrix5_5_2[2][1]),
    .o_data22    (matrix5_5_2[2][2]),
    .o_data23    (matrix5_5_2[2][3]),
    .o_data24    (matrix5_5_2[2][4]),
    .o_data25    (matrix5_5_2[2][5]),
    .o_data31    (matrix5_5_2[3][1]),
    .o_data32    (matrix5_5_2[3][2]),
    .o_data33    (matrix5_5_2[3][3]),
    .o_data34    (matrix5_5_2[3][4]),
    .o_data35    (matrix5_5_2[3][5]),
    .o_data41    (matrix5_5_2[4][1]),
    .o_data42    (matrix5_5_2[4][2]),
    .o_data43    (matrix5_5_2[4][3]),
    .o_data44    (matrix5_5_2[4][4]),
    .o_data45    (matrix5_5_2[4][5]),
    .o_data51    (matrix5_5_2[5][1]),
    .o_data52    (matrix5_5_2[5][2]),
    .o_data53    (matrix5_5_2[5][3]),
    .o_data54    (matrix5_5_2[5][4]),
    .o_data55    (matrix5_5_2[5][5])
    );    
Conv_Kernel#(
              .conv11(1),.conv12(2),.conv13(0),.conv14(-2),.conv15(-1),
              .conv21(4),.conv22(8),.conv23(0),.conv24(-8),.conv25(-4),
              .conv31(6),.conv32(12),.conv33(0),.conv34(-12),.conv35(-6),
              .conv41(4),.conv42(8),.conv43(0),.conv44(-8),.conv45(-4),
              .conv51(1),.conv52(2),.conv53(0),.conv54(-2),.conv55(-1)
)Conv_Kernel_sobel_x(
    .i_rest   (i_rest  ),
    .i_clk    (i_clk   ),
              
    .i_hs     (hs[2]   ),

    .i_data11 (matrix5_5_2[1][1]),
    .i_data12 (matrix5_5_2[1][2]),
    .i_data13 (matrix5_5_2[1][3]),
    .i_data14 (matrix5_5_2[1][4]),
    .i_data15 (matrix5_5_2[1][5]),
    .i_data21 (matrix5_5_2[2][1]),
    .i_data22 (matrix5_5_2[2][2]),
    .i_data23 (matrix5_5_2[2][3]),
    .i_data24 (matrix5_5_2[2][4]),
    .i_data25 (matrix5_5_2[2][5]),
    .i_data31 (matrix5_5_2[3][1]),
    .i_data32 (matrix5_5_2[3][2]),
    .i_data33 (matrix5_5_2[3][3]),
    .i_data34 (matrix5_5_2[3][4]),
    .i_data35 (matrix5_5_2[3][5]),
    .i_data41 (matrix5_5_2[4][1]),
    .i_data42 (matrix5_5_2[4][2]),
    .i_data43 (matrix5_5_2[4][3]),
    .i_data44 (matrix5_5_2[4][4]),
    .i_data45 (matrix5_5_2[4][5]),
    .i_data51 (matrix5_5_2[5][1]),
    .i_data52 (matrix5_5_2[5][2]),
    .i_data53 (matrix5_5_2[5][3]),
    .i_data54 (matrix5_5_2[5][4]),
    .i_data55 (matrix5_5_2[5][5]),

    .o_hs_ker       (hs_ker_x),  
    .o_conv_out_ker (conv_out_sobel_x_out)      
    ); 
Conv_Kernel#(
              .conv11(1),.conv12(4),.conv13(6),.conv14(4),.conv15(1),
              .conv21(2),.conv22(8),.conv23(12),.conv24(8),.conv25(2),
              .conv31(0),.conv32(0),.conv33(0),.conv34(0),.conv35(0),
              .conv41(-2),.conv42(-8),.conv43(-12),.conv44(-8),.conv45(-2),
              .conv51(-1),.conv52(-4),.conv53(-6),.conv54(-4),.conv55(-1)
)Conv_Kernel_sobel_y(
    .i_rest   (i_rest  ),
    .i_clk    (i_clk   ),
              
    .i_hs     (hs[2]   ),

    .i_data11 (matrix5_5_2[1][1]),
    .i_data12 (matrix5_5_2[1][2]),
    .i_data13 (matrix5_5_2[1][3]),
    .i_data14 (matrix5_5_2[1][4]),
    .i_data15 (matrix5_5_2[1][5]),
    .i_data21 (matrix5_5_2[2][1]),
    .i_data22 (matrix5_5_2[2][2]),
    .i_data23 (matrix5_5_2[2][3]),
    .i_data24 (matrix5_5_2[2][4]),
    .i_data25 (matrix5_5_2[2][5]),
    .i_data31 (matrix5_5_2[3][1]),
    .i_data32 (matrix5_5_2[3][2]),
    .i_data33 (matrix5_5_2[3][3]),
    .i_data34 (matrix5_5_2[3][4]),
    .i_data35 (matrix5_5_2[3][5]),
    .i_data41 (matrix5_5_2[4][1]),
    .i_data42 (matrix5_5_2[4][2]),
    .i_data43 (matrix5_5_2[4][3]),
    .i_data44 (matrix5_5_2[4][4]),
    .i_data45 (matrix5_5_2[4][5]),
    .i_data51 (matrix5_5_2[5][1]),
    .i_data52 (matrix5_5_2[5][2]),
    .i_data53 (matrix5_5_2[5][3]),
    .i_data54 (matrix5_5_2[5][4]),
    .i_data55 (matrix5_5_2[5][5]),

    .o_hs_ker       (hs_ker_y),  
    .o_conv_out_ker (conv_out_sobel_y_out)      
    );        
sobel_sqrt_x_y sobel_sqrt_x_y(
    .i_rest        (i_rest  ),
    .i_clk         (i_clk   ),

    .i_hs_sobel_x  (hs_ker_x),  
    .i_hs_sobel_y  (hs_ker_y),
    .i_sobel_x     (conv_out_sobel_x_out),
    .i_sobel_y     (conv_out_sobel_y_out),

    .o_hs_sqrt     (hs_sqrt   ),
    .o_sobel_sqrt  (sobel_sqrt)
    ); 
    
      
ReLU#(
    .DATAW(17)

)ReLU(
    .i_clk   (i_clk),

    .i_hs    (hs_sqrt   ),
    .i_data  (sobel_sqrt),

    .o_data  (o_hs      ),
    .o_hs    (o_conv_out)
    );      
endmodule
