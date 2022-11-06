package main

import (
	"fmt"
	"strconv"
)

func main() {
	fmt.Println("そもそもGo言語に2進数リテラル処理はない。")

	var num = 10              // 10進数を変数に代入	←☆このデータ型は大げさ。
	fmt.Printf("%d\n", num)   // 10	←☆10進数表示。
	fmt.Printf("%08b\n", num) // 00001010	←☆2進数表示。
	fmt.Printf("%b\n", num)   // 1010	←☆2進数表示。

	var bin uint8 = 10        // 2進数用に値を代入
	fmt.Printf("%d\n", bin)   // 10	←☆10進数表示。
	fmt.Printf("%08b\n", bin) // 00001010	←☆2進数表示。

	fmt.Println("以下、10進数を変換する。")
	str := fmt.Sprintf("%b", num)
	fmt.Printf("2進数：%s\n", str) // 1010
	str = fmt.Sprintf("%o", num)
	fmt.Printf("8進数：%s\n", str) // 12
	str = fmt.Sprintf("%x", num)
	fmt.Printf("16進数：%s\n", str) // a

	fmt.Println("以下、10進数を変換する(第2弾)。")
	str = strconv.FormatInt(10, 2)
	fmt.Printf("2進数：%s\n", str) // 1010
	str = strconv.FormatInt(10, 8)
	fmt.Printf("8進数：%s\n", str) // 12
	str = strconv.FormatInt(10, 16)
	fmt.Printf("16進数：%s\n", str) // a
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
