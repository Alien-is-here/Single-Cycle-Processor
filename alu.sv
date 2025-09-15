module ALU (
    input  logic [31:0] a,           // First operand
    input  logic [31:0] b,           // Second operand
    input  logic [3:0]  alu_sel,     // ALU operation selector
    output logic [31:0] alu_result      // ALU alu_result
    output logic zero,
    output logic negative,
    output logic carry,
    output logic borrow,
    output logic overflow
);
    // ALU operations
    localparam ALU_ADD  = 4'b0000;
    localparam ALU_SUB  = 4'b0001;

    logic [32:0] temp_add; 
    logic [32:0] temp_sub; 


always_comb begin
    alu_result   = 32'b0;
    carry    = 1'b0;
    overflow = 1'b0;

    case (alu_sel)
        ALU_ADD:    begin
            temp_add = {1'b0 , a} + {1'b0 , b};
            alu_result = temp_add[31:0];
            assign carry = temp_add[32];
             overflow = (a[31] == b[31]) && (alu_result[31] != a[31]);
        end

        ALU_SUB:    begin
            temp_sub = {1'b0, a} - {1'b0, b};
            alu_result   = temp_sub[31:0];
            borrow    = temp_sub[32]; // for borrow, depends on ISA def
            overflow = (a[31] != b[31]) && (alu_result[31] != a[31]);
        end

        4'b0010:    alu_result = a << b[4:0];
        4'b0011:    alu_result = ($signed(a) < $signed(b)) ? 32'b1 : 32'b0;
        4'b0100:   alu_result = (a < b) ? 32'b1 : 32'b0;
        4'b0101:    alu_result = a ^ b;
        4'b0110:    alu_result = a >> b[4:0];
        4'b0111:    alu_result = $signed(a) >>> b[4:0];
        4'b1000:     alu_result = a | b;
        4'b1001:    alu_result = a & b;
        default:    alu_result = 0;
    endcase
end

assign zero = (alu_result == 32'b0);
assign negative = alu_result[31];

endmodule