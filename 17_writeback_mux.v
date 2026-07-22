module writeback_mux(

    input [31:0] alu_result,
    input [31:0] memory_data,

    input MemToReg,

    output [31:0] writeback_data

);

assign writeback_data =
            (MemToReg) ? memory_data :
                         alu_result;

endmodule