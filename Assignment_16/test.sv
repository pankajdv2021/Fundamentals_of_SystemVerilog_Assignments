//Assume generator class consists of three 8-bit data members (x,y, and z). 
//Write a code to generate 20 random values for all the data members at an interval of 20 ns. 
//Share your SV Code.

`timescale 1ns/1ns

class generator;
randc bit [7:0] x,y,z;
//constraint c {x>1000;}
endclass

module tb;

generator g;
initial begin
    g = new();
    for (int i =0; i<20; i++) begin
        assert(g.randomize()) else
        begin
            $display("Randomization Failed");
            $finish();
        end
        $display("%0d.Value of x: %0d, y: %0d, z: %0d", i+1,g.x,g.y,g.z);
        #20;
    end
end

endmodule