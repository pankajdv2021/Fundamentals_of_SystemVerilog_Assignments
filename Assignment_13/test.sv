//Understanding of constructor
//Assume the class consists of three 8-bit data members a, b, and c. 
//Create a Custom Constructor that allows the user to update the value of these data members 
//while adding a constructor to the class. Test your code by adding the value of 2, 4, and 56 to a,
// b and c respectively. Share your SV Code.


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