module functions;
	
	integer n;

	function automatic integer fauto(input integer n);
		if(n>1) fauto = n*fauto(n-1);
		else fauto = 1;
	endfunction	

	initial begin
		n = 5;
		$display("Factorial of %0d is %0d", n, fauto(n));
	end

endmodule


/*
Run Script to run the above code in Modelsim

vlib work
vlog function_auto.v
vsim functions
add wave -position insertpoint sim:/functions/*
run -all

*/
