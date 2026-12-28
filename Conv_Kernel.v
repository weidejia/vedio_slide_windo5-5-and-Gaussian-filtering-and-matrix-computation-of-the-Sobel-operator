`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/27 11:11:50
// Design Name: 
// Module Name: Conv_Kernel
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


module Conv_Kernel#(
    parameter conv11=0,conv12=0,conv13=0,conv14=0,conv15=0,//需要用的5*5矩阵（卷积运算核）
              conv21=0,conv22=0,conv23=0,conv24=0,conv25=0,
              conv31=0,conv32=0,conv33=0,conv34=0,conv35=0,
              conv41=0,conv42=0,conv43=0,conv44=0,conv45=0,
              conv51=0,conv52=0,conv53=0,conv54=0,conv55=0
)(
    input  wire       i_rest  ,
    input  wire       i_clk   ,

    input  wire       i_hs    ,

    input wire [7:0] i_data11 ,//输入的5*5矩阵
    input wire [7:0] i_data12 ,
    input wire [7:0] i_data13 ,
    input wire [7:0] i_data14 ,
    input wire [7:0] i_data15 ,
    input wire [7:0] i_data21 ,
    input wire [7:0] i_data22 ,
    input wire [7:0] i_data23 ,
    input wire [7:0] i_data24 ,
    input wire [7:0] i_data25 ,
    input wire [7:0] i_data31 ,
    input wire [7:0] i_data32 ,
    input wire [7:0] i_data33 ,
    input wire [7:0] i_data34 ,
    input wire [7:0] i_data35 ,
    input wire [7:0] i_data41 ,
    input wire [7:0] i_data42 ,
    input wire [7:0] i_data43 ,
    input wire [7:0] i_data44 ,
    input wire [7:0] i_data45 ,
    input wire [7:0] i_data51 ,
    input wire [7:0] i_data52 ,
    input wire [7:0] i_data53 ,
    input wire [7:0] i_data54 ,
    input wire [7:0] i_data55 ,
    
    output wire      o_hs_ker ,  
    output reg [18:0]o_conv_out_ker       
    ); 
    wire  [7:0]  conv_matrix  [5:1][5:1] ;
    reg   [11:0] conv_matrix_mul   [24:0];
    reg   [16:0] conv_matrix_sum1  [4:0] ;
    reg   [18:0] conv_matrix_sum2        ;
    reg   [3:0]  hs_reg                  ;
    always @(posedge i_clk or negedge i_rest)begin//对卷积核矩阵和输入矩乘操作
    if(!i_rest)begin
        conv_matrix_mul[0]  <=  'b0;
        conv_matrix_mul[1]  <=  'b0;
        conv_matrix_mul[2]  <=  'b0;
        conv_matrix_mul[3]  <=  'b0;
        conv_matrix_mul[4]  <=  'b0;
        
        conv_matrix_mul[5]  <=  'b0;
        conv_matrix_mul[6]  <=  'b0;
        conv_matrix_mul[7]  <=  'b0;
        conv_matrix_mul[8]  <=  'b0;
        conv_matrix_mul[9]  <=  'b0;
        
        conv_matrix_mul[10]  <=  'b0;
        conv_matrix_mul[11]  <=  'b0;
        conv_matrix_mul[12]  <=  'b0;
        conv_matrix_mul[13]  <=  'b0;
        conv_matrix_mul[14]  <=  'b0;
        
        conv_matrix_mul[15]  <=  'b0;
        conv_matrix_mul[16]  <=  'b0;
        conv_matrix_mul[17]  <=  'b0;
        conv_matrix_mul[18]  <=  'b0;
        conv_matrix_mul[19]  <=  'b0;
        
        conv_matrix_mul[20]  <=  'b0;
        conv_matrix_mul[21]  <=  'b0;
        conv_matrix_mul[22]  <=  'b0;
        conv_matrix_mul[23]  <=  'b0;
        conv_matrix_mul[24]  <=  'b0;
    end
    else begin
        conv_matrix_mul[0]  <=  i_data11*conv_matrix[1][1];
        conv_matrix_mul[1]  <=  i_data21*conv_matrix[2][1];
        conv_matrix_mul[2]  <=  i_data31*conv_matrix[3][1];
        conv_matrix_mul[3]  <=  i_data41*conv_matrix[4][1];
        conv_matrix_mul[4]  <=  i_data51*conv_matrix[5][1];
        
        conv_matrix_mul[5]  <=  i_data12*conv_matrix[1][2];
        conv_matrix_mul[6]  <=  i_data22*conv_matrix[2][2];
        conv_matrix_mul[7]  <=  i_data32*conv_matrix[3][2];
        conv_matrix_mul[8]  <=  i_data42*conv_matrix[4][2];
        conv_matrix_mul[9]  <=  i_data52*conv_matrix[5][2];
        
        conv_matrix_mul[10] <=  i_data13*conv_matrix[1][3];
        conv_matrix_mul[11] <=  i_data23*conv_matrix[2][3];
        conv_matrix_mul[12] <=  i_data33*conv_matrix[3][3];
        conv_matrix_mul[13] <=  i_data43*conv_matrix[4][3];
        conv_matrix_mul[14] <=  i_data53*conv_matrix[5][3];
       
        conv_matrix_mul[15] <=  i_data14*conv_matrix[1][4];
        conv_matrix_mul[16] <=  i_data24*conv_matrix[2][4];
        conv_matrix_mul[17] <=  i_data34*conv_matrix[3][4];
        conv_matrix_mul[18] <=  i_data44*conv_matrix[4][4];
        conv_matrix_mul[19] <=  i_data54*conv_matrix[5][4];
       
        conv_matrix_mul[20] <=  i_data15*conv_matrix[1][5];
        conv_matrix_mul[21] <=  i_data25*conv_matrix[2][5];
        conv_matrix_mul[22] <=  i_data35*conv_matrix[3][5];
        conv_matrix_mul[23] <=  i_data45*conv_matrix[4][5];
        conv_matrix_mul[24] <=  i_data55*conv_matrix[5][5];
    end                                
    end                                
    
    always @(posedge i_clk or negedge i_rest)begin//同一列进行相加
    if(!i_rest)begin
        conv_matrix_sum1[0]  <=  'b0;
        conv_matrix_sum1[1]  <=  'b0;
        conv_matrix_sum1[2]  <=  'b0;
        conv_matrix_sum1[3]  <=  'b0;
        conv_matrix_sum1[4]  <=  'b0;
    end
    else begin
        conv_matrix_sum1[0]  <=  conv_matrix_mul[0]+conv_matrix_mul[1]+conv_matrix_mul[2]+conv_matrix_mul[3]+conv_matrix_mul[4];
        conv_matrix_sum1[1]  <=  conv_matrix_mul[5]+conv_matrix_mul[6]+conv_matrix_mul[7]+conv_matrix_mul[8]+conv_matrix_mul[9];
        conv_matrix_sum1[2]  <=  conv_matrix_mul[10]+conv_matrix_mul[11]+conv_matrix_mul[12]+conv_matrix_mul[13]+conv_matrix_mul[14];
        conv_matrix_sum1[3]  <=  conv_matrix_mul[15]+conv_matrix_mul[16]+conv_matrix_mul[17]+conv_matrix_mul[18]+conv_matrix_mul[19];
        conv_matrix_sum1[4]  <=  conv_matrix_mul[20]+conv_matrix_mul[21]+conv_matrix_mul[22]+conv_matrix_mul[23]+conv_matrix_mul[24];
    end                                
    end
    
    always @(posedge i_clk or negedge i_rest)begin//最后总共和
    if(!i_rest)begin
        conv_matrix_sum2  <=  'b0;
    end
    else begin
        conv_matrix_sum2  <=   conv_matrix_sum1[0]+conv_matrix_sum1[1]+conv_matrix_sum1[2]+conv_matrix_sum1[3]+conv_matrix_sum1[4] ;
    end                                
    end
    
    always @(posedge i_clk)begin//计算完毕的结果送入output
    o_conv_out_ker<=conv_matrix_sum2;                               
    end
    
    always @(posedge i_clk)begin//因为计算耗费了时钟周期，hs信号需要触发器打对应拍和数据同步。
    hs_reg<={hs_reg[2:0],i_hs};                               
    end
    assign o_hs_ker=hs_reg[3];
    
    assign conv_matrix[1][1]=conv11;//把矩阵核存起来
    assign conv_matrix[1][2]=conv12;
    assign conv_matrix[1][3]=conv13;
    assign conv_matrix[1][4]=conv14;
    assign conv_matrix[1][5]=conv15;
    
    assign conv_matrix[2][1]=conv21;
    assign conv_matrix[2][2]=conv22;
    assign conv_matrix[2][3]=conv23;
    assign conv_matrix[2][4]=conv24;
    assign conv_matrix[2][5]=conv25;
    
    assign conv_matrix[3][1]=conv31;
    assign conv_matrix[3][2]=conv32;
    assign conv_matrix[3][3]=conv33;
    assign conv_matrix[3][4]=conv34;
    assign conv_matrix[3][5]=conv35;
    
    assign conv_matrix[4][1]=conv41;
    assign conv_matrix[4][2]=conv42;
    assign conv_matrix[4][3]=conv43;
    assign conv_matrix[4][4]=conv44;
    assign conv_matrix[4][5]=conv45;
    
    assign conv_matrix[5][1]=conv51;
    assign conv_matrix[5][2]=conv52;
    assign conv_matrix[5][3]=conv53;
    assign conv_matrix[5][4]=conv54;
    assign conv_matrix[5][5]=conv55;
endmodule
