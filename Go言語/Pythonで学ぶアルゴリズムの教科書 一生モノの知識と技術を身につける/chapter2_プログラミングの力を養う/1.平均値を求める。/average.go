package main

import "fmt"

func main() {
	var score = [...]int {70, 98, 92, 88, 64};
	var total = 0;
	var count = len(score);

	for ii := 0;  count > ii; ii++ {
		total += score[ii];
	}
	// var average = float64(total) / len(count);	←☆型が異なるという理由でエラーになる。
	var average = float64(total) / float64(count);

	fmt.Println("合格点", total);	// 合格点 412
	fmt.Println("平均点", average);	// 平均点 82.4
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
