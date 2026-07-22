module alu_src_mux(

    input [31:0] reg_data,
    input [31:0] imm_data,

    input ALUSrc,

    output [31:0] alu_input

);

assign alu_input = (ALUSrc) ? imm_data : reg_data;

endmodule