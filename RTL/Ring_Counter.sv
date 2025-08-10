module ring_counter #(parameter REQUESTER = 4)
(
input logic clk,
input logic reset_n,
output logic [REQUESTER - 1 : 0] Count
);


logic [REQUESTER - 1 : 0] counter;

always_ff@(posedge clk, negedge reset_n)begin //Asynchronous Active Low Reset
	if(~reset_n)begin 
		counter <= {1'b1,{(REQUESTER-1){1'b0}}}; // Initialize the MSB register with 1 and the rest with 0's
	end
	else begin
		counter <= {counter[0],counter[(REQUESTER - 1):1]}; // Taking the LSB register value fed into the MSB register
	end
end

assign Count = counter;

endmodule
