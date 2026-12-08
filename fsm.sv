module fsm #(
    parameter logic [5:0] WAIT_COUNT = 6'd12, LED_BLINK = 6'd40
)
 (
    input logic clk,
    input logic rst_n,
    output logic done,
    output logic led,
    input logic trigger
);


/* User defined types and constants */

typedef enum logic[1:0] {
    IDLE,
    ACTIVE,
    WAIT
} state_t;


/* Local variables and signals */

state_t state, state_nxt;
logic [5:0] counter, counter_nxt;


/* Module internal logic */

/* State Sequencer Logic */
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= IDLE;
        counter <= 6'b0;
    end else begin
        state <= state_nxt;
        counter <= counter_nxt;
    end
end

/* Next State Decode Logic */
always_comb begin
    state_nxt = state;
    counter_nxt = counter;

    case (state)
        IDLE: begin
            if (trigger) begin
                state_nxt = WAIT;
                counter_nxt <= 6'h0;
            end
        end
        ACTIVE: begin
            if (counter == LED_BLINK) begin
                state_nxt = IDLE;
                counter_nxt = 6'h0;
            end else begin
                counter_nxt = counter + 1;
            end
        end
        WAIT: begin
            if(counter == WAIT_COUNT) begin
                state_nxt = ACTIVE;
                counter_nxt <= 6'h0;
            end else begin
            counter_nxt = counter + 1;
        end
    end
    endcase
end

/* Output Decode Logic */
always_comb begin
    done = 1'b0;

    case (state)
        IDLE: ;
        ACTIVE: begin
                done = 1'b1;
                if (counter[3]) begin
                    led = 1'b1;
                end
        end
    endcase
end

endmodule
