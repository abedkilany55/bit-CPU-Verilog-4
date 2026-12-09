`timescale 1ns/1ps

module instruction_memory_tb;

    reg [3:0] address;
    wire [11:0] instruction;

    integer passed;
    integer failed;

    instruction_memory dut (
        .address(address),
        .instruction(instruction)
    );

    task check;

        input [3:0] addr;
        input [11:0] expected;

        begin
            address = addr;
            #10;

            if (instruction === expected) begin
                passed = passed + 1;
                $display("PASS address=%b instruction=%b",
                         address, instruction);
            end
            else begin
                failed = failed + 1;
                $display("FAIL address=%b expected=%b actual=%b",
                         address, expected, instruction);
            end
        end

    endtask

    initial begin

        passed = 0;
        failed = 0;

        // MOVI R1, 5
        check(4'b0000, 12'b0100_01_0101_00);

        // MOVI R2, 3
        check(4'b0001, 12'b0100_10_0011_00);

        // ADD
        check(4'b0010, 12'b0000_11_01_10_00);

        // STORE RAM
        check(4'b0011, 12'b0011_11_0000_00);

        // SUB
        check(4'b0100, 12'b0001_11_01_10_00);

        // AND
        check(4'b0101, 12'b0101_11_01_10_00);

        // OR
        check(4'b0110, 12'b0110_11_01_10_00);

        // XOR
        check(4'b0111, 12'b0111_11_01_10_00);

        // NOT
        check(4'b1000, 12'b1000_11_01_00_00);

        // LOAD RAM
        check(4'b1001, 12'b0010_11_0000_00);

        // MOVI R0, 12
        check(4'b1010, 12'b0100_00_1100_00);

        // GPIO Direction
        check(4'b1011, 12'b0011_00_0101_00);

        // GPIO Data
        check(4'b1100, 12'b0011_11_0100_00);

        // GPIO Input
        check(4'b1101, 12'b0010_10_0110_00);

        // NOP
        check(4'b1110, 12'b1111_0000_0000);
        check(4'b1111, 12'b1111_0000_0000);

        $display("---------------------");
        $display("Total tests: %0d", passed + failed);
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("---------------------");

        $finish;

    end

endmodule
