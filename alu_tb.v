module alu_tb ;
reg [31:0] SrcA , SrcB ; 
reg [2:0] ALUControl ; 
wire [31:0] ALUResult ;
wire zero ;

alu DUT (
    .SrcA(SrcA),
    .SrcB(SrcB),
    .ALUControl(ALUControl),
    .ALUResult(ALUResult),
    .zero(zero)
);


initial begin 
    $monitor ("time = %0t | srcA = %d | SrcB = %d | ALUControl = %b | ALUResult = %d | zero = %b " , $time , SrcA , SrcB , ALUControl , ALUResult , zero ); 

    SrcA = 32'd10 ; SrcB = 32'd5 ; ALUControl = 3'b000 ; #10 ; 
    SrcA = 32'd10 ; SrcB = 32'd5 ; ALUControl = 3'b001 ; #10 ;
    SrcA = 32'd10 ; SrcB = 32'd5 ; ALUControl = 3'b010 ; #10 ;
    SrcA = 32'd10 ; SrcB = 32'd5 ; ALUControl = 3'b110 ; #10 ;
    SrcA = 32'd10 ; SrcB = 32'd5 ; ALUControl = 3'b111 ; #10 ;
    SrcA = 32'd5 ; SrcB = 32'd10 ; ALUControl = 3'b111 ; #10 ;
    
    SrcA = 32'd5 ; SrcB = 32'd5 ; ALUControl = 3'b110 ; #10 ;

end 
endmodule 