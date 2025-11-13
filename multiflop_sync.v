//module multiflop_sync(
//  input clk,
//  input rst,
//  input ip,
//  output op
//);
//
//reg f1_o, f2_o;
//
//always@(posedge clk or posedge rst)
//begin
//  if(rst)
//  begin
//    f1_o <= 1'b0;
//    f2_o <= 1'b0;
//  end
//  else
//  begin
//    f1_o <= ip;
//    f2_o <= f1_o;
//  end
//end
//
//assign op = f2_o;
//
//endmodule


//module multiflop_sync #(
//  parameter STG = 2,
//  parameter IPW = 3
//)
//(
//  input clk,
//  input rst,
//  input [IPW-1:0] ip,
//  output  [IPW-1:0] op
//);
//
////parameter [2:0] STG = 2;
//
//reg [(STG*IPW)-1:0] ff;
//
//integer i;
//
//always@(posedge clk or posedge rst)
//begin
//  if(rst)
//  begin
//    for (i=0; i <STG ; i=i+1)
//    begin
//      ff[i+:IPW] <= {IPW{1'b0}};
//    end
//  end
//  else
//  begin
//    ff[0] <= ip;
//    for (i=1; i <STG ; i=i+1)
//      ff[i] <= ff[i-1];
//  end
//end
//
//assign op = ff[(STG-1)+:IPW];
//
//endmodule


//module multiflop_sync #(
//  parameter STG = 2,
//  parameter IPW = 3
//)
//(
//  input clk,
//  input rst,
//  input [IPW-1:0] ip,
//  output  [IPW-1:0] op
//);
//
//reg [(STG*IPW)-1:0] ff;
//
//always@(posedge clk or posedge rst)
//begin
//  if(rst)
//    ff <= {STG*IPW{1'b0}};
//  else
//    ff <= {ff[((STG-1)*IPW)-1 : 0],ip};
//end
//assign op = ff[(STG*IPW-1)-:IPW];
//
//endmodule


module multiflop_sync #(
  parameter STG = 2,
  parameter IPW = 3
)
(
  input               clk,
  input               rst,
  input   [IPW-1:0]   ip,
  output  [IPW-1:0]   op
);

//parameter [2:0] STG = 2;

reg [(STG*IPW)-1:0] ff;

always@(posedge clk or posedge rst)
begin
  if(rst)
    ff[0+:IPW] <= {IPW{1'b0}};
  else
    ff[0+:IPW] <= ip;
end

genvar gvi;
generate
for (gvi=1; gvi<STG ; gvi=gvi+1)
begin
always@(posedge clk or posedge rst)
begin
  if(rst)
  begin
    ff[(gvi*IPW)+:IPW] <= {IPW{1'b0}};
  end
  else
  begin
      ff[(gvi*IPW) +:IPW] <= ff[((gvi-1)*IPW)  +: IPW];
  end
end
end
endgenerate

assign op = ff[(STG*IPW-1)-:IPW];

endmodule



