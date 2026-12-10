//For the Generator code mentioned in the Instruction tab, 
//expected values for variable a ranges from 0 to 8, variable b ranges from 0 to 5. 
//Also, add logic to store the number of times randomization failed. 
//Print values of variables during each iteration and error count after generating 20 random values for a and b. 
//Add Constraint Code and Testbench top code to the Design. Share your SV Code.

class generator;
  
  randc bit [4:0] a;
  rand bit [5:0] b;
  
 
  
endclass

module tb;
generator g;
int error_count = 0;
initial begin
    g = new();
    for (int i=0;i<20;i++) begin
        if (!g.randomize() with { //inline constraints
            a inside {[0:8]};
            b inside {[0:5]};
        }) begin
            error_count++;
        end
        else
        $display("%0d.Value of a:%0d and b:%0d",i+1,g.a,g.b);
    end
    $display("Error Count:%0d",error_count);
end
endmodule