module mux_2_to_1(input sel,a,b,output y);
assign y=~sel&a|sel&b;
endmodule
