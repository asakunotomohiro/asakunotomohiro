package main

import "fmt"

func kuku1(number1 int, number2 int) {
	for ii := 1; number1 >= ii; ii++ {
		for jj := 1; number2 >= jj; jj++ {
			fmt.Printf("%2dx%2d=%3d\n", ii, jj, ii * jj)
		}
	}
}

func kuku2(number1 int, number2 int) {
	for ii := 1; number1 >= ii; ii++ {
		for jj := 1; number2 >= jj; jj++ {
			fmt.Printf(" %dx%d=%2d", ii, jj, ii * jj)
		}
		fmt.Println("")
	}
}

func kuku3(number1 int, number2 int) {
	for ii := 1; number1 >= ii; ii++ {
		for jj := 1; number2 >= jj; jj++ {
			// fmt.Printf(" %dx%d=%2d", ii, jj, ii * jj)
			fmt.Printf("%3d", ii * jj)
		}
		fmt.Println("")
	}
}

func main() {
	fmt.Print("以下、意味なく縦に並ぶ。\n")
	kuku1(9, 9);
	fmt.Print("\n以下、ある程度で改行する。\n")
	kuku2(9, 9);
	fmt.Print("\n以下、九九表。\n")
	kuku3(9, 9);
	fmt.Print("\n以上。")
}
/*
 * 出力結果。
		 1x 1=  1
		 1x 2=  2
		 1x 3=  3
		 1x 4=  4
		 1x 5=  5
		 1x 6=  6
		 1x 7=  7
		 1x 8=  8
		 1x 9=  9
		 2x 1=  2
		 2x 2=  4
		 2x 3=  6
		 2x 4=  8
		 2x 5= 10
		 2x 6= 12
		 2x 7= 14
		 2x 8= 16
		 2x 9= 18
		 3x 1=  3
		 3x 2=  6
		 3x 3=  9
		 3x 4= 12
		 3x 5= 15
		 4x 6= 18
		 3x 7= 21
		 3x 8= 24
		 3x 9= 27
		 4x 1=  4
		 4x 2=  8
		 4x 3= 12
		 4x 4= 16
		 4x 5= 20
		 4x 6= 24
		 4x 7= 28
		 4x 8= 32
		 4x 9= 36
		 5x 1=  5
		 5x 2= 10
		 5x 3= 15
		 5x 4= 20
		 5x 5= 25
		 5x 6= 30
		 5x 7= 35
		 5x 8= 40
		 5x 9= 45
		 6x 1=  6
		 6x 2= 12
		 6x 3= 18
		 6x 4= 24
		 6x 5= 30
		 6x 6= 36
		 6x 7= 42
		 6x 8= 48
		 6x 9= 54
		 7x 1=  7
		 7x 2= 14
		 7x 3= 21
		 7x 4= 28
		 7x 5= 35
		 7x 6= 42
		 7x 7= 49
		 7x 8= 56
		 7x 9= 63
		 8x 1=  8
		 8x 2= 16
		 8x 3= 24
		 8x 4= 32
		 8x 5= 40
		 8x 6= 48
		 8x 7= 56
		 8x 8= 64
		 8x 9= 72
		 9x 1=  9
		 9x 2= 18
		 9x 3= 27
		 9x 4= 36
		 9x 5= 45
		 9x 6= 54
		 9x 7= 63
		 9x 8= 72
		 9x 9= 81
 */

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=go noexpandtab: */
