`timescale 1ns/1ps

module simple_bus_tb;

    reg [3:0] address;
    reg mem_read;
    reg mem_write;
    reg [3:0] cpu_write_data;
    reg [3:0] ram_read_data;
    reg [3:0] gpio_read_data;

    wire [3:0] cpu_read_data;
    wire [3:0] ram_address;
    wire [3:0] ram_write_data;
    wire [3:0] gpio_write_data;
    wire [1:0] gpio_address;

    wire ram_read;
    wire ram_write;
    wire gpio_write_enable;

    integer passed;
    integer failed;

    simple_bus dut (
        .address(address),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .cpu_write_data(cpu_write_data),
        .ram_read_data(ram_read_data),
        .gpio_read_data(gpio_read_data),
        .cpu_read_data(cpu_read_data),
        .ram_address(ram_address),
        .ram_write_data(ram_write_data),
        .gpio_address(gpio_address),
        .gpio_write_data(gpio_write_data),
        .ram_read(ram_read),
        .ram_write(ram_write),
        .gpio_write_enable(gpio_write_enable)
    );

    task check;

        input [3:0] addr;
        input rd;
        input wr;

        input exp_ram_read;
        input exp_ram_write;
        input exp_gpio_write;
        input [3:0] exp_read_data;
        input [1:0] exp_gpio_address;

        begin
            address = addr;
            mem_read = rd;
            mem_write = wr;

            #10;

            if (ram_read === exp_ram_read &&
                ram_write === exp_ram_write &&
                gpio_write_enable === exp_gpio_write &&
                cpu_read_data === exp_read_data &&
                gpio_address === exp_gpio_address &&
                ram_address === addr &&
                ram_write_data === cpu_write_data &&
                gpio_write_data === cpu_write_data) begin

                passed = passed + 1;
                $display("PASS address=%b", address);

            end
            else begin

                failed = failed + 1;
                $display("FAIL address=%b", address);

            end
        end

    endtask

    initial begin

        passed = 0;
        failed = 0;

        cpu_write_data = 4'b1010;
        ram_read_data = 4'b0101;
        gpio_read_data = 4'b0011;

        // RAM Read
        check(4'b0000, 1'b1, 1'b0,
              1'b1, 1'b0, 1'b0, 4'b0101, 2'b00);

        // RAM Write
        check(4'b0011, 1'b0, 1'b1,
              1'b0, 1'b1, 1'b0, 4'b0000, 2'b11);

        // GPIO Data Read
        check(4'b0100, 1'b1, 1'b0,
              1'b0, 1'b0, 1'b0, 4'b0011, 2'b00);

        // GPIO Data Write
        check(4'b0100, 1'b0, 1'b1,
              1'b0, 1'b0, 1'b1, 4'b0000, 2'b00);

        // GPIO Direction Read
        check(4'b0101, 1'b1, 1'b0,
              1'b0, 1'b0, 1'b0, 4'b0011, 2'b01);

        // GPIO Direction Write
        check(4'b0101, 1'b0, 1'b1,
              1'b0, 1'b0, 1'b1, 4'b0000, 2'b01);

        // GPIO Input Read
        check(4'b0110, 1'b1, 1'b0,
              1'b0, 1'b0, 1'b0, 4'b0011, 2'b10);

        // GPIO Input Write Protection
        check(4'b0110, 1'b0, 1'b1,
              1'b0, 1'b0, 1'b0, 4'b0000, 2'b10);

        // Invalid Address Read
        check(4'b0111, 1'b1, 1'b0,
              1'b0, 1'b0, 1'b0, 4'b0000, 2'b11);

        // Invalid Address Write
        check(4'b1111, 1'b0, 1'b1,
              1'b0, 1'b0, 1'b0, 4'b0000, 2'b11);

        // Idle
        check(4'b0000, 1'b0, 1'b0,
              1'b0, 1'b0, 1'b0, 4'b0000, 2'b00);

        $display("---------------------");
        $display("Total tests: %0d", passed + failed);
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("---------------------");

        $finish;

    end
endmodule
