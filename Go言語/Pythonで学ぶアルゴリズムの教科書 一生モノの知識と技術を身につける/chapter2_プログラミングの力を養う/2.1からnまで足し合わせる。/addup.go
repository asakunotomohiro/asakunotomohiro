package main

import "fmt"

func addupFixed() {
	var total = 0;
	for ii := 0; ii <= 10; ii++ {
		total += ii;
	}
	fmt.Println(total);
}

func main() {
	addupFixed();
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
