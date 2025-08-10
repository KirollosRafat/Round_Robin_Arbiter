`timescale 1ns/1ps

module ring_counter_tb;

  parameter REQUESTER = 5;

  // Testbench signals
  logic clk;
  logic reset_n;
  logic [REQUESTER-1:0] Count;

  // Instantiate DUT
  ring_counter #(.REQUESTER(REQUESTER)) dut (
    .clk(clk),
    .reset_n(reset_n),
    .Count(Count)
  );

  // Clock Generation (10ns period)
  initial clk = 0;
  always #5 clk = ~clk;

  // Stimulus
  initial begin
    $display("Time\treset_n\tCount");
    $monitor("%0t\t%b\t%b", $time, reset_n, Count);

    // Initialize
    reset_n = 0;
    @(posedge clk);
    @(posedge clk);
    
    reset_n = 1;

    @(posedge clk);
    release dut.counter;

    // Observe counter for several cycles
    repeat (10) @(posedge clk);

    $finish;
  end

endmodule

