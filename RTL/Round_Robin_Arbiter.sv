
module Round_Robin_Arbiter(
input logic clk,
input logic reset_n,
input logic [3:0] req,
output logic [3:0] grant
);

wire [3:0] tokens;
wire [3:0] prority_out_1, prority_out_2, prority_out_3, prority_out_4; 


ring_counter Ring_Counter(clk,reset_n,tokens);

priority_logic Priority_Logic_1(clk,reset_n,tokens[3],req,prority_out_1);
priority_logic Priority_Logic_2(clk,reset_n,tokens[2],{req[0],req[3:1]},prority_out_2);
priority_logic Priority_Logic_3(clk,reset_n,tokens[1],{req[1],req[0],req[3],req[2]},prority_out_3);
priority_logic Priority_Logic_4(clk,reset_n,tokens[0],{req[0],req[3],req[2],req[1]},prority_out_4);

assign grant[0] = prority_out_1[0] | prority_out_2[3] | prority_out_3[2] | prority_out_4[1];
assign grant[1] = prority_out_1[1] | prority_out_2[0] | prority_out_3[3] | prority_out_4[2];
assign grant[2] = prority_out_1[2] | prority_out_2[1] | prority_out_3[0] | prority_out_4[3];
assign grant[3] = prority_out_1[3] | prority_out_2[2] | prority_out_3[1] | prority_out_4[0];

endmodule