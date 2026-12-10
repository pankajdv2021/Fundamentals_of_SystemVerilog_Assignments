//Understanding of function
//Create a function that generate and return 32 values of multiple of 8 
//(0, 8, 16, 24, 32, 40 .... 248). 
//Store this value in the local array of the testbench top and 
//also print the value of each element of this array on the console. Share your SV Code.


class constructor_example;
    int a, b, c;    
  function new(input int a=0, input int b=0, input int c=0);
		this.a=a;
      	this.b=b;
      	this.c=c;
    endfunction
endclass

module tb;
  constructor_example ce;
  initial begin
    ce = new(2,4,56);
    $display("Value a:%0d b:%0d c:%0d",ce.a,ce.b,ce.c);
  end
  
endmodule