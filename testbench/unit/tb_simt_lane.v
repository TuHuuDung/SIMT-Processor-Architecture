
`timescale 1ns/1ps

module tb_simt_lane;

    reg [7:0] a;
    reg [7:0] b;
    reg [2:0] alu_op;
    reg active;

    wire [7:0] result;
    wire zero;

    integer passed;
    integer failed;

    simt_lane uut (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .active(active),
        .result(result),
        .zero(zero)
    );

    task check_result;
        input [7:0] expected_result;
        input expected_zero;

        begin
            #10;

            if (result === expected_result &&
                zero === expected_zero) begin
                $display("PASS: result=%h zero=%b",
                         result, zero);
                passed = passed + 1;
            end
            else begin
                $display("FAIL: expected=%h zero=%b",
                         expected_result, expected_zero);
                $display("      actual=%h zero=%b",
                         result, zero);
                failed = failed + 1;
            end
        end
    endtask

    initial begin
        passed = 0;
        failed = 0;

        $display("===== SIMT LANE TEST START =====");

        // Test 1: Addition
        a = 8'd10;
        b = 8'd5;
        alu_op = 3'b000;
        active = 1'b1;
        check_result(8'd15, 1'b0);

        // Test 2: Subtraction
        a = 8'd10;
        b = 8'd5;
        alu_op = 3'b001;
        active = 1'b1;
        check_result(8'd5, 1'b0);

        // Test 3: AND
        a = 8'b11001100;
        b = 8'b10101010;
        alu_op = 3'b010;
        active = 1'b1;
        check_result(8'b10001000, 1'b0);

        // Test 4: Zero flag
        a = 8'd5;
        b = 8'd5;
        alu_op = 3'b001;
        active = 1'b1;
        check_result(8'd0, 1'b1);

        // Test 5: Inactive lane
        a = 8'd10;
        b = 8'd5;
        alu_op = 3'b000;
        active = 1'b0;
        check_result(8'd0, 1'b0);
        
        // Test 6: XOR
        a = 8'b11001100;
        b = 8'b10101010;
        alu_op = 3'b100;
        active = 1'b1;
        check_result(8'b01100110, 1'b0);

        $display("==============================");
        $display("LANE TEST SUMMARY");
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("==============================");

        $finish;
    end

endmodule
