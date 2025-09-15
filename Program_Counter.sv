module program_counter (
    input logic clk ,
    input logic reset,
    input logic [31:0] pc_plus_4,
    output logic [31:0]PC    
);
    assign pc_plus_4 = PC + 32'd4;

    always_ff @(posedge clk or posedge reset) begin
        if(reset) begin
            PC <= 32'h0;
        end else begin 
            PC <= pc_next;
    end
    end
endmodule

module pc_mux(
    input logic pc_sel,
    input logic [31:0] alu_result,
    input logic [31:0] pc_plus_4,
    output logic [31:0] pc_next
);
    assign pc_next = pc_sel ? alu_result : pc_plus_4;
endmodule 