module data_mem (
input clk , WE ,
input [31:0] A , WD , 
output [31:0] RD 

);

reg [31:0] dmem [0:63] ; 

assign RD = dmem[A[7:2]] ;

always @(posedge clk) begin 
    if (WE)begin
        dmem[A[7:2]] <= WD ;
    end  
end 

endmodule 