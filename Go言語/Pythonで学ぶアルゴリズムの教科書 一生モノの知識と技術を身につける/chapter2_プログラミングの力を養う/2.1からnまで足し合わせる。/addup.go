package main

import "fmt"

func addupFixed() {
	var total = 0;
	for ii := 0; ii <= 10; ii++ {
		total += ii;
	}
	fmt.Println(total);
}

func addupArg(number int) (total int) {
//	if number == 0 {
//		fmt.Println("引き数値必須");
//	}
	for ii := 0; ii <= number; ii++ {
		total += ii;
	}

	return total;
}

func main() {
	// addupFixed();
	var total = addupArg(10);
	fmt.Println(total);
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
