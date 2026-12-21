Logic is unsigned
* **Integer** is a logic\[31:0], but it is signed
* **bit** is unsigned. bit\[31:0] is a bit vector
* **byte** is a signed bit\[7:0] 
* **shortint** is a signed bit\[15:0]
* **int** is a signed bit\[31:0]
* **logint** is a signed bit\[63:0]
* **reg** obsolete

Integers are:

![[data_types.png]]

**Example**:
* 7’b1100111
* 16’b0001_1101_1100_0101
* 16’hD3F7
* 12’h5E
* -5’sd14

A **simple format** example -> d = 89; 
This example represents a signed **int** in base 10. 

There are non-synthetizable data types (for test-bench only):
* **real**: double precision float (64 bits)
- **shortreal**: single precision float (32 bits)
- **time**: 4-states 32 bits for time representation
- **realtime**: time, but 64 bits
- **string**:  ASCII bytes array

Key words **single** and **unsigned** modify the data type.
Example:
* logic signed\[15:0] varLogic;
* int unsigned varInt;

**Initialize** 
A default value for a 4-state variable is X, while for a 2-states is 0.
A variable can be initialized in the declaration (in-line)
* int numero = 5; 
Vectors can use sub-fields:
* logic \[3:0]\[7:0] d;
	* |\[0]\[7:0] | \[1]\[7:0] |\[2]\[7:0]|\[3]\[7:0]|

Continue: [[Modeling]].