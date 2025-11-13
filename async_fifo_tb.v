module async_fifo_tb();

parameter DW = 32,
          FIFO_DEPTH = 8;

localparam PTR_W = $clog2(FIFO_DEPTH) + 2;

reg                           clk_s_tb         ;
reg                           clk_d_tb         ;
reg                           rst_s_tb         ;
reg                           rst_d_tb         ;

reg                           push_tb          ;
reg                           pop_tb           ;

reg        [DW-1:0]           data_in_tb       ;
wire       [DW-1:0]           data_out_tb      ;

wire                          empty_tb         ;
wire                          full_tb          ;
wire       [$clog2(FIFO_DEPTH):0]        fill_lvl_s_tb    ;
wire       [$clog2(FIFO_DEPTH):0]        fill_lvl_d_tb    ;

async_fifo #(.DW(DW),
             .FIFO_DEPTH(FIFO_DEPTH)
           )
           async_fifo_inst
           (
            .clk_s         (clk_s_tb         ),
            .clk_d         (clk_d_tb         ),
            .rst_s         (rst_s_tb         ),
            .rst_d         (rst_d_tb         ),
            .push          (push_tb          ),
            .pop           (pop_tb           ),
            .data_in       (data_in_tb       ),
            .data_out      (data_out_tb      ),
            .empty         (empty_tb         ),
            .full          (full_tb          ),
            .fill_lvl_s    (fill_lvl_s_tb    ),
            .fill_lvl_d    (fill_lvl_d_tb    )
          );

initial
begin
  clk_s_tb = 1'b0;
  rst_s_tb = 1'b1;

  push_tb = 1'b0;
  data_in_tb = {DW{1'b0}};

  repeat(3) @(posedge clk_s_tb) ; rst_s_tb = #0 1'b0;
  repeat(10) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'haaaaaaaa;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(2) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'hbbbbbbbb;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(2) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'hcccccccc;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(2) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'hdddddddd;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;



  repeat(40) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'haaaaaaaa;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'hbbbbbbbb;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'hcccccccc;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'hdddddddd;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'heeeeeeee;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'hffffffff;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'h11111111;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'h22222222;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;
  repeat(3) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
                                  data_in_tb = #0 32'h33333333;
  repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
                                  data_in_tb = #0 32'h0;

 // repeat(400) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'haaaaaaaa;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'hbbbbbbbb;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'hcccccccc;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'hdddddddd;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'heeeeeeee;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'hffffffff;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'h11111111;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'h22222222;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b1;
 //                                 data_in_tb = #0 32'h33333333;
 // repeat(1) @(posedge clk_s_tb) ; push_tb = #0 1'b0;
 //                                 data_in_tb = #0 32'h0;

  #5000 $finish;

end

initial
begin
  clk_d_tb = 1'b0;
  rst_d_tb = 1'b1;

  pop_tb = 1'b0;

  repeat(3)@(posedge clk_d_tb) ; rst_d_tb = #0 1'b0;

  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;

  repeat(30)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;
  repeat(2)@(posedge clk_d_tb) ; pop_tb = #0 1'b1;
  repeat(1)@(posedge clk_d_tb) ; pop_tb = #0 1'b0;

end

always
begin
  #5 clk_s_tb = ~clk_s_tb;
end

always
begin
  #20 clk_d_tb = ~clk_d_tb;
end

initial
begin
  $dumpfile("async_fifo_tb.vcd");
  $dumpvars(0,async_fifo_tb);
end

endmodule
