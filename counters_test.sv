module counters_test;


/* Local variables and signals */

logic clk, rst_n, overflow;

logic [3:0] value0;
logic [3:0] value1;
logic enabled;


/* Submodules placement */

counters dut (
        .clk,
        .rst_n,
        .enabled,
        .value0,
        .value1,
        .overflow
);


/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_disabled_counter();
    enabled = 1'b0;

    reset();

    for (int i = 0; i < 14; ++i) begin
        $display("value0 = %d, value1 = %d", value0, value1);
        @(negedge clk);
        end
endtask

task test_enabled_counter();
    enabled = 1'b1;

    reset();

    for (int i = 0; i < 14; ++i) begin
        $display("value0 = %d, value1 - %d", value0, value1);
        @(negedge clk);
        end
endtask


/* Clock generation */

initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end


/* Test */

initial begin
    rst_n = 1'b1;
    enabled = 1'b0;

    test_disabled_counter();
    test_enabled_counter();

    $finish;
end

endmodule
