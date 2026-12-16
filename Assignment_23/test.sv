//Understanding of Inter Process Communication
//Code for transaction class is mentioned in the Instruction tab. 
//Write a code to send transaction data between generator and driver. 
//Also, verify the data by printing the value of data members of Generator and Driver in each transaction. 
//Execute the code for 10 random transactions. Share your SV Code.

`timescale 1ns/1ns

class transaction;

rand bit [7:0] a;
rand bit [7:0] b;
rand bit wr;

endclass

class generator;
mailbox #(transaction) mbx;
transaction t;
function new(mailbox #(transaction) mbx);
    this.mbx = mbx;
endfunction
task run();
    for(int i=0; i<10; i++) begin
    t = new();
    assert (t.randomize()) 
    else   $fatal("Randomization Failed");
    mbx.put(t);
    $display("[GEN] Sent : a:%0d b:%0d wr:%0d",t.a,t.b,t.wr);
    #10;
    end
endtask
endclass

class driver;
mailbox #(transaction) mbx;
transaction tc;
function new(mailbox #(transaction) mbx);
    this.mbx = mbx;
endfunction
task run();
    forever begin
        #5;
        mbx.get(tc);
        $display("[DRV] Received : a:%0d b:%0d wr:%0d",tc.a,tc.b,tc.wr);     
    end
endtask
endclass

module tb;
generator g;
driver d;
mailbox #(transaction) mbx;
initial begin
    mbx = new();
    g   = new(mbx);
    d   = new(mbx);
    fork
        g.run();
        d.run();
    join
end
endmodule