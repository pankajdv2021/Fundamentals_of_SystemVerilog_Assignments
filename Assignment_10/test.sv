//Understanding of Class
class integer_display; 
  int unsigned a, b, c; 
endclass

`timescale 1ns/1ps 
module tb; 
  integer_display id; 
  initial begin 
    id = new(); 
    id.a= 2; 
    id.b= 3; 
    id.c= 4; 
    #10; 
    $display("a=%0d, b = %0d, c = %0d",id.a,id.b,id.c); 
  end 
endmodule