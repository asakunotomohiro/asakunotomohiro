package main

import "fmt"

func factorialFunc() {
	var total = 10;
	for ii := 1; 10 > ii; ii++ {
		total *= ii;
	}

	fmt.Printf("%d", total )
}

func factorial( num int) int {
	var total = 0;
	if num == 0 {
		total = 1;
	} else {
		total = num * factorial(num - 1);
	}

	return total;
}

func main() {
	//factorialFunc();	// 3628800
	var sum = factorial( 10 );
	fmt.Printf("%d", sum );	// 3628800
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
