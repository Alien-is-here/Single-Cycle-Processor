module Instruction_Memory  (
        input logic [31:0] pc,           
        output logic[31:0] instruction     
    );
        logic [31:0] mem [0:255];
        initial begin
            $readmemh("./rtl/instructions_input_file", mem);
         end 
         
         assign instruction =  mem[pc[31:2]];   // Mapping instruction memory to "32 down 2" is a method to handle instruction addressing efficiently in 32-bit architectures. 
                                        //By shifting addresses right by 2 bits, systems convert byte addresses to word addresses, 
                                        //aligning with the 4-byte instruction size and simplifying memory access and hardware design.
            
endmodule