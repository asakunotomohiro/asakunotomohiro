package main

import "fmt"

func prime_eratosthenes() {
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

func primeEratosthenesOut( table [10*10]int ) {
	// 表の表示。
	const maxLen = len(table);
	var count = 10;
	for ii := 0; maxLen > ii; ii++ {
		if table[ii] == 999 {
			fmt.Printf("  /");
		} else {
			fmt.Printf("%3d", table[ii]);
		}
		count--;
		if count == 0 {
			fmt.Println("");
			count = 10;
		}
	}
}

func primeEratosthenesOutSlice( table []int ) {
	// 表の表示。
	//const maxLen = len(table);
	var count = 10;
	//for ii := 0; maxLen > ii; ii++ {
	for ii := 0; len(table) > ii; ii++ {
		if table[ii] == 999 {
			fmt.Printf("／,");
		} else {
			fmt.Printf("%2d,", table[ii]);
		}
		count--;
		if count == 0 {
			fmt.Println("");
			count = 10;
		}
	}
}

func tableCreate( table [10*10]int ) {
	// 篩いテーブル作成。
//	for ii := 0; len(table) > ii; ii++ {
//		table[ii] = ii;
//	}
	table[0] = 999;	// falseのつもり。
	table[1] = 999;	// falseのつもり。
}

func tableCreateSlice( table []int ) {
	// 篩いテーブル作成。
	for ii := 0; len(table) > ii; ii++ {
		table[ii] = ii;
	}
	table[0] = 999;	// falseのつもり。
	table[1] = 999;	// falseのつもり。
}

func eratosthenesSieveProcess( table [10*10]int, start int ) {
	// エラトステネスの篩を処理する関数
	const maxLen = len(table);
	fmt.Printf("%dの倍数をふるい落とす。", start);
	for ii := start + start; maxLen > ii; ii+=start {
		table[ii] = 999;
	}
}

func eratosthenesSieveProcessSlice( table []int, start int ) {
	// エラトステネスの篩を処理する関数
	//const maxLen = len(table);
	fmt.Printf("%dの倍数をふるい落とす。\n", start);
	//for ii := start + start; maxLen > ii; ii+=start {
	for ii := start + start; len(table) > ii; ii+=start {
		table[ii] = 999;
	}
}

func main() {
	//prime_eratosthenes();
	var table = [10*10]int {0};
	//tableCreate(table);	// テーブル作成。
	tableCreateSlice(table[:]);	// テーブル作成。
	//primeEratosthenesOut(table);	// テーブル表示。
	primeEratosthenesOutSlice(table[:]);	// テーブル表示。
	for ii := 2; 11 > ii; ii++ {
		if table[ii] == 999 {
			continue;
		}
		fmt.Println("------------------");
		//eratosthenesSieveProcess(table, ii);	// 篩に掛ける。
		eratosthenesSieveProcessSlice(table[:], ii);	// 篩に掛ける。
		//primeEratosthenesOut(table);	// テーブル表示。
		primeEratosthenesOutSlice(table[:]);	// テーブル表示。
	}
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
