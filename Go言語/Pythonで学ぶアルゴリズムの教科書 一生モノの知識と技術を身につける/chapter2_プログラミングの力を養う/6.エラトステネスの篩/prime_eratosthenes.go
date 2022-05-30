package main

import "fmt"

func prime_eratosthenes( num int) {
	var count = 10;
	for ii := 0; 100 > ii; ii++ {
		fmt.Printf("%3d", ii);
		count--;
		if count == 0 {
			fmt.Println("");
			count = 10;
		}
	}
}

func main() {
	prime_eratosthenes(10);
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
