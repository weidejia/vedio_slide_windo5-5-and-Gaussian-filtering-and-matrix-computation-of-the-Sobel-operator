`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/26 16:37:23
// Design Name: 
// Module Name: sliding_win_5_5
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
module sliding_win_5_5(////////fifo缓存核，矩阵触发器组合在一起，形成滑窗操作
    input  wire       i_rest  ,
    input  wire       i_clk   ,

    input  wire       i_hs    ,
    input  wire[7:0]  i_data  ,
    
    output wire       o_hs    ,
    output wire [7:0] o_data11,
    output wire [7:0] o_data12,
    output wire [7:0] o_data13,
    output wire [7:0] o_data14,
    output wire [7:0] o_data15,
    output wire [7:0] o_data21,
    output wire [7:0] o_data22,
    output wire [7:0] o_data23,
    output wire [7:0] o_data24,
    output wire [7:0] o_data25,
    output wire [7:0] o_data31,
    output wire [7:0] o_data32,
    output wire [7:0] o_data33,
    output wire [7:0] o_data34,
    output wire [7:0] o_data35,
    output wire [7:0] o_data41,
    output wire [7:0] o_data42,
    output wire [7:0] o_data43,
    output wire [7:0] o_data44,
    output wire [7:0] o_data45,
    output wire [7:0] o_data51,
    output wire [7:0] o_data52,
    output wire [7:0] o_data53,
    output wire [7:0] o_data54,
    output wire [7:0] o_data55
    );
wire [7:0]data[5:1];
reg [7:0]hs_reg;

always @(posedge i_clk)begin
hs_reg<={hs_reg[6:0],i_hs};
end
assign o_hs=hs_reg[7];
sliding_win_5_5_reg sliding_win_5_5_reg(
    .i_rest              (i_rest  ),
    .i_clk               (i_clk   ),
                        
    .i_data1             (data[1] ),  
    .i_data2             (data[2] ), 
    .i_data3             (data[3] ), 
    .i_data4             (data[4] ),
    .i_data5             (data[5] ),
                        
    .o_data11            (o_data11),
    .o_data12            (o_data12),
    .o_data13            (o_data13),
    .o_data14            (o_data14),
    .o_data15            (o_data15),
    .o_data21            (o_data21),
    .o_data22            (o_data22),
    .o_data23            (o_data23),
    .o_data24            (o_data24),
    .o_data25            (o_data25),
    .o_data31            (o_data31),
    .o_data32            (o_data32),
    .o_data33            (o_data33),
    .o_data34            (o_data34),
    .o_data35            (o_data35),
    .o_data41            (o_data41),
    .o_data42            (o_data42),
    .o_data43            (o_data43),
    .o_data44            (o_data44),
    .o_data45            (o_data45),
    .o_data51            (o_data51),
    .o_data52            (o_data52),
    .o_data53            (o_data53),
    .o_data54            (o_data54),
    .o_data55            (o_data55)
    );
sliding_win_5_5_fifo sliding_win_5_5_fifo(
    .i_rest           (i_rest ),
    .i_clk            (i_clk  ),

    .i_hs             (i_hs   ),
    .i_data           (i_data ),

    .o_data5          (data[5]),
    .o_data4          (data[4]), 
    .o_data3          (data[3]), 
    .o_data2          (data[2]),
    .o_data1          (data[1])
    );
endmodule

module sliding_win_5_5_reg(//触发器5*5矩阵
    input  wire      i_rest  ,
    input  wire      i_clk   ,

    input  wire[7:0] i_data1 ,  
    input  wire[7:0] i_data2 , 
    input  wire[7:0] i_data3 , 
    input  wire[7:0] i_data4 ,
    input  wire[7:0] i_data5 ,
    
    output reg [7:0] o_data11,
    output reg [7:0] o_data12,
    output reg [7:0] o_data13,
    output reg [7:0] o_data14,
    output reg [7:0] o_data15,
    output reg [7:0] o_data21,
    output reg [7:0] o_data22,
    output reg [7:0] o_data23,
    output reg [7:0] o_data24,
    output reg [7:0] o_data25 ,
    output reg [7:0] o_data31 ,
    output reg [7:0] o_data32 ,
    output reg [7:0] o_data33 ,
    output reg [7:0] o_data34 ,
    output reg [7:0] o_data35 ,
    output reg [7:0] o_data41 ,
    output reg [7:0] o_data42 ,
    output reg [7:0] o_data43 ,
    output reg [7:0] o_data44 ,
    output reg [7:0] o_data45 ,
    output reg [7:0] o_data51 ,
    output reg [7:0] o_data52 ,
    output reg [7:0] o_data53 ,
    output reg [7:0] o_data54 ,
    output reg [7:0] o_data55 
    );
    reg [7:0] matrix    [24:0];
    wire[7:0] fifo_data [4:1] ;
    
    always @(posedge i_clk or negedge i_rest)begin
    if(!i_rest)begin
        matrix[24]  <=  'b0;
        matrix[23]  <=  'b0;
        matrix[22]  <=  'b0;
        matrix[21]  <=  'b0;
        matrix[20]  <=  'b0;
    end
    else begin
        matrix[24]  <=  i_data1;
        matrix[23]  <=  matrix[24];
        matrix[22]  <=  matrix[23];
        matrix[21]  <=  matrix[22];
        matrix[20]  <=  matrix[21];
    end  
    end
    //===========fifo1
    always @(posedge i_clk or negedge i_rest)begin
    if(!i_rest)begin
        matrix[19]  <=  'b0;
        matrix[18]  <=  'b0;
        matrix[17]  <=  'b0;
        matrix[16]  <=  'b0;
        matrix[15]  <=  'b0;
    end
    else begin
        matrix[19]  <=  i_data2;
        matrix[18]  <=  matrix[19];
        matrix[17]  <=  matrix[18];
        matrix[16]  <=  matrix[17];
        matrix[15]  <=  matrix[16];
    end  
    end
    //===========fifo2
    always @(posedge i_clk or negedge i_rest)begin
    if(!i_rest)begin
        matrix[14]  <=  'b0;
        matrix[13]  <=  'b0;
        matrix[12]  <=  'b0;
        matrix[11]  <=  'b0;
        matrix[10]  <=  'b0;
    end
    else begin
        matrix[14]  <=  i_data3;
        matrix[13]  <=  matrix[14];
        matrix[12]  <=  matrix[13];
        matrix[11]  <=  matrix[12];
        matrix[10]  <=  matrix[11];
    end  
    end
    //===========fifo3
    always @(posedge i_clk or negedge i_rest)begin
    if(!i_rest)begin
        matrix[9]  <=  'b0;
        matrix[8]  <=  'b0;
        matrix[7]  <=  'b0;
        matrix[6]  <=  'b0;
        matrix[5]  <=  'b0;
    end
    else begin
        matrix[9]  <=  i_data4;
        matrix[8]  <=  matrix[9];
        matrix[7]  <=  matrix[8];
        matrix[6]  <=  matrix[7];
        matrix[5]  <=  matrix[6];
    end  
    end
    //===========fifo4
    always @(posedge i_clk or negedge i_rest)begin
    if(!i_rest)begin
        matrix[4]  <=  'b0;
        matrix[3]  <=  'b0;
        matrix[2]  <=  'b0;
        matrix[1]  <=  'b0;
        matrix[0]  <=  'b0;
    end
    else begin
        matrix[4]  <=  i_data5;
        matrix[3]  <=  matrix[4];
        matrix[2]  <=  matrix[3];
        matrix[1]  <=  matrix[2];
        matrix[0]  <=  matrix[1];
    end  
    end
    
    always @(posedge i_clk)begin
    o_data11  <= matrix[20];
    o_data12  <= matrix[21];
    o_data13  <= matrix[22];
    o_data14  <= matrix[23];
    o_data15  <= matrix[24];
    
    o_data21  <= matrix[15];
    o_data22  <= matrix[16];
    o_data23  <= matrix[17];
    o_data24  <= matrix[18];
    o_data25  <= matrix[19];
    
    o_data31  <= matrix[10];
    o_data32  <= matrix[11];
    o_data33  <= matrix[12];
    o_data34  <= matrix[13];
    o_data35  <= matrix[14];
    
    o_data41  <= matrix[5];
    o_data42  <= matrix[6];
    o_data43  <= matrix[7];
    o_data44  <= matrix[8];
    o_data45  <= matrix[9];
    
    o_data51  <= matrix[0];
    o_data52  <= matrix[1];
    o_data53  <= matrix[2];
    o_data54  <= matrix[3];
    o_data55  <= matrix[4];    
    end
endmodule

module sliding_win_5_5_fifo(//同步fifo缓存一行数据，设置FIFO存满一行后输出
    input  wire      i_rest  ,
    input  wire      i_clk   ,

    input  wire      i_hs    ,
    input  wire [7:0]i_data  ,
      
    output  reg[7:0] o_data5 ,
    output  reg[7:0] o_data4 , 
    output  reg[7:0] o_data3 , 
    output  reg[7:0] o_data2 ,
    output  reg[7:0] o_data1 
    );
    wire      full     [4:1] ;
    wire [7:0]din      [4:1] ;
    reg       wr_en    [4:1] ;      
    wire      empty    [4:1] ;
    wire [7:0]dout     [4:1] ;
    wire      rd_en    [4:1] ;       
    wire      prog_full[4:1] ;
    

    assign rd_en[1]=(prog_full[1] && i_hs);
    assign rd_en[2]=(prog_full[2] && i_hs); 
    assign rd_en[3]=(prog_full[3] && i_hs);
    assign rd_en[4]=(prog_full[4] && i_hs);
    
    assign din[1]=i_data;
    assign din[2]=dout[1];
    assign din[3]=dout[2];
    assign din[4]=dout[3];
    
    always@(posedge i_clk)begin
    wr_en[1]<=i_hs;
    wr_en[2]<=(prog_full[1] && i_hs);
    wr_en[3]<=(prog_full[2] && i_hs);
    wr_en[4]<=(prog_full[3] && i_hs);
    end
    
    always@(posedge i_clk)begin
    o_data5<=i_data ;
    o_data1<=dout[4];
    o_data2<=dout[3];
    o_data3<=dout[2];
    o_data4<=dout[1];
    end
    
    fifo_generator_0 fifo1(
    .clk                  (i_clk ),
    .srst                 (!i_rest),
                            
    .full                 (full[1]     ),
    .din                  (din[1]      ),
    .wr_en                (wr_en[1]    ),
                          
    .empty                (empty[1]    ),
    .dout                 (dout[1]     ),
    .rd_en                (rd_en[1]    ),
                          
    .prog_full            (prog_full[1])
    );
    fifo_generator_0 fifo2(
    .clk                  (i_clk ),
    .srst                 (!i_rest),
                            
    .full                 (full[2]     ),
    .din                  (din[2]      ),
    .wr_en                (wr_en[2]    ),
                          
    .empty                (empty[2]    ),
    .dout                 (dout[2]     ),
    .rd_en                (rd_en[2]    ),
                          
    .prog_full            (prog_full[2])
    );
    fifo_generator_0 fifo3(
    .clk                  (i_clk ),
    .srst                 (!i_rest),
                            
    .full                 (full[3]     ),
    .din                  (din[3]      ),
    .wr_en                (wr_en[3]    ),
                          
    .empty                (empty[3]    ),
    .dout                 (dout[3]     ),
    .rd_en                (rd_en[3]    ),
                          
    .prog_full            (prog_full[3])
    );
    fifo_generator_0 fifo4(
    .clk                  (i_clk ),
    .srst                 (!i_rest),
                            
    .full                 (full[4]     ),
    .din                  (din[4]      ),
    .wr_en                (wr_en[4]    ),
                          
    .empty                (empty[4]    ),
    .dout                 (dout[4]     ),
    .rd_en                (rd_en[4]    ),
                          
    .prog_full            (prog_full[4])
    );
endmodule    
    
