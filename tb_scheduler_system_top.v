`timescale 1ns/1ps

module tb_scheduler_system_top;

reg clk;
reg reset;
reg [3:0] switches;

wire led0;
wire led1;
wire [3:0] seven_seg_value;
wire [31:0] sw_cycles;

//-------------------------------------
// Instantiate DUT
//-------------------------------------

scheduler_system_top DUT(

    .clk(clk),
    .reset(reset),

    .switches(switches),

    .led0(led0),
    .led1(led1),

    .seven_seg_value(seven_seg_value),

    .sw_cycles(sw_cycles)

);

//-------------------------------------
// Clock Generation
//-------------------------------------

initial
begin
    clk = 0;
    forever #5 clk = ~clk;      // 10 ns clock period
end

//-------------------------------------
// Test Sequence
//-------------------------------------

initial
begin

    // Initialize
    reset = 1;
    switches = 4'b0000;

    #20;

    reset = 0;

    // Request Task 0
    switches = 4'b0001;

    #200;

    $display("--------------------------------");
    $display("Software Scheduler Cycle Count = %0d", sw_cycles);
    $display("--------------------------------");

    $finish;

end

endmodule