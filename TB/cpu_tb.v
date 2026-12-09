`timescale 1ns/1ps

module cpu_tb;

    reg clk;
    reg reset;
    reg [3:0] gpio_in;

    wire [3:0] pc_out;
    wire [11:0] instruction_out;
    wire [3:0] alu_out;
    wire [3:0] gpio_out;
    wire [3:0] gpio_oe;

    integer passed;
    integer failed;

    cpu_top dut (
        .clk(clk),
        .reset(reset),
        .gpio_in(gpio_in),
        .pc_out(pc_out),
        .instruction_out(instruction_out),
        .alu_out(alu_out),
        .gpio_out(gpio_out),
        .gpio_oe(gpio_oe)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task check;
        input [3:0] actual;
        input [3:0] expected;

        begin
            if (actual === expected) begin
                passed = passed + 1;
                $display("PASS expected=%b actual=%b",
                         expected, actual);
            end
            else begin
                failed = failed + 1;
                $display("FAIL expected=%b actual=%b",
                         expected, actual);
            end
        end
    endtask

    task step;
        begin
            @(posedge clk);
            #1;
        end
    endtask

    initial begin

        passed = 0;
        failed = 0;

        reset = 1'b1;
        gpio_in = 4'b0011;

        step;
        check(pc_out, 4'b0000);

        @(negedge clk);
        reset = 1'b0;

        // MOVI R1
        step;
        check(dut.rf_unit.regs[1], 4'b0101);

        // MOVI R2
        step;
        check(dut.rf_unit.regs[2], 4'b0011);

        // ADD
        step;
        check(dut.rf_unit.regs[3], 4'b1000);

        // STORE RAM
        step;
        check(dut.dmem_unit.memory[0], 4'b1000);

        // SUB
        step;
        check(dut.rf_unit.regs[3], 4'b0010);

        // AND
        step;
        check(dut.rf_unit.regs[3], 4'b0001);

        // OR
        step;
        check(dut.rf_unit.regs[3], 4'b0111);

        // XOR
        step;
        check(dut.rf_unit.regs[3], 4'b0110);

        // NOT
        step;
        check(dut.rf_unit.regs[3], 4'b1010);

        // LOAD RAM
        step;
        check(dut.rf_unit.regs[3], 4'b1000);

        // MOVI R0
        step;
        check(dut.rf_unit.regs[0], 4'b1100);

        // GPIO Direction
        step;
        check(gpio_oe, 4'b1100);

        // GPIO Data
        step;
        check(gpio_out, 4'b1000);

        // GPIO Input
        step;
        check(dut.rf_unit.regs[2], 4'b0011);

        // NOP
        step;
        check(dut.rf_unit.regs[3], 4'b1000);

        // NOP and PC overflow
        step;
        check(pc_out, 4'b0000);

        $display("---------------------");
        $display("Total tests: %0d", passed + failed);
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("---------------------");

        $finish;

    end

endmodule
