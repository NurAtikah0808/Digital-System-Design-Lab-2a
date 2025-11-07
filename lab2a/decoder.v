module decoder (m, dis);
    input [3:0] m;
    output reg [6:0] dis;

    always @* begin
        case (m)
            4'd0: dis = 7'b0000001;
            4'd1: dis = 7'b1001111;
            4'd2: dis = 7'b0010010;
            4'd3: dis = 7'b0000110;
            4'd4: dis = 7'b1001100;
            4'd5: dis = 7'b0100100;
            4'd6: dis = 7'b0100000;
            4'd7: dis = 7'b0001111;
            4'd8: dis = 7'b0000000;
            4'd9: dis = 7'b0000100;
            default: dis = 7'b1111111;
        endcase
    end
endmodule
