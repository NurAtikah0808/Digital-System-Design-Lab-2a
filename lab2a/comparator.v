module comparator (a, b, z);
    input [3:0] a, b;
    output reg z;

    always @* begin
        if (a > b)
            z = 1;
        else
            z = 0;
    end
endmodule
