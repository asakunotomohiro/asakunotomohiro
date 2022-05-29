#include <stdio.h>

void string() {
	char asakuno[][16] = {
			"abcdefg",
			"朝来野",
			"朝来野智博",	// 15バイトある？
		};
	for( int ii = 0; 3 > ii; ii++ ) {
		printf("文字列：%s\n", asakuno[ii]);
	}

//	return 0;
}

void stringStrong() {
	char *asakuno[] = {
			"abcdefg",
			"朝来野",
			"朝来野智博",
		};
	for( int ii = 0; 3 > ii; ii++ ) {
		printf("文字列：%s\n", asakuno[ii]);
	}

//	return 0;
}

int main()
{
	char *title = "2次元配列";
	printf("ここでは、%sの勉強をする。\n", title);	// ここでは、2次元配列の勉強をする。

	//string();
	stringStrong();

	return 0;
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=c noexpandtab: */
