module Register_File (
    input  logic  clk,
    input  logic [4:0]  rs1,
    input  logic [4:0]  rs2,
    input  logic [4:0]  rd,
    input  logic [31:0] dataW,
    input  logic  RegWEn,
    output logic [31:0] rs1_data,
    output logic [31:0] rs2_data
    );
        logic [31:0] registers [0:31];

        //THIS IS FOR THE READING CASE
        always_comb begin
            rs1_data = (rs1 == 5'd0) ? 32'd0 : registers[rs1];
            rs2_data = (rs2 == 5'd0) ? 32'd0 : registers[rs2];
        end

        //THIS IS FOR WHEN WANT TO WRITE THE DATA
        always_ff @(posedge clk) begin
            if( RegWEn && rd != 5'd0) begin
                registers[rd] <= dataW;
            end
       end
        initial begin 
           $readmemh("./rtl/reg_file", registers);
        end
        

endmodule