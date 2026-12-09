`timescale 1ns/1ps

module control_unit_tb;

    reg [3:0] opcode;

    wire reg_write;
    wire mem_read;
    wire mem_write;
    wire [2:0] alu_op;
    wire [1:0] result_sel;

    integer passed;
    integer failed;

    control_unit dut (
        .opcode(opcode),
        .reg_write(reg_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .alu_op(alu_op),
        .result_sel(result_sel)
    );

    task check;

        input [3:0] op;
        input exp_reg_write;
        input exp_mem_read;
        input exp_mem_write;
        input [2:0] exp_alu_op;
        input [1:0] exp_result_sel;

        begin
            opcode = op;
            #10;

            if ({reg_write, mem_read, mem_write,
                 alu_op, result_sel}
                !==
                {exp_reg_write, exp_mem_read,
                 exp_mem_write, exp_alu_op,
                 exp_result_sel}) begin

                $display("FAIL opcode=%b", op);
                failed = failed + 1;

            end
            else begin

                $display("PASS opcode=%b", op);
                passed = passed + 1;

            end
        end

    endtask

    initial begin

        passed = 0;
        failed = 0;

        // ADD
        check(4'b0000, 1'b1, 1'b0, 1'b0, 3'b000, 2'b00);

        // SUB
        check(4'b0001, 1'b1, 1'b0, 1'b0, 3'b001, 2'b00);

        // LOAD
        check(4'b0010, 1'b1, 1'b1, 1'b0, 3'b000, 2'b01);

        // STORE
        check(4'b0011, 1'b0, 1'b0, 1'b1, 3'b000, 2'b00);

        // MOVI
        check(4'b0100, 1'b1, 1'b0, 1'b0, 3'b000, 2'b10);

        // AND
        check(4'b0101, 1'b1, 1'b0, 1'b0, 3'b010, 2'b00);

        // OR
        check(4'b0110, 1'b1, 1'b0, 1'b0, 3'b011, 2'b00);

        // XOR
        check(4'b0111, 1'b1, 1'b0, 1'b0, 3'b100, 2'b00);

        // NOT
        check(4'b1000, 1'b1, 1'b0, 1'b0, 3'b101, 2'b00);

        // Unused opcodes
        check(4'b1001, 1'b0, 1'b0, 1'b0, 3'b000, 2'b00);
        check(4'b1010, 1'b0, 1'b0, 1'b0, 3'b000, 2'b00);
        check(4'b1011, 1'b0, 1'b0, 1'b0, 3'b000, 2'b00);
        check(4'b1100, 1'b0, 1'b0, 1'b0, 3'b000, 2'b00);
        check(4'b1101, 1'b0, 1'b0, 1'b0, 3'b000, 2'b00);
        check(4'b1110, 1'b0, 1'b0, 1'b0, 3'b000, 2'b00);

        // NOP
        check(4'b1111, 1'b0, 1'b0, 1'b0, 3'b000, 2'b00);

        $display("------------------------");
        $display("Total tests: %0d", passed + failed);
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("------------------------");

        $finish;

    end

endmodule
