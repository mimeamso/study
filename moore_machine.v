module moore_machine(
    clk,
    n_rst,
    input_signal,
    output_signal
);


input clk, n_rst;
input input_signal;

output reg output_signal;


parameter IDLE = 2'b00,
          STATE_A = 2'b01,
          STATE_B = 2'b10,
          STATE_C = 2'b11;

//상태 레지스터
reg [1:0] current_state;
reg [1:0] next_state;


//initialize
always @ (posedge clk or negedge n_rst) begin
    if(!n_rst)
        current_state <= IDLE;
    else 
        current_state <= next_state;
end


always @ (current_state or input_signal)
    case(current_state)
        IDLE : begin
              next_state = (input_signal==1'b1) ? STATE_A : IDLE;
        end
        STATE_A : begin
              next_state = (input_signal ==1'b1) ? STATE_B : STATE_A;
        end
        STATE_B : begin
              next_state = (input_signal == 1'b1) ? STATE_C : STATE_B;
        end
        STATE_C : begin
              next_state = (input_signal == 1'b1) ? STATE_C : STATE_B;
        end
        default : begin
              next_state = IDLE;
        end
    endcase



always @ (posedge clk or negedge n_rst)
    if (!n_rst) 
        output_signal = 1'b0;
   else begin
        case (current_state)
            IDLE : output_signal <= 1'b0;
            STATE_A,STATE_B, STATE_C: output_signal <= 1'b1;
            default: output_signal <= 1'b0;
        endcase
    end


endmodule
