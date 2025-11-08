module fulladd4(
  a,
  b,
  cin,
  sum,
  cout);
  
  input [3:0]a;
  input [3:0]b;
  input cin;
  
  output [3:0]sum;
  output cout;
  
  assign {cout,sum} = {1'b0,a} + {1'b0,b} + {4'h0,cin};
  

endmodule