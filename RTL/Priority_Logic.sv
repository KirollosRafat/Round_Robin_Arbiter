module priority_logic #(parameter REQUESTER = 4)(
input logic clk,
input logic reset_n,
input logic en,
input logic [REQUESTER-1:0] In,
output logic [REQUESTER-1:0] out
);

reg [REQUESTER-1:0] out_reg;
integer i;
always_ff@(posedge clk, negedge reset_n)begin

	if(!reset_n)
		out_reg <= {REQUESTER{1'b0}};
	else
		out_reg <= out;
end

always_comb begin
    out = {REQUESTER{1'b0}};
    if (en) begin
        for (i = 0; i < REQUESTER; i = i + 1) begin
            if (In[i]) begin
                out = {{(REQUESTER-1){1'b0}},1'b1} << i;
                break;
            end
        end
    end
end
endmodule