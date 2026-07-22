`timescale 1ns/1ps

module tb_scheduler_system_top_hw;

//-------------------------------------

reg clk;
reg reset;
reg [3:0] switches;

//-------------------------------------

wire led0;
wire led1;
wire [3:0] seven_seg_value;
wire [31:0] hw_cycles;

//-------------------------------------

scheduler_system_top DUT(

    .clk(clk),
    .reset(reset),

    .switches(switches),

    .led0(led0),
    .led1(led1),

    .seven_seg_value(seven_seg_value),

    .hw_cycles(hw_cycles)

);

//-------------------------------------

always #5 clk = ~clk;

//-------------------------------------

initial
begin

    clk = 0;
    reset = 1;
    switches = 4'b0000;

    #20;
    reset = 0;

    $display("Starting Task 0...");
    switches = 4'b0001;

    wait(DUT.task_valid);

    #10;

    $display("--------------------------------");
    $display("--------------------------------");

    #50;

    $finish;

end

endmodule