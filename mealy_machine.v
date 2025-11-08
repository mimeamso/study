module mealy_machine(
    clk,
    n_rst,
    din,
    dout
);

input clk;
input n_rst;
input din;

output reg dout;

//parameter
parameter IDLE = 2'b00,
          STATE_A = 2'b01,
          STATE_B = 2'b10,
          STATE_C = 2'b11;

reg [1:0] c_state;
reg [1:0] n_state;

always @ (posedge clk or negedge n_rst) begin
    if (!n_rst)
        c_state <= IDLE;
    else
        c_state <= n_state;
end

always @ (c_state or din)
case (c_state)
    IDLE : begin
        n_state = (din == 1'b1) ? STATE_A : IDLE;
        dout = 1'b0;
    end
    STATE_A : begin
        n_state = (din == 1'b1) ? STATE_B : STATE_A;
        dout = (din==1'b1) ? 1'b1 : 1'b0;
    end
    STATE_B : begin
        n_state = (din == 1'b1) ? STATE_C : STATE_B;
        dout = (din==1'b1) ? 1'b1 : 1'b0;
    end
    STATE_C : begin
        n_state = (din == 1'b1) ? STATE_C : STATE_B;
        dout = (din==1'b1) ? 1'b1 : 1'b0;
    end
    
    default : begin
        n_state = IDLE;
        dout = 1'b0;
    end


endcase

endmodule