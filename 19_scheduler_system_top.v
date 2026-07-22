module scheduler_system_top(

    input clk,
    input reset,

    input [3:0] switches,

    output led0,
    output led1,

    output [3:0] seven_seg_value,
    output [31:0] hw_cycles

);

//----------------------------------
// Internal Signals
//----------------------------------

wire [3:0] task_request;
wire [1:0] selected_task;
wire task_valid;

wire start_count;
wire stop_count;

//----------------------------------
// Counter Control
//----------------------------------

assign start_count = |task_request;
assign stop_count  = task_valid;

//----------------------------------
// Task Generator
//----------------------------------

task_generator TG(
    .switches(switches),
    .task_request(task_request)
);

//----------------------------------
// Hardware Scheduler
//----------------------------------

hardware_scheduler HW_SCHED(
    .task_request(task_request),
    .selected_task(selected_task),
    .task_valid(task_valid)
);

//----------------------------------
// Performance Counter
//----------------------------------

performance_counter COUNTER(
    .clk(clk),
    .reset(reset),
    .start_count(start_count),
    .stop_count(stop_count),
    .cycle_count(hw_cycles)
);

//----------------------------------
// Task Executor
//----------------------------------

task_executor EXEC(
    .clk(clk),
    .reset(reset),
    .selected_task(selected_task),
    .task_valid(task_valid),
    .led0(led0),
    .led1(led1),
    .seven_seg_value(seven_seg_value)
);

endmodule