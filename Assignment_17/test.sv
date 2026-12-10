//Assume generator class consists of three 8-bit data members (x,y, and z). 
//Write a code to generate 20 random values for all the data members at an interval of 20 ns. 
//Random values for all data members should range from 0 to 50. Share your SV Code.

`timescale 1ns/1ns

class generator;
randc bit [7:0] x, y, z;
constraint datamembers_xy {
      x inside {[0:50]};
      y inside {[0:5],[5:50]};
}
extern constraint datamembers_z;
extern function void display(input int i);
endclass

constraint generator::datamembers_z {
    !(z > 50);
}

function void generator::display(input int i);
    $display("%0tns >> %0d.Value of x:%0d , y:%0d , z:%0d",$time,i,x,y,z);
endfunction

module tb;

generator g;

initial begin
    g = new();
    for(int i=0;i<20;i++) begin
        g.randomize();
        g.display(i+1);
        #20;
    end
end

endmodule