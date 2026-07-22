module task_generator(
    input  [3:0] switches,
    output [3:0] task_request
);

assign task_request = switches;

endmodule