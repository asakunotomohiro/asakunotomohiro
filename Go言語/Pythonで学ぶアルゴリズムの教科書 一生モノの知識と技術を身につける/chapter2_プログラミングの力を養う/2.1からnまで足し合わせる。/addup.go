package main

import "fmt"

func addupFixed() {
	var total = 0;
	for ii := 0; ii <= 10; ii++ {
		total += ii;
	}
	fmt.Println("計算式固定の出力結果　　　：", total, "	←☆1から10まで順番に加算。");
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

func addupDevise(number int) (total int) {
	total = (1 + number) * number / 2;

	return total;
}

func main() {
	addupFixed();
	var total = addupArg(10);
	fmt.Println("引数値での計算式の出力結果：", total, "	←☆ルール2");
	total = addupDevise(10);
	fmt.Println("計算式を用いた計算結果　　：", total, "	←☆ルール3");
}
/*
 * 出力結果。
		計算式固定の出力結果　　　： 55 	←☆1から10まで順番に加算。
		引数値での計算式の出力結果： 55 	←☆ルール2
		計算式を用いた計算結果　　： 55 	←☆ルール3
 */

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
