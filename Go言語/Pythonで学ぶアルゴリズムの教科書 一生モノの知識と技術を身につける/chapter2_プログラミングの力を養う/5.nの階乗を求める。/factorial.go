package main

import "fmt"

func factorial1( num int) {
	for ii := 1; 10 > ii; ii++ {
		num *= ii;
	}

	fmt.Println( num );
}

func factorial2( num int) int {
	var total = 0;
	if num == 0 {
		total = 1;
	} else {
		total = num * factorial2(num - 1);
	}

	return total;
}

func main() {
	factorial1(10);	// 3628800
	var sum = factorial2( 10 );
	fmt.Printf("%d", sum );	// 3628800
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
