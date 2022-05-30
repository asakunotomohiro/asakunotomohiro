#include <stdio.h>

void separatedCommas() {
	int asakuno[][4] = {
			{111, 121, 131, 141},
			{212, 222, 232, 242},
		};	// この場合は、asakuno[2][4]になる。
	for( int ii = 0; 2 > ii; ii++ ) {
		for( int jj = 0; 4 > jj; jj++ ) {
			printf("配列内容[%d][%d]：%d\n", ii, jj, asakuno[ii][jj]);
				// 配列内容[0][0]：111
				// 配列内容[0][1]：121
				// 配列内容[0][2]：131
				// 配列内容[0][3]：141
				// 配列内容[1][0]：212
				// 配列内容[1][1]：222
				// 配列内容[1][2]：232
				// 配列内容[1][3]：242
		}
	}

//	return 0;
}

void notSeparated() {
	int asakuno[][4] = {
			111, 121, 131, 141,
			212, 222, 232, 242,
		};	// この場合は、asakuno[2][4]になる。
	for( int ii = 0; 2 > ii; ii++ ) {
		for( int jj = 0; 4 > jj; jj++ ) {
			printf("配列内容[%d][%d]：%d\n", ii, jj, asakuno[ii][jj]);
				// 配列内容[0][0]：111
				// 配列内容[0][1]：121
				// 配列内容[0][2]：131
				// 配列内容[0][3]：141
				// 配列内容[1][0]：212
				// 配列内容[1][1]：222
				// 配列内容[1][2]：232
				// 配列内容[1][3]：242
		}
	}

//	return 0;
}

void notDataSeparatedCommas() {
	int asakuno[][4] = {
			{111, 121, },
			{212, },
		};	// この場合は、asakuno[2][4]になる。
	for( int ii = 0; 2 > ii; ii++ ) {
		for( int jj = 0; 4 > jj; jj++ ) {
			printf("配列内容[%d][%d]：%d\n", ii, jj, asakuno[ii][jj]);
				// 配列内容[0][0]：111
				// 配列内容[0][1]：121
				// 配列内容[0][2]：0
				// 配列内容[0][3]：0
				// 配列内容[1][0]：212
				// 配列内容[1][1]：0
				// 配列内容[1][2]：0
				// 配列内容[1][3]：0
		}
	}

//	return 0;
}

void notDatanotSeparated() {
	int asakuno[][4] = {	// 値を中途半端に代入する場合の不適切な初期化方法(原因は、配列要素を省略したのが原因)。
			111, 121,
			212,
		};	// この場合は、asakuno[1][4]になる。	←☆1行分のみ作られる。
	for( int ii = 0; 2 > ii; ii++ ) {
		for( int jj = 0; 4 > jj; jj++ ) {
			printf("配列内容[%d][%d]：%d\n", ii, jj, asakuno[ii][jj]);
				// 配列内容[0][0]：111
				// 配列内容[0][1]：121
				// 配列内容[0][2]：212
				// 配列内容[0][3]：0
				// 配列内容[1][0]：-371544608	←☆ここ以降存在しない配列場所を指し示す(配列にもなっていない)。
				// 配列内容[1][1]：32766
				// 配列内容[1][2]：-871956280
				// 配列内容[1][3]：1035650404
		}
	}

//	return 0;
}

void notDatanotSeparatedTrue() {
	int asakuno[2][4] = {	// 中途半端な代入をする場合は、要素数を明記する必要がある。
			111, 121,
			212,
		};	// この場合は、asakuno[2][4]になる。
	for( int ii = 0; 2 > ii; ii++ ) {
		for( int jj = 0; 4 > jj; jj++ ) {
			printf("配列内容[%d][%d]：%d\n", ii, jj, asakuno[ii][jj]);
				// 配列内容[0][0]：111
				// 配列内容[0][1]：121
				// 配列内容[0][2]：212
				// 配列内容[0][3]：0
				// 配列内容[1][0]：0
				// 配列内容[1][1]：0
				// 配列内容[1][2]：0
				// 配列内容[1][3]：0
		}
	}

//	return 0;
}

void noDatanotSeparate() {
	int asakuno[2][4] = {};	// 0で補われる。
	for( int ii = 0; 2 > ii; ii++ ) {
		for( int jj = 0; 4 > jj; jj++ ) {
			printf("配列内容[%d][%d]：%d\n", ii, jj, asakuno[ii][jj]);
			// 配列内容[0][0]：0
			// 配列内容[0][1]：0
			// 配列内容[0][2]：0
			// 配列内容[0][3]：0
			// 配列内容[1][0]：0
			// 配列内容[1][1]：0
			// 配列内容[1][2]：0
			// 配列内容[1][3]：0
		}
	}

//	return 0;
}

int main()
{
	char *title = "2次元配列";
	printf("ここでは、%sの勉強をする。\n", title);	// ここでは、2次元配列の勉強をする。

	separatedCommas();
	notSeparated();
	notDataSeparatedCommas();
	notDatanotSeparated();
	notDatanotSeparatedTrue();
	noDatanotSeparate();

	return 0;
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=c noexpandtab: */
