// Minimal valid/ready controller for a one-entry pipeline register.
module pipeline_controller (
    input wire valid_in, input wire downstream_ready, input wire valid_out,
    output wire accept_input, output wire issue_output, output wire stall
);
    assign issue_output = valid_out && downstream_ready;
    assign accept_input = !valid_out || downstream_ready;
    assign stall = valid_in && !accept_input;
endmodule
