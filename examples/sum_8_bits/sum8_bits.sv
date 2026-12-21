// Sumador de 8 bits con acarreo de salida
module sum_8_bits(
	input logic[7:0] A,
	input logic[7:0] B,
	output logic[7:0] S,
	output logic C_out);

	always_comb
		{C_out, S} = A + B;
endmodule : sum_8_bits
