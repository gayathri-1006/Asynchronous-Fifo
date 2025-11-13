module async_fifo#(
  parameter DW = 32,
  parameter FIFO_DEPTH = 8
)
  (
  input                                        clk_s         ,
  input                                        clk_d         ,
  input                                        rst_s         ,
  input                                        rst_d         ,

  input                                        push          ,
  input                                        pop           ,

  input        [DW-1:0]                        data_in       ,
  output       [DW-1:0]                        data_out      ,

  output                                       empty         ,
  output                                       full          ,
  output   reg [$clog2(FIFO_DEPTH):0]        fill_lvl_s    ,
  output   reg [$clog2(FIFO_DEPTH):0]        fill_lvl_d     

);

localparam PTR_W = $clog2(FIFO_DEPTH) + 1;

reg  [PTR_W-1:0] rd_ptr_s;
reg  [PTR_W-1:0] wr_ptr_s;

reg  [PTR_W-1:0] rd_ptr_d;
reg  [PTR_W-1:0] wr_ptr_d;

reg  [PTR_W-1:0] rd_ptr_d_grey;
wire [PTR_W-1:0] wr_ptr_d_grey;

wire [PTR_W-1:0] rd_ptr_s_grey;
reg  [PTR_W-1:0] wr_ptr_s_grey;

reg  [DW-1:0] fifo [FIFO_DEPTH-1:0];

reg  [(DW*FIFO_DEPTH)-1:0] mem_1d;

always@(posedge clk_s or posedge rst_s)
begin
  if(rst_s)
    wr_ptr_s <= {PTR_W{1'b0}};
  else
  begin
    if((push & !full))
      wr_ptr_s <= wr_ptr_s + 1'b1;
  end
end

integer i;
always@(posedge clk_s or posedge rst_s)
begin
  if (rst_s)
    for(i=0 ; i < FIFO_DEPTH ; i=i+1)
      fifo[i] <= {DW{1'b0}};
  else
  begin
    if(push & !full)
      fifo[wr_ptr_s[2:0]] <= data_in;
  end
end

always@(*)
begin
  wr_ptr_s_grey = grey_enc(wr_ptr_s);
end


multiflop_sync #(.STG(2),
                 .IPW(PTR_W))
               multiflop_sync_wr_ptr
               (.clk(clk_d),
                .rst(rst_d),
                .ip (wr_ptr_s_grey),
                .op (wr_ptr_d_grey)
              );

always@(*)
begin
  wr_ptr_d = bin_enc(wr_ptr_d_grey);
end

assign full = ( (wr_ptr_s[PTR_W-2:0] == rd_ptr_s[PTR_W-2:0]) & 
                     (wr_ptr_s[PTR_W-1] != rd_ptr_s[PTR_W-1]) );

always@(posedge clk_d or posedge rst_d)
begin
  if(rst_d)
    rd_ptr_d <= {PTR_W{1'b0}};
  else
  begin
    if(pop & !empty)
      rd_ptr_d <= rd_ptr_d + 1'b1;
  end
end

always@(*)
begin
  rd_ptr_d_grey = grey_enc(rd_ptr_d);
end

multiflop_sync #(.STG(2),
                 .IPW(PTR_W))
                 multiflop_sync_rd_ptr
                (.clk (clk_s),
                 .rst (rst_s),
                 .ip  (rd_ptr_d_grey),
                 .op  (rd_ptr_s_grey)
                );

always@(*)
begin
  rd_ptr_s = bin_enc(rd_ptr_s_grey);
end

assign empty = (rd_ptr_d == wr_ptr_d);

always@(*)
begin
  if(rd_ptr_s[PTR_W-1] == wr_ptr_s[PTR_W-1])
    fill_lvl_s = wr_ptr_s - rd_ptr_s;
  else
    fill_lvl_s = FIFO_DEPTH - ({1'b0,rd_ptr_s[PTR_W-2:0]} - {1'b0,wr_ptr_s[PTR_W-2:0]});
end

always@(*)
begin
  if(rd_ptr_d[PTR_W-1] == wr_ptr_d[PTR_W-1])
    fill_lvl_d = wr_ptr_d - rd_ptr_d;
  else
    fill_lvl_d = FIFO_DEPTH - ({1'b0,rd_ptr_d[PTR_W-2:0]} - {1'b0,wr_ptr_d[PTR_W-2:0]});
end

assign data_out = (pop & !empty) ? fifo[rd_ptr_d[PTR_W-2:0]] : {DW{1'b0}};

always@(*)
begin
    for(i=0 ; i< FIFO_DEPTH ; i = i+1)
      mem_1d[i*DW +: DW] = fifo[i];
end


function [PTR_W-1 : 0] grey_enc;
  input [PTR_W-1 :0] bin_ip;
  begin
    grey_enc = bin_ip;
    for (i = PTR_W-2 ; i>=0 ; i=i-1)
      grey_enc[i] = bin_ip[i+1] ^ bin_ip[i];
  end
endfunction


function [PTR_W-1 : 0] bin_enc;
  input [PTR_W-1 :0] grey_ip;
  begin
    bin_enc = grey_ip;
    for (i = PTR_W-2 ; i>=0 ; i=i-1)
      bin_enc[i] = bin_enc[i+1] ^ grey_ip[i];
  end
endfunction

endmodule

