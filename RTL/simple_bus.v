module simple_bus (
    input wire [3:0] address,
    input wire mem_read,
    input wire mem_write,
    input wire [3:0] cpu_write_data,

    input wire [3:0] ram_read_data,
    input wire [3:0] gpio_read_data,

    output wire [3:0] cpu_read_data,
    output wire [3:0] ram_address,
    output wire [3:0] ram_write_data,

    output wire [1:0] gpio_address,
    output wire [3:0] gpio_write_data,

    output wire ram_read,
    output wire ram_write,
    output wire gpio_write_enable
);

    wire ram_select;
    wire gpio_select;

    // Address decoding
    assign ram_select = (address <= 4'b0011);

    assign gpio_select = (address >= 4'b0100) &&
                         (address <= 4'b0110);

    // RAM connections
    assign ram_address = address;
    assign ram_write_data = cpu_write_data;

    assign ram_read = mem_read && ram_select;
    assign ram_write = mem_write && ram_select;

    // GPIO connections
    assign gpio_address = address[1:0];
    assign gpio_write_data = cpu_write_data;

    assign gpio_write_enable =
        mem_write && gpio_select &&
        (address != 4'b0110);

    // Read data selection
    assign cpu_read_data =
        (mem_read && ram_select)  ? ram_read_data :
        (mem_read && gpio_select) ? gpio_read_data :
        4'b0000;

endmodule
