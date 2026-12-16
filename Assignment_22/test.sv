//Understanding of Inter Process Communication
//Code for transaction class is mentioned in the Instruction tab. 
//Write a code to send transaction data between generator and driver. 
//Also, verify the data by printing the value of data members of Generator and Driver. 
//Share your SV Code.

class transaction;

bit [7:0] addr = 7'h12;
bit [3:0] data = 4'h4;
bit we = 1'b1;
bit rst = 1'b0;

endclass

class generator;

mailbox #(transaction) gen2drv_mbx;
transaction t; 

task run();
    t = new();
    gen2drv_mbx.put(t);
    $display("[GEN] Sent addr:%0x data:%0x we:%0b rst:%0b",t.addr,t.data,t.we,t.rst);
endtask
endclass

class driver;

mailbox #(transaction) gen2drv_mbx;
transaction tc;

task run();
    gen2drv_mbx.get(tc);
    $display("[DRV] Received addr:%0x data:%0x we:%0b rst:%0b",tc.addr,tc.data,tc.we,tc.rst);
endtask
endclass

module tb;
    generator g;
    driver d;
    mailbox #(transaction) mbx;

    initial begin
        mbx = new();
        g = new();
        d = new();
        g.gen2drv_mbx = mbx; //This step can be achieved by using custom constructor 
        d.gen2drv_mbx = mbx; //on generator and driver class def respectively
        fork
            g.run();
            d.run();
        join
    end
endmodule