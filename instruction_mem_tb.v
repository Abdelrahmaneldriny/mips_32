module instruction_mem_tb;
reg [31:0] PC ;
wire [31:0] Instr ;

instruction_mem DUT  (
    .PC(PC),
    .Instr(Instr)
);

initial begin 
DUT.imem[0] = 32'hAAAA_AAAA ;
DUT.imem[1] = 32'hBBBB_BBBB ;
DUT.imem[2] = 32'hCCCC_CCCC ;

$monitor ("time = %0t | PC = %d | Instr = %h ", $time , PC , Instr );

PC = 32'h0000_0000 ; #10 ; 
PC = 32'h0000_0004 ; #10 ; 
PC = 32'h0000_0008 ; #10 ;

$stop ;
end 

endmodule 