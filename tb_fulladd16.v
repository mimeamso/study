
`timescale 1ns/100ps

module tb_fulladder16;

//input 
reg [15:0] A;
reg [15:0] B;
reg Cin;

//output 
wire [15:0] Sum;
wire Cout;

fulladd16 u_fulladd16(
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

integer i,j,k;

initial begin
    A = 16'h0;
    B = 16'h0;
    Cin = 1'b0;

    for (i=0;i<16;i=i+1) begin
        for (j=0;j<16;j=j+1) begin
            for(k=0;k<2;k=k+1) begin
                #5 A=i; B=j; Cin=k;
            end
        end
    end
    #5 $stop;

end

initial begin
$monitor( "%d + %d + %d = %d" , A , B ,Cin,  Sum);
end

endmodule