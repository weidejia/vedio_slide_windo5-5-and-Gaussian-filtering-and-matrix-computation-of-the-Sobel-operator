`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/26 17:35:13
// Design Name: 
// Module Name: test1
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


module test1();
////=====================================sliding_win_5_5
//reg  i_rest        ;
//reg  i_clk         ;
                   
//reg  [7:0]i_data1  ;
//reg  [7:0]i_data2  ;
//reg  [7:0]i_data3  ;
//reg  [7:0]i_data4  ;
//reg  [7:0]i_data5  ;
                   
//wire [7:0]o_data11 ;
//wire [7:0]o_data12 ;
//wire [7:0]o_data13 ;
//wire [7:0]o_data14 ;
//wire [7:0]o_data15 ;
//wire [7:0]o_data21 ;
//wire [7:0]o_data22 ;
//wire [7:0]o_data23 ;
//wire [7:0]o_data24 ;
//wire [7:0]o_data25 ;
//wire [7:0]o_data31 ;
//wire [7:0]o_data32 ;
//wire [7:0]o_data33 ;
//wire [7:0]o_data34 ;
//wire [7:0]o_data35 ;
//wire [7:0]o_data41 ;
//wire [7:0]o_data42 ;
//wire [7:0]o_data43 ;
//wire [7:0]o_data44 ;
//wire [7:0]o_data45 ;
//wire [7:0]o_data51 ;
//wire [7:0]o_data52 ;
//wire [7:0]o_data53 ;
//wire [7:0]o_data54 ;
//wire [7:0]o_data55 ;
//initial begin
//i_rest=0;i_clk=0;
//forever #5 i_clk=~i_clk;
//end

//initial begin
//#500
//i_rest=1;
//end

//always begin
//wait(i_rest)
//#1
//i_data1=$random;
//i_data2=$random;
//i_data3=$random;
//i_data4=$random;
//i_data5=$random;
//@(posedge i_clk);
//end
//sliding_win_5_5 sliding_win_5_5(
//    .i_rest              (i_rest  ),
//    .i_clk               (i_clk   ),
                        
//    .i_data1             (i_data1 ),  
//    .i_data2             (i_data2 ), 
//    .i_data3             (i_data3 ), 
//    .i_data4             (i_data4 ),
//    .i_data5             (i_data5 ),
                        
//    .o_data11            (o_data11),
//    .o_data12            (o_data12),
//    .o_data13            (o_data13),
//    .o_data14            (o_data14),
//    .o_data15            (o_data15),
//    .o_data21            (o_data21),
//    .o_data22            (o_data22),
//    .o_data23            (o_data23),
//    .o_data24            (o_data24),
//    .o_data25            (o_data25),
//    .o_data31            (o_data31),
//    .o_data32            (o_data32),
//    .o_data33            (o_data33),
//    .o_data34            (o_data34),
//    .o_data35            (o_data35),
//    .o_data41            (o_data41),
//    .o_data42            (o_data42),
//    .o_data43            (o_data43),
//    .o_data44            (o_data44),
//    .o_data45            (o_data45),
//    .o_data51            (o_data51),
//    .o_data52            (o_data52),
//    .o_data53            (o_data53),
//    .o_data54            (o_data54),
//    .o_data55            (o_data55)
//    );
////=====================================sliding_win_5_5_fifo
//reg       i_rest  ;
//reg       i_clk   ;
                  
//reg       i_hs    ;
//reg [7:0] i_data  ;
//wire[7:0] o_data5 ;                
//wire[7:0] o_data4 ; 
//wire[7:0] o_data3 ; 
//wire[7:0] o_data2 ;
//wire[7:0] o_data1 ;


//initial begin
//i_rest=0;i_clk=0;
//forever #5 i_clk=~i_clk;
//end

//initial begin
//#500 
//i_rest=1;
//end

//always begin
//wait(i_rest)
//@(posedge i_clk) #1
//i_hs=1; #(10*8);
//i_hs=0; #(10*12);
//end

//always begin
//wait(i_hs)#1@(posedge i_clk) ;#1
//i_data=$random;
//end

//sliding_win_5_5_reg sliding_win_5_5_reg(
//    .i_rest           (i_rest ),
//    .i_clk            (i_clk  ),

//    .i_hs             (i_hs   ),
//    .i_data           (i_data ),

//    .o_data5          (o_data5),
//    .o_data4          (o_data4), 
//    .o_data3          (o_data3), 
//    .o_data2          (o_data2),
//    .o_data1          (o_data1)
//    );
////=====================================sliding_win_5_5

//reg        i_rest  ;
//reg        i_clk   ;
                   
//reg        i_hs    ;
//reg  [7:0] i_data  ;
//wire       o_hs    ;                   
//wire [7:0] o_data11;
//wire [7:0] o_data12;
//wire [7:0] o_data13;
//wire [7:0] o_data14;
//wire [7:0] o_data15;
//wire [7:0] o_data21;
//wire [7:0] o_data22;
//wire [7:0] o_data23;
//wire [7:0] o_data24;
//wire [7:0] o_data25;
//wire [7:0] o_data31;
//wire [7:0] o_data32;
//wire [7:0] o_data33;
//wire [7:0] o_data34;
//wire [7:0] o_data35;
//wire [7:0] o_data41;
//wire [7:0] o_data42;
//wire [7:0] o_data43;
//wire [7:0] o_data44;
//wire [7:0] o_data45;
//wire [7:0] o_data51;
//wire [7:0] o_data52;
//wire [7:0] o_data53;
//wire [7:0] o_data54;
//wire [7:0] o_data55;
//wire       o_hs_gas;
//wire [16:0]o_conv_out_gas;

//initial begin
//i_rest=0;i_clk=0;
//forever #5 i_clk=~i_clk;
//end

//initial begin
//#500 
//i_rest=1;
//end

//always begin
//wait(i_rest)
//@(posedge i_clk) #1
//i_hs=1; #(10*32);
//i_hs=0; #(10*40);
//end

//always begin
//wait(i_hs)#1@(posedge i_clk) ;#1
//i_data=$random;
//end

//sliding_win_5_5 sliding_win_5_5(
//    .i_rest      (i_rest  ),
//    .i_clk       (i_clk   ),

//    .i_hs        (i_hs    ),
//    .i_data      (i_data  ),

//    .o_hs        (o_hs    ),
//    .o_data11    (o_data11),
//    .o_data12    (o_data12),
//    .o_data13    (o_data13),
//    .o_data14    (o_data14),
//    .o_data15    (o_data15),
//    .o_data21    (o_data21),
//    .o_data22    (o_data22),
//    .o_data23    (o_data23),
//    .o_data24    (o_data24),
//    .o_data25    (o_data25),
//    .o_data31    (o_data31),
//    .o_data32    (o_data32),
//    .o_data33    (o_data33),
//    .o_data34    (o_data34),
//    .o_data35    (o_data35),
//    .o_data41    (o_data41),
//    .o_data42    (o_data42),
//    .o_data43    (o_data43),
//    .o_data44    (o_data44),
//    .o_data45    (o_data45),
//    .o_data51    (o_data51),
//    .o_data52    (o_data52),
//    .o_data53    (o_data53),
//    .o_data54    (o_data54),
//    .o_data55    (o_data55)
//    );
//Gaussian_Conv Gaussian_Conv(
//    .i_rest            (i_rest  ),
//    .i_clk             (i_clk   ),

//    .i_hs              (o_hs),

//    .o_data11          (o_data11),
//    .o_data12          (o_data12),
//    .o_data13          (o_data13),
//    .o_data14          (o_data14),
//    .o_data15          (o_data15),
//    .o_data21          (o_data21),
//    .o_data22          (o_data22),
//    .o_data23          (o_data23),
//    .o_data24          (o_data24),
//    .o_data25          (o_data25),
//    .o_data31          (o_data31),
//    .o_data32          (o_data32),
//    .o_data33          (o_data33),
//    .o_data34          (o_data34),
//    .o_data35          (o_data35),
//    .o_data41          (o_data41),
//    .o_data42          (o_data42),
//    .o_data43          (o_data43),
//    .o_data44          (o_data44),
//    .o_data45          (o_data45),
//    .o_data51          (o_data51),
//    .o_data52          (o_data52),
//    .o_data53          (o_data53),
//    .o_data54          (o_data54),
//    .o_data55          (o_data55),

//    .o_hs_gas          (o_hs_gas),  
//    .o_conv_out_gas        (o_conv_out_gas)
//    );  
//========================================cordic_0  
//reg         aclk                    ;
//reg  [15:0] s_axis_cartestian_tdata ;
//reg         s_axis_cartestian_tvalid;
//wire [8:0] m_axis_dout_tdata       ;
//wire        m_axis_dout_tvalid      ;


//initial begin
//aclk=0;
//forever #5 aclk=~aclk;
//end

//initial begin
//#200
//s_axis_cartestian_tvalid=0;
//end

//always begin
//wait(!s_axis_cartestian_tvalid)#0.5
//@(posedge aclk)#0.5
//s_axis_cartestian_tdata=16'h9;
//@(posedge aclk)#0.5
//s_axis_cartestian_tdata=16'h2710;
//@(posedge aclk)#0.5
//s_axis_cartestian_tdata=16'h27d9;
//@(posedge aclk)#0.5
//s_axis_cartestian_tdata=16'h1324;
//@(posedge aclk)#0.5
//s_axis_cartestian_tdata=16'h5b71;
//end

//cordic_0 cordic_0(
//.aclk                     (aclk                    ),
//.s_axis_cartesian_tdata  (s_axis_cartestian_tdata ),
//.s_axis_cartesian_tvalid (s_axis_cartestian_tvalid),
//.m_axis_dout_tdata        (m_axis_dout_tdata       ),
//.m_axis_dout_tvalid       (m_axis_dout_tvalid      )
//);
//=======================================int_sqrt
//reg        clk   ;
//reg        rst_n ;
//reg        start ;
//reg [15:0] din   ;
//wire[7:0]  dout  ;
//wire       done  ;

//initial begin
//clk=0;rst_n=0;
//forever #5 clk=~clk;
//end
//initial begin
//#100
//rst_n=1;
//@(posedge clk)
//start=0;#(10*10)
//start=1;#(10)
//start=0;#(10*10)
//start=1;#(10);
//start=0;#(10*10)
//start=1;#(10);
//start=0;#(10*10)
//start=1;#(10);
//start=0;#(10*10);
//end

//always begin
//wait(start)
//din=16'h9;

//wait(start)
//@(posedge clk)#1
//din=16'h4624;
//wait(start)
//@(posedge clk)#1
//din=16'h8a10;
//end
//int_sqrt #(
//    .W  (16)
//)int_sqrt(
//    .clk      (clk  ),
//    .rst_n    (rst_n),
//    .start    (start),
//    .din      (din  ),
//    .dout     (dout ),
//    .done     (done )
//);
//====================================自己的sqrt
//reg         i_rest ;
//reg         i_clk  ;
                   
//reg  [15:0] i_data ;
//reg         i_hs   ;
//wire [7:0]  o_data ;

//initial begin
//i_clk=0;i_rest=0;
//forever #5 i_clk=~i_clk;
//end
//initial begin
//#100
//i_rest=1;
//i_data=16'b0000_0000_1110_1100;

//end

//sqrt1 sqrt1(
//    .i_rest     (i_rest ),
//    .i_clk      (i_clk  ),

//    .i_data     (i_data ),
//    .i_hs       (i_hs   ),
//    .o_data     (o_data )    
//    );
//parameter W=16;
//reg              clk             ;
//reg              rst_n           ;
//reg  [W-1:0]     din             ;
//reg              in_valid        ;
//wire [W/2-1:0]   dout            ;
//wire             out_valid       ;


//initial begin
//clk=0;rst_n=0;
//forever #5 clk=~clk;
//end
//initial begin
//#100
//rst_n=1;
//din=16'h9;     
//in_valid=1;
//#200
//rst_n=1;
//din=16'h510;     
//in_valid=1;
//end


//sqrt_pipe #(
//    .W              (W)          // 输入位宽，必须为偶数
//)sqrt_pipe(
//    .clk            (clk      ),
//    .rst_n          (rst_n    ),
//    .din            (din      ),
//    .in_valid       (in_valid ),
//    .dout           (dout     ),
//    .out_valid      (out_valid)
//);
//===========================================Conv_calculate_top
reg         i_rest      ;
reg         i_clk       ;
                        
reg         i_hs        ;
reg   [7:0] i_data      ;
                  
wire        o_hs        ;
wire  [16:0]o_conv_out  ;


initial begin
i_rest=0;i_clk=0;
forever #5 i_clk=~i_clk;
end

initial begin
#500 
i_rest=1;
end

always begin
wait(i_rest)
@(posedge i_clk) #1
i_hs=1; #(10*32);
i_hs=0; #(10*40);
end

always begin
wait(i_hs)#1@(posedge i_clk) ;#1
i_data=$random;
end

Conv_calculate_top Conv_calculate_top1(
    .i_rest            (i_rest    ),
    .i_clk             (i_clk     ),

    .i_hs              (i_hs      ),
    .i_data            (i_data    ),

    .o_hs              (o_hs      ),  
    .o_conv_out        (o_conv_out)
    );
//================================================sobel_sqrt_x_y
//reg        i_rest         ;
//reg        i_clk          ;
            
//reg        i_hs_sobel_x   ;
//reg        i_hs_sobel_y   ;
//reg [18:0] i_sobel_x      ;
//reg [18:0] i_sobel_y      ;
                          
//wire       o_hs_sqrt      ;
//wire[16:0] o_sobel_sqrt   ;

//initial begin
//i_rest=0;i_clk=0;
//forever #5 i_clk=~i_clk;
//end

//initial begin
//#500 
//i_rest=1;
//end

//initial begin
//wait(i_rest) #1 @(posedge i_clk) #1
//i_hs_sobel_x   =  1        ;
//i_hs_sobel_y   =  1        ;
//i_sobel_x      =  19'h2def5;
//i_sobel_y      =  19'h2def5;
//end

//sobel_sqrt_x_y sobel_sqrt_x_y(
//    .i_rest        (i_rest      ),
//    .i_clk         (i_clk       ),

//    .i_hs_sobel_x  (i_hs_sobel_x),  
//    .i_hs_sobel_y  (i_hs_sobel_y),
//    .i_sobel_x     (i_sobel_x   ),
//    .i_sobel_y     (i_sobel_y   ),

//    .o_hs_sqrt     (o_hs_sqrt   ),
//    .o_sobel_sqrt  (o_sobel_sqrt)
//    );
endmodule


module sqrt_pipe #(
    parameter W = 20
)(
    input  wire             clk,
    input  wire             rst_n,
    input  wire [W-1:0]     din,
    input  wire             in_valid,
    output wire [W/2-1:0]   dout,
    output wire             out_valid
);

    // W 必须为偶数
    localparam R = W / 2;

    reg [W-1:0] rad_s  [0:R];
    reg [W-1:0] rem_s  [0:R];
    reg [R-1:0] root_s [0:R];
    reg         valid_s[0:R];

    // 第 0 级：输入寄存
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rad_s[0]   <= {W{1'b0}};
            rem_s[0]   <= {W{1'b0}};
            root_s[0]  <= {R{1'b0}};
            valid_s[0] <= 1'b0;
        end else begin
            rad_s[0]   <= din;
            rem_s[0]   <= {W{1'b0}};
            root_s[0]  <= {R{1'b0}};
            valid_s[0] <= in_valid;
        end
    end

    genvar k;
    generate
        for (k = 0; k < R; k = k + 1) begin : sqrt_stage

            wire [W-1:0] rem_next;
            wire [W-1:0] threshold;
            wire         hit;
            wire [R-1:0] root_next;
            wire [W-1:0] rem_next_reg;

            // 余数左移 2 位，并装入输入数据当前最高的 2 位
            assign rem_next = {rem_s[k][W-3:0],
                               rad_s[k][W-1:W-2]};

            // 正确阈值：2 × root + 1
            assign threshold = {{(W-R-1){1'b0}},
                                 root_s[k], 1'b1};

            assign hit = (rem_next >= threshold);

            // 把当前结果左移 1 位，并填入新的最低位
            assign root_next = {root_s[k][R-2:0], hit};

            assign rem_next_reg = hit ? (rem_next - threshold)
                                      : rem_next;

            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    rad_s[k+1]   <= {W{1'b0}};
                    rem_s[k+1]   <= {W{1'b0}};
                    root_s[k+1]  <= {R{1'b0}};
                    valid_s[k+1] <= 1'b0;
                end else begin
                    valid_s[k+1] <= valid_s[k];

                    // 下一轮取更低的 2 位
                    rad_s[k+1] <= {rad_s[k][W-3:0], 2'b00};

                    rem_s[k+1]  <= rem_next_reg;
                    root_s[k+1] <= root_next;
                end
            end

        end
    endgenerate

    assign dout      = root_s[R];
    assign out_valid = valid_s[R];

endmodule
