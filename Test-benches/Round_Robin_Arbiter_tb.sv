`timescale 1ns/1ps

module Round_Robin_Arbiter_tb;

  // Testbench Signals
  logic clk;
  logic reset_n;
  logic [3:0] req;
  logic [3:0] grant;

  // Clock generation: 10ns period
  always #5 clk = ~clk;

  // DUT Instantiation
  Round_Robin_Arbiter uut (
    .clk(clk),
    .reset_n(reset_n),
    .req(req),
    .grant(grant)
  );

  // Reset and stimulus
  initial begin
    $display("Starting Round Robin Arbiter Testbench...");
    clk = 0;
    reset_n = 0;
    req = 4'b0000;

    // Apply reset
    #12;
    reset_n = 1;

    // Test 1: Single active requester
    @(posedge clk); req = 4'b0001;
    @(posedge clk);
    $display("Time: %0t | req: %b | grant: %b", $time, req, grant);

    // Test 2: Multiple active requesters
    @(posedge clk); req = 4'b1111;
    repeat (10) begin
      @(posedge clk);
      $display("Time: %0t | req: %b | grant: %b", $time, req, grant);
    end

    // Test 3: Change request pattern
    @(posedge clk); req = 4'b1010;
    repeat (8) begin
      @(posedge clk);
      $display("Time: %0t | req: %b | grant: %b", $time, req, grant);
    end

    // Test 4: No active requesters
    @(posedge clk); req = 4'b0000;
    @(posedge clk);
    $display("Time: %0t | req: %b | grant: %b", $time, req, grant);

    $display("Testbench completed.");
    $finish;
  end

endmodule

