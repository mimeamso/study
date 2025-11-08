module fulladd16(
    A,
    B,
    Cin,
    Sum,
    Cout
);

input [15:0] A;
input [15:0] B;
input Cin;

output [15:0] Sum;
output Cout;

wire cout_1;
wire cout_2;
wire cout_3;

//low
fulladd4 u_fulladd4_0(
    .a(A[3:0]),
    .b(B[3:0]),
    .cin(Cin),
    .sum(Sum[3:0]),
    .cout(cout_1)
);

fulladd4 u_fulladd4_1(
    .a(A[7:4]),
    .b(B[7:4]),
    .cin(cout_1),
    .sum(Sum[7:4]),
    .cout(cout_2)
);

fulladd4 u_fulladd4_2(
    .a(A[11:8]),
    .b(B[11:8]),
    .cin(cout_2),
    .sum(Sum[11:8]),
    .cout(cout_3)
);

fulladd4 u_fulladd4_3(
    .a(A[15:12]),
    .b(B[15:12]),
    .cin(cout_3),
    .sum(Sum[15:12]),
    .cout(Cout)
);

endmodule