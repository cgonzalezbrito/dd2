This document is an intent for take notes as an phd of my systemverilog class.

**Origins:** Verilog was created by *Gateway Design Automation*, then, *IEEE* normalized as *IEEE Std 1364-1995*.
Verilog now is part of **SystemVerilog**. Last revision was released in 2023.

Design block -----> Verilog block

				**Subsystem**
				module
	Inputs------>...      ----------> outputs
				 endmodule


Interface:

	module sum_8_bits (Module name) (
		input logic    [7:0] A,
		input logic    [7:0] B,       (Ports)
		output logic [7:0] S,
		output logic C_out
	)
	
		always_comb
			{C_out, S} = A + B;
		
	endmodule: sum_8_bits

It is case sensitive, comments exactly as in C, C++

**Logic** can be 0, 1, X  or Z. Vectors are logic\[size\]
**Concatenate** = {vector_0, vector_1}

More in [[Data Types]].

For modeling: [[Modeling]]

Operators: [[Operators]]

Xezim tutorial: [[TUTORIAL_en]]
