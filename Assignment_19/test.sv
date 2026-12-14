//Take the help of pseudo-random number generator to generate values for wr and rst signal. 
//rst should be low for apprx. 30% of time whie wr should be high for apprx. 50% of time. 
//Verify your code for 20 iterations by sending values of both wr and rst on a console. 
//Share your SV Code.

class generator; 
  rand bit rst;
  rand bit wr;
  /////////////////add constraint 
  constraint rst_wr_ctrl {
    rst dist {0:=30,1:=70};
    wr  dist {0:=50,1:=50};
  }
endclass

/////////////////Add testbench top code
module tb;
generator g;
initial begin
  g = new();
  for (int i=0;i<20;i++) begin
    g.randomize();
    $display("%0t | rst:%0d and wr:%0d",$time, g.rst, g.wr);
    #10;
  end
end
endmodule