//Understanding of fork join
//Create two tasks each capable of sending a message to Console at a fixed interval. 
//Assume Task1 sends the message 'Task 1 Trigger' at an interval of 20 ns while Task2 sends the message 'Task 2 Trigger' at an interval of 40 ns. 
//Keep the count of the number of times Task 1 and Task 2 trigger by adding a variable for keeping the track of task execution and incrementing with each trigger. 
//Execute both tasks in parallel till 200 nsec. 
//Display the number of times Task 1 and Task 2 executed after 200 ns before calling $finish for stopping the simulation. Share your SV Code.
`timescale 1ns/1ns

module tb;

int i, j = 0;
event task1_done, task2_done;

task Task1();
    forever begin
        #20;
        $display("%0t : Task 1 Trigger",$time);
        i++;
        ->task1_done;
    end
endtask

task Task2();
    forever begin
        #40;
        $display("%0t : Task 2 Trigger",$time);
        j++;
        ->task2_done;
    end
endtask

task timer_and_display();
   #200;
   fork
   wait(task1_done.triggered);
   wait(task2_done.triggered);
   //@(task1_done);
   //@(task2_done);
   join
   $display("task1_count:%0d | task2_count:%0d",i,j);
   $finish();
endtask

initial begin
    fork
        Task1();
        Task2();
        timer_and_display();
    join
end
endmodule