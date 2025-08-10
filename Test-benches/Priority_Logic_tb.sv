module tb_priority_logic;

  localparam REQUESTER = 4;
  logic clk, reset_n, en;
  logic [REQUESTER-1:0] In;
  logic [REQUESTER-1:0] out;

  // Instantiate the module
  priority_logic #(REQUESTER) uut (
    .clk(clk),
    .reset_n(reset_n),
    .en(en),
    .In(In),
    .out(out)
  );

  // Clock generation
  initial clk = 0;
  always #5 clk = ~clk; // 100MHz clock

  // Test procedure
  initial begin
    $display("Starting Testbench...");
    reset_n = 0;
    en = 0;
    In = 0;
    #10;
    
    reset_n = 1;
    en = 1;

    // Test 1: No input active
    In = 4'b0000;
    #10;
    $display("Test 1: In = %b, out = %b", In, out);

    // Test 2: Single input active
    In = 4'b0001;
    #10;
    $display("Test 2: In = %b, out = %b", In, out);

    // Test 3: Multiple inputs active (lower priority input first)
    In = 4'b1010;
    #10;
    $display("Test 3: In = %b, out = %b", In, out);

    // Test 4: Another multiple inputs active
    In = 4'b1100;
    #10;
    $display("Test 4: In = %b, out = %b", In, out);

    // Test 5: Disable enable
    en = 0;
    #10;
    $display("Test 5: en = 0, In = %b, out = %b", In, out);

    // Test 6: All inputs active
    en = 1;
    In = 4'b1111;
    #10;
    $display("Test 6: In = %b, out = %b", In, out);

    $finish;
  end
endmodule

