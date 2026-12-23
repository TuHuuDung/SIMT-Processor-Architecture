// Fixed-priority baseline scheduler. Lowest numbered pending group wins.
module simple_scheduler #(
    parameter GROUPS = 4,
    parameter ID_WIDTH = (GROUPS <= 1) ? 1 : $clog2(GROUPS)
) (
    input wire [GROUPS-1:0] request,
    output reg valid,
    output reg [ID_WIDTH-1:0] group_id
);
    integer i;
    always @* begin
        valid = 1'b0;
        group_id = {ID_WIDTH{1'b0}};
        // Scan upward and lock the first match: group 0 has highest priority.
        for (i = 0; i < GROUPS; i = i+1) begin
            if (request[i] && !valid) begin
                valid = 1'b1;
                group_id = i;
            end
        end
    end
endmodule
