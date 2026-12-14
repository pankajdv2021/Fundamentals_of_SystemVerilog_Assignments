//Generate values between 0 to 7 for addr signal when wr is high and values between 8 to 15 when wr is low. 
//Generator code is mentioned in the Instruction tab. 
//Verify your code for 20 iterations by sending values of both wr and addr on a console. 
//Share your SV Code.

class generator;
  rand bit [3:0] addr;
  rand bit wr;
  /////////////////add constraint 
 constraint addr_wr_ctrl {
    if (wr == 1){
      addr inside {[0:7]};
    }
    else {
      addr inside {[8:15]};
    }
 }
endclass

/////////////////Add testbench top code
module tb;
generator g;
initial begin
  for(int i =0; i<20; i++) begin
    g = new();
    g.randomize();
    $display("%0t | addr:%0d wr:%0d",$time, g.addr, g.wr);
    #10;
  end
end
endmodule