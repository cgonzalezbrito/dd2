// Test del sumador de 8 bits con acarreo de salida
module test_sum_8_bits; // Modulo sin puertos
	timeunit 10ns; // Valor de la unidad de tiempo
	timeprecision 10ps; // Precision

	bit [7:0] A; // Declaracion de señales
	bit [7:0] B;
	logic [7:0] S;
	logic C_out;

	sum_8_bits dut (.*); // Emplazamiento del DUT

	initial begin
		$dumpfile("sum_8_bits.vcd");      // nombre del fichero de ondas
		$dumpvars(0, test_sum_8_bits);    // 0 = todos los niveles de jerarquía
	end

	initial // Equivale a un proceso VHDL pero...
	begin // ...acaba cuando se ejecuta la ultima sentencia
			A <= 8'd0; // Valores iniciales
			B <= 8'd0;
		#100	A <= 8'd27; // Cambia valor en T = 1000 ns
			B <= 8'd12; // 100 * unidad de tiempo
		#100	A <= 8'd103; // Cambia valor en T = 2000 ns
			B <= 8'd9;
		#100	A <= 8'd173; // Cambia valor en T = 3000 ns
			B <= 8'd200;
		#100; // Fin de simulacion en T = 4000 ns
	end
endmodule
