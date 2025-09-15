module top (
    input logic clk,
    input logic reset, 
    output logic [31:0] result
);

// PC WIRES
logic [31:0] PC;
logic [31:0] pc;
logic [31:0] pc_next;
logic [31:0] pc_plus_4;
logic [31:0] alu_result;
logic pc_sel;

// INSTRUCTION MEMORY WIRES
logic [31:0] inst;

// REGISTER FILES DATA
logic [4:0]  rs1;
logic [4:0]  rs2;
logic [4:0]  rd;
logic [31:0] dataW;
logic [31:0] rs1_data;
logic [31:0] rs2_data;
logic  RegWEn;

// IMMEDIATE GENERATER WIRES
logic [2:0] imm_sel;
logic [31:0] imm_out;

// ALU UNIT WIRES
logic [31:0] a;           // First operand
logic [31:0] b;           // Second operand
logic [3:0]  alu_sel;     // ALU operation selector
logic zero;
logic negative;
logic carry;
logic borrow;
logic overflow;


pc_mux pcmux (
    .pc_sel(pc_sel),
    .alu_result(alu_result),
    .pc_plus_4(pc_plus_4),
    .pc_next(pc_next)
);

program_counter ProgramCounter (
    .clk(clk),
    .reset(reset),
    .pc_next(pc_next),
    .pc_plus_4(pc_plus_4),
    .PC(PC)
);

Instruction_Memory IMEM (
    .pc(PC),
    .inst(inst)
);

Register_File reg_file(
    .clk(clk),
    .reset(reset),
    .rs1(inst[19:15]),
    .rs2(inst[24:20]),
    .rd(inst[11:7]),
    .dataW(dataW),
    .rs1_data(rs1_data),
    .rs2_data(rs2_data),
    .RegWEn(RegWEn)
);

immediate_generater imm_gen (
    .inst(inst),
    .imm_sel(imm_sel),
    .imm_out(imm_out)
);

alu alu_unit (
    .a(rs1_data),
    .b(rs2_data),
    .alu_sel(alu_sel),
    .alu_result(alu_result),
    .zero(zero),
    .carry(carry),
    .borrow(borrow),
    .overflow(overflow)
);

endmodule