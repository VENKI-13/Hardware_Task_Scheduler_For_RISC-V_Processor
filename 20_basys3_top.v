module basys3_top(

    input clk,
    input btn_reset,

    input [3:0] sw,

    output led0,
    output led1,

    output [6:0] seg,
    output [3:0] an

);

//-----------------------------------
// Internal Signals
//-----------------------------------

wire [3:0] seven_seg_value;
wire [31:0] hw_cycles;

//-----------------------------------
// Scheduler System
//-----------------------------------

scheduler_system_top SYSTEM(

    .clk(clk),
    .reset(btn_reset),

    .switches(sw),

    .led0(led0),
    .led1(led1),

    .seven_seg_value(seven_seg_value),

    .hw_cycles(hw_cycles)

);

//-----------------------------------
// Seven Segment Decoder
//-----------------------------------

seven_segment SSD(

    .digit(seven_seg_value),
    .seg(seg)

);

//-----------------------------------
// Enable only first digit
//-----------------------------------

assign an = 4'b1110;

endmodule