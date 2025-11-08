`timescale 1ns/10ps
`define T_CLK 10

module tb_moore_mealy;

//input
reg clk,n_rst;
reg din;

//output
wire dout_mealy;
wire dout_moore;

initial clk = 1'b1;
always #(`T_CLK/2) clk = ~clk;

initial begin
    n_rst = 1'b0;
    #(`T_CLK*0.9) n_rst =1'b1;
end

initial begin
    din =1'b0;
    wait(n_rst==1'b1) din = 1'b0;
    #(`T_CLK)     din = 1'b0;
    #(`T_CLK)     din = 1'b1;
    #(`T_CLK)     din = 1'b1;
    #(`T_CLK)     din = 1'b0;
    #(`T_CLK)     din = 1'b0;
    #(`T_CLK)     din = 1'b1;
    #(`T_CLK)     din = 1'b0;
    #(`T_CLK)     din = 1'b1;
    #(`T_CLK)     din = 1'b1;
    #(`T_CLK)     din = 1'b1;
    #(`T_CLK)     din = 1'b0;
    #(`T_CLK*3)   $stop;
 end

 moore_machine u_moore_machine(
    .clk(clk),
    .n_rst(n_rst),
    .input_signal(din),
    .output_signal(dout_moore)
 );

 mealy_machine u_mealy_machine(
    .clk(clk),
    .n_rst(n_rst),
    .din(din),
    .dout(dout_mealy)
 );



endmodule
