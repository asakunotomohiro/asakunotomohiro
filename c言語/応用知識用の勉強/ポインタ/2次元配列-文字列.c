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

void stringStrong(char **asakuno) {
	printf("引数のアドレス：%p\n", asakuno);	// 0x7ffeeeb5bf20
	for( int ii = 0; 3 > ii; ii++ ) {
		printf("文字列：%s\n", asakuno[ii]);
	}

//	return 0;
}

int main()
{
	char *title = "2次元配列";
	printf("ここでは、%sの勉強をする。\n", title);	// ここでは、2次元配列の勉強をする。

	char *asakuno[] = {
			"abcdefg",
			"朝来野",
			"朝来野智博",
		};
	printf("文字列配列先頭：%p\n", asakuno);	// 0x7ffeeeb5bf20

	string();
	stringStrong(asakuno);

	return 0;
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=c noexpandtab: */
