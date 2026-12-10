//Understanding of Task
//Assume class consists of three data members a, b, and c each of size 4-bit. 
//Create a task inside the class that returns the result of the addition of data members. 
//The task must also be capable of sending the value of a, b, c, and result to the console. 
//Verify code for a = 1, b = 2, and c = 4. Share your SV Code.

class addition;
  bit [3:0] a, b, c;
  
  function new(input bit [3:0] a = 'b0, input bit [3:0] b ='b0, input bit [3:0] c = 'b0);
    this.a=a;
    this.b=b;
    this.c=c;
  endfunction
  
  task add_display();
    bit [4:0] result;
    result = a+b+c;
    $display("Value of a:%0d, b:%0d, c:%0d, Result:%0d",a,b,c, result);
  endtask
  
endclass

module tb;
  
  addition add;
  
  initial begin 
    add = new(1,2,4);
    add.add_display();
  end
  
endmodule