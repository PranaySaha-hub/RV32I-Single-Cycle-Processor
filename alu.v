`timescale 1ns / 1ps
module ALU(
    input wire clk ,
    input wire [6:0] opcode,
    input wire [2:0] fnct3,
    input wire [6:0] funct7,
    input wire [31:0] S1,
    input wire [31:0] S2,
    output reg [31:0] out,
    output reg BR
    );
    wire is_r= (opcode == 7'b0110011);  // R type
    wire is_i = (opcode == 7'b0010011); // I type
    
    wire add_only = ! (is_r | is_i); 

    always @(*) begin 
        BR = 1'b0;                       
        if (opcode == 7'b1100011) begin
        case(fnct3 ) // BR 
        3'b000 : BR = (S1==S2);                            // beq
        3'b001 : BR = S1!=S2;                              // bne
        3'b100 : BR = ($signed(S1) < $signed(S2));         // blt
        3'b101 : BR = ($signed(S1) >= $signed(S2));        // bge, was unsigned (S1 < S2)
        3'b110 : BR = (S1 <  S2);                          // bltu
        3'b111:  BR = (S1 >= S2);                          // bgeu
        default: BR = 1'b0;                           
        endcase
        end
    end
    always @(*) begin 
    if (opcode== 7'b0110111) out=S2;// lui type
    else if(add_only) out=S1+S2;
    else 
    case(fnct3) 
        3'b000 : out = (is_r & funct7[5]) ? S1-S2 : S1+S2; 
        3'b001 : out = S1<<S2[4:0]; // CHANGED: removed stray 'e'
        3'b010 : out = ($signed(S1)<$signed(S2))? 32'b1 : 32'b0;
        3'b011 : out=(S1<S2) ? 32'b1 : 32'b0;
        3'b100 : out = S1^S2;
        3'b101 : if(funct7[5]) out=$signed(S1)>>>S2[4:0];   
                 else out=S1>>S2[4:0]; 
        3'b110 : out = S1|S2;
        3'b111 : out = S1&S2;
    endcase
   end     
endmodule