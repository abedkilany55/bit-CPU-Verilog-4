`timescale 1ns/1ps

module gpio_tb;

    reg clk;
    reg reset;
    reg write_enable;
    reg [1:0] address;
    reg [3:0] write_data;
    reg [3:0] gpio_in;

    wire [3:0] gpio_out;
    wire [3:0] gpio_oe;
    wire [3:0] read_data;

    integer passed;
    integer failed;

    gpio dut (
        .clk(clk),
        .reset(reset),
        .write_enable(write_enable),
        .address(address),
        .write_data(write_data),
        .gpio_in(gpio_in),
        .gpio_out(gpio_out),
        .gpio_oe(gpio_oe),
        .read_data(read_data)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Write task
    task write_reg;
        input [1:0] addr;
        input [3:0] data;

        begin
            @(negedge clk);
            address = addr;
            write_data = data;
            write_enable = 1'b1;

            @(posedge clk);
            #1;
            write_enable = 1'b0;
        end
    endtask

    // Check task
    task check;
        input [3:0] actual;
        input [3:0] expected;

        begin
            if (actual === expected) begin
                passed = passed + 1;
                $display("PASS actual=%b", actual);
            end
            else begin
                failed = failed + 1;
                $display("FAIL expected=%b actual=%b",
                         expected, actual);
            end
        end
    endtask

    initial begin

        passed = 0;
        failed = 0;

        reset = 1'b1;
        write_enable = 1'b0;
        address = 2'b00;
        write_data = 4'b0000;
        gpio_in = 4'b0000;

        // Test 1 and 2: Reset
        @(posedge clk);
        #1;
        check(gpio_out, 4'b0000);
        check(gpio_oe, 4'b0000);

        @(negedge clk);
        reset = 1'b0;

        // Test 3: Direction register
        write_reg(2'b01, 4'b1100);
        check(gpio_oe, 4'b1100);

        // Test 4: Data register
        write_reg(2'b00, 4'b1010);
        check(gpio_out, 4'b1010);

        // Test 5: Read data register
        address = 2'b00;
        #1;
        check(read_data, 4'b1010);

        // Test 6: Read direction register
        address = 2'b01;
        #1;
        check(read_data, 4'b1100);

        // Test 7: External input
        @(negedge clk);
        gpio_in = 4'b0011;
        address = 2'b10;

        repeat (2) @(posedge clk);
        #1;
        check(read_data, 4'b0011);

        // Test 8: Write disabled
        @(negedge clk);
        address = 2'b00;
        write_data = 4'b1111;
        write_enable = 1'b0;

        @(posedge clk);
        #1;
        check(gpio_out, 4'b1010);

        // Test 9 and 10: Read-only register
        write_reg(2'b10, 4'b1111);
        check(gpio_out, 4'b1010);
        check(read_data, 4'b0011);

        // Test 11: Invalid address
        address = 2'b11;
        #1;
        check(read_data, 4'b0000);

        // Test 12 and 13: Reset again
        @(negedge clk);
        reset = 1'b1;

        @(posedge clk);
        #1;
        check(gpio_out, 4'b0000);
        check(gpio_oe, 4'b0000);

        $display("---------------------");
        $display("Total tests: %0d", passed + failed);
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("---------------------");

        $finish;

    end

endmodule
