module fsm_test;


/* Local variables and signals */

localparam logic [5:0] LED_BLINK = 6'd12;

logic clk, rst_n;

logic trigger, done;


/* Submodules placement */

fsm #(
    .LED_BLINK(LED_BLINK)
) dut (
    .clk,
    .rst_n,
    .done,
    .led,
    .trigger
);


/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_non_triggered_fsm();
    for (int i = 0; i < 25; ++i) begin
        assert (!done) else begin
            $error("done: exp: %b, rcv: %b", 1'b0, done);
        end
        @(negedge clk);
    end
endtask

task test_triggered_fsm();
    @(negedge clk);
    trigger = 1'b1;

    fork
        begin
            @(negedge clk);            
			trigger = 1'b0;
        end
        begin
            for (int i = 0; i < LED_BLINK; ++i) begin
                @(negedge clk);
                assert (!done) else begin
                    $error("done: exp: %b, rcv: %b", 1'b0, done);
                end
            end

            @(negedge clk);
            assert (done) else begin
                $error("done: exp: %b, rcv: %b", 1'b1, done);
            end
        end
    join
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
    trigger = 1'b0;

    reset();

    test_non_triggered_fsm();
    test_triggered_fsm();

    $finish();
end

endmodule