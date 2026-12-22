`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer errors = 0;

    digital_controller dut(
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    task check;
        input expected;
        input [127:0] label;
        begin
            #1;
            if (output_y !== expected) begin
                $display("FAIL %0s expected=%b observed=%b", label, expected, output_y);
                errors = errors + 1;
            end else begin
                $display("PASS %0s expected=%b observed=%b", label, expected, output_y);
            end
        end
    endtask

    initial begin
        // T08: normal active case
        reset=0; enable=1; input_a=1; input_b=1; check(1'b1, "T08 normal");
        // Missing input represented by X; with other terms true, result is X.
        reset=0; enable=1; input_a=1'bx; input_b=1; check(1'bx, "MISSING input_a");
        // Constraint violation: non-binary/high-impedance input; result is unknown.
        reset=0; enable=1; input_a=1'bz; input_b=1; check(1'bx, "INVALID input_a=z");
        // Reset priority
        reset=1; enable=1; input_a=1; input_b=1; check(1'b0, "RESET priority");
        if (errors == 0) $display("ALL TESTS PASSED");
        else $display("TESTS FAILED: %0d", errors);
        $finish;
    end
endmodule
