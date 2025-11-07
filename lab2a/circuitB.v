module circuitB (z, dis1);
    input z;
    output reg [6:0] dis1;

    always @* begin
        case (z)
           1'b0: dis1 = 7'b1111111; // blank for 0–9
			1'b1: dis1 = 7'b1001111; // show '1' for 10–15
            default: dis1 = 7'b1111111;
        endcase
    end
endmodule
