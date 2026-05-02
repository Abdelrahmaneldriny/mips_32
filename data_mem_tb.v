module data_mem_tb ;
reg [31:0] A , WD ;
reg WE ,clk;
wire [31:0] RD ;

data_mem DUT (
    .clk(clk), 
    .WE(WE), 
    .A(A),
    .WD(WD),
    .RD(RD)
);

initial begin 
    clk = 0 ;
    forever #5 clk = ~clk ; 
end

initial begin 
    A = 32'h0000_0000 ; WD = 32'hAAAA_AAAA ; WE = 1 ; #10 ;
    A = 32'h0000_0004 ; WD = 32'hBBBB_BBBB ; WE = 1 ; #10 ;
    A = 32'h0000_0008 ; WD = 32'hCCCC_CCCC ; WE = 1 ; #10 ;
    A = 32'h0000_000C ; WD = 32'hDDDD_DDDD ; WE = 1 ; #10 ;
    A = 32'h0000_0010 ; WD = 32'hEEEE_EEEE ; WE = 1 ; #10 ;
    A = 32'h0000_0014 ; WD = 32'hFFFF_FFFF ; WE = 1 ; #10 ;

    A = 32'h0000_0000 ; WE = 0 ; #10 ;
    A = 32'h0000_0004 ; WE = 0 ; #10 ;
    A = 32'h0000_0008 ; WE = 0 ; #10 ;
    A = 32'h0000_000C ; WE = 0 ; #10 ;
    A = 32'h0000_0010 ; WE = 0 ; #10 ;
    A = 32'h0000_0014 ; WE = 0 ; #10 ;

    $stop ;
end

endmodule 