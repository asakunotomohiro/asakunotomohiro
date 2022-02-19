package main

import "fmt"

func prime() {
	for ii := 2; 101 > ii; ii++ {
		var half = ii / 2;	// 商を求める。
		var flag = true;
		for jj := 2; half >= jj; jj++ {
			if (ii % jj) == 0 {
				// 剰余算にて、割り切れるならば、出力対象外にする。
				flag = false;
				break;
			}
		}
		if flag == true {
			fmt.Printf("%d,", ii )
		}
	}
}

func main() {
	prime();
}
/*
 * 出力結果。
	2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,
 */

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
