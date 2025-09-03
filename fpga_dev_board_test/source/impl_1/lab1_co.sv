/*
by Carlos Ojeda de Silva, September 3 2025
cojedadesilva@g.hmc.edu
This file transforms a 4 bit signal in the s pins to a hex display (number)
*/


module lab1_co(
	input 	logic	s[3:0],
	output 	logic   number[6:0]
);

logic [6:0] numb;
logic [3:0] ss; //a version of s that is compatible with switch

assign ss[0] = s[0];
assign ss[1] = s[1];
assign ss[2] = s[2];
assign ss[3] = s[3];

always_comb
case(ss) //ABCDEFG         This case has a corresponding list of segments activated to see the expected pattern. note that 1 is off and 0 is on.
0: numb = 7'b0000001;
1: numb = 7'b1001111;
2: numb = 7'b0010010;
3: numb = 7'b0000110;
4: numb = 7'b1001100;
5: numb = 7'b0100100;
6: numb = 7'b0100000;
7: numb = 7'b0001111;
8: numb = 7'b0000000;
9: numb = 7'b0000100;
10: numb = 7'b0001000;
11: numb = 7'b1100000;
12: numb = 7'b0110001;
13: numb = 7'b1000010;
14: numb = 7'b0110000;
15: numb = 7'b0111000;
default: numb = 7'b1111111; //off if not sure
endcase
assign number[0] = numb[0]; //turning the number array into one that can be used for individual pin assignment.
assign number[1] = numb[1];
assign number[2] = numb[2];
assign number[3] = numb[3];
assign number[4] = numb[4];
assign number[5] = numb[5];
assign number[6] = numb[6];
endmodule