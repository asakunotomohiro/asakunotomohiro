package main

import "fmt"

func factorial() {
	var total = 10;
	for ii := 1; 10 > ii; ii++ {
		total *= ii;
	}

	fmt.Printf("%d", total )
}

func main() {
	factorial();	// 3628800
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
