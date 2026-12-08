module counters (
        input logic clk,
        input logic rst_n,
        input logic enabled,
        output logic [3:0] value0,
        output logic [3:0] value1,
        output logic overflow
);
logic overflow0;
logic overflow1;

counter #(.WIDTH(4), .MAX_COUNTER(5))
counter0 (
.clk(clk),
.rst_n(rst_n),
.enabled(enabled),
.value(value0),
.overflow(overflow0)
);

counter #(.WIDTH(4), .MAX_COUNTER(3))
counter1 (
.clk(clk),
.rst_n(rst_n),
.enabled(overflow0),
.value(value1),
.overflow(overflow1));

assign overflow = overflow1;

endmodule