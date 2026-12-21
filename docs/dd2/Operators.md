Operadores de desplazamiento:
- Lógico: <<, >> (rellena con 0)
- Aritmético:
<<< (rellena con 0)
>>> (rellena con 0, si resultado es
unsigned o con bit de signo, si es
signed)
- Con asignación: <<=, >>=, <<<=,
>>>=
Operador de selección:
- (condición) ? si true : si false;
aritméticos:
- Binarios: suma, +; resta, -; producto, *; división, /; exponente, **;
módulo, %
- Unarios: +, -, incremento, ++; decremento, --
- Con asignación: =, +=, -=, *=, /=, %=
lógicos:
- not, !; and, &&; or, ||
bitwise:
- not, ~; and, &; or, |; xor, ^; nand, ~&; nor, ~|; xnor, ~^
- con asignación: &=, |=, ^=
de reducción:
- and, &; or, |; xor, ^

Comparación de igualdad:
== (puede resultar unknown)
=== (incluye X y Z)
==? (X y Z son comodines)
Comparación de desigualdad:
!= (puede resultar unknown)
!== (incluye X y Z)
!=? (X y Z son comodines)
Comparación:
mayor, >; menor, <; mayor o igual, >=; menor o igual, <=