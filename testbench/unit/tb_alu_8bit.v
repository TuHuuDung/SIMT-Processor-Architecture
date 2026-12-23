
`timescale 1ns/1ps

module tb_alu_8bit;

    reg [7:0] a;
    reg [7:0] b;
    reg [2:0] alu_op;

    wire [7:0] result;
    wire zero;

    integer passed;
    integer failed;

    alu_8bit uut (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .result(result),
        .zero(zero)
    );

    task check_result;
        input [7:0] expected;
        input expected_zero;
        begin
            #10;
            if (result === expected && zero === expected_zero) begin
                $display("PASS: op=%b result=%h", alu_op, result);
                passed = passed + 1;
            end
            else begin
                $display("FAIL: op=%b expected=%h actual=%h",
                         alu_op, expected, result);
                failed = failed + 1;
            end
        end
    endtask

    initial begin
        passed = 0;
        failed = 0;

        $display("===== ALU TEST START =====");

        // ADD
        a = 8'd10; b = 8'd5; alu_op = 3'b000;
        check_result(8'd15, 1'b0);

        // SUB
        a = 8'd10; b = 8'd5; alu_op = 3'b001;
        check_result(8'd5, 1'b0);

        // AND
        a = 8'b11001100; b = 8'b10101010;
        alu_op = 3'b010;
        check_result(8'b10001000, 1'b0);

        // OR
        a = 8'b11001100; b = 8'b10101010;
        alu_op = 3'b011;
        check_result(8'b11101110, 1'b0);

        // XOR
        a = 8'b11001100; b = 8'b10101010;
        alu_op = 3'b100;
        check_result(8'b01100110, 1'b0);

        // NOT A
        a = 8'b11110000; b = 8'd0;
        alu_op = 3'b101;
        check_result(8'b00001111, 1'b0);

        // Shift Left
        a = 8'd4; b = 8'd1; alu_op = 3'b110;
        check_result(8'd8, 1'b0);

        // Shift Right
        a = 8'd8; b = 8'd1; alu_op = 3'b111;
        check_result(8'd4, 1'b0);

        // Zero flag
        a = 8'd5; b = 8'd5; alu_op = 3'b001;
        check_result(8'd0, 1'b1);

        $display("==========================");
        $display("ALU TEST SUMMARY");
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("==========================");

        $finish;
    end

endmodule
