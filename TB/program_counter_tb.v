`timescale 1ns/1ps

module program_counter_tb;

    reg clk;
    reg reset;
    wire [3:0] pc;

    integer passed;
    integer failed;
    integer i;

    program_counter dut (
        .clk(clk),
        .reset(reset),
        .pc(pc)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task check;
        input [3:0] expected;

        begin
            @(posedge clk);
            #1;

            if (pc === expected) begin
                passed = passed + 1;
                $display("PASS pc=%b", pc);
            end
            else begin
                failed = failed + 1;
                $display("FAIL expected=%b actual=%b",
                         expected, pc);
            end
        end
    endtask

    initial begin
        passed = 0;
        failed = 0;

        // Test reset
        reset = 1'b1;
        check(4'b0000);

        @(negedge clk);
        reset = 1'b0;

        // Test increment
        for (i = 1; i < 16; i = i + 1) begin
            check(i[3:0]);
        end

        // Test overflow
        check(4'b0000);

        // Test reset again
        check(4'b0001);

        @(negedge clk);
        reset = 1'b1;
        check(4'b0000);

        $display("---------------------");
        $display("Total tests: %0d", passed + failed);
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);

        $finish;
    end

endmodule
