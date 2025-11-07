module lab2a (v, d1, d0);
    input [3:0] v;
    output [6:0] d1, d0;

    wire z;
    wire [3:0] m;
    wire [2:0] a;

    comparator comp (v, 4'b1001, z);    // Compare v > 9
    circuitA cA (v, a);
    circuitB cB (z, d1);                // Tens display

    // Generate ones digit (m)
    mux21 w3 (v[3], 1'b0, z, m[3]);
    mux21 w2 (v[2], a[2], z, m[2]);
    mux21 w1 (v[1], a[1], z, m[1]);
    mux21 w0 (v[0], a[0], z, m[0]);

    decoder dec (m, d0);                // Ones display
endmodule
