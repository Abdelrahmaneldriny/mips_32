module PC_tb;
reg clk , rst ; 
reg [31:0] PC_next ;
wire [31:0] PC ;

PC DUT (
    .clk(clk), 
    .rst(rst),
    .PC_next(PC_next),
    .PC(PC)
);

initial begin 
clk = 0 ;
forever #5 clk = ~clk ;
end 

initial begin 
rst = 1 ; #10 ;
rst = 0 ; #10 ; 
PC_next = 32'h0000_0004 ; #10 ;
PC_next = 32'h0000_0008 ; #10 ;
PC_next = 32'h0000_000C ; #10 ;
rst = 1 ; #10 ;
rst = 0 ; #10 ;

$finish ;
end

endmodule 
