//Understanding of function
//Create a function that will perform the multiplication of the two unsigned integer variables. 
//Compare values return by function with the expected result and if both values match send 
//'Test Passed' to Console else send 'Test Failed'. Share your SV Code.

module tb;
  function int unsigned multiplication(input int unsigned a, input int unsigned b);
    return a*b;
  endfunction
  
  int unsigned tmp, a, b;
  
  initial begin
    a = 5;
    b = 2;
    tmp = multiplication(a,b);
    if(tmp == (a*b)) $display("Test Passed");
    else $display("Test Failed");
  end
  
endmodule