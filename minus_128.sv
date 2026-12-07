module minus_128 (
    input logic [127:0] in,
    output logic [127:0] out
);

//unrolled for loop
logic [127:0] carry;
//bit 0 is a half adder, with in[0] and 1
//bit n is a half adder with in[n] and carry[n-1]
xor(out[0],in[0],1'b1);
and(carry[0],in[0],1'b1);

//
genvar n;

	// Generate for loop to instantiate N times
generate
    for (n = 1; n < 128; n++) begin : gen_ha    // Named block: instances are gen_ha[0].u0, gen_ha[1].u0, ...
        xor(out[n],in[n],carry[n-1]);
        and(carry[n],in[n],carry[n-1]);     // Each copy connects to bit i of every port
    end
endgenerate


// for (int i=1;i<121;i++) begin
//     xor(out[n],in[n],carry[n-1]);
//     and(carry[n],in[n],carry[n-1]);
// end


endmodule