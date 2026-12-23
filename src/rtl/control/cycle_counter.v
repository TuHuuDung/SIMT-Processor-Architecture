module cycle_counter (
    input wire clk,
    input wire reset,
    input wire enable,
    output reg [31:0] cycle_count
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            cycle_count <= 32'b0;
        end
        else if (enable) begin
            cycle_count <= cycle_count + 1'b1;
        end
    end

endmodule