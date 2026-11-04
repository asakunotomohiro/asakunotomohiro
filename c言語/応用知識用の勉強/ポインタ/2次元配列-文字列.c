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
}

void stringstring() {
	char asakuno[] = "asakunotomohiro";	// 配列。
	char *pasakuno = asakuno;	// ポインタ変数に代入。
	printf("通常変数出力　　：%s\n", asakuno);	// 通常変数出力　　：asakunotomohiro
	printf("通常ポインタ出力：%s\n", pasakuno);	// 通常ポインタ出力：asakunotomohiro
	printf("1文字出力：%c\n", *(pasakuno));	// 1文字出力：a	←☆1文字目。
	printf("1文字出力：%c\n", *(pasakuno+1));	// 1文字出力：s	←☆2文字目。
	printf("1文字出力：%c\n", *(pasakuno+13));	// 1文字出力：r	←☆14文字目(最後から2文字目)。
	pasakuno++;	// インクリメント	←☆2文字目に移動。
	printf("1文字出力：%c\n", *(pasakuno));	// 1文字出力：s	←☆2文字目。
	printf("1文字出力：%c\n", asakuno[13]);	// 1文字出力：r	←☆14文字目(最後から2文字目)。配列なので当たり前の結果。

	char tomohiro[] = "朝来野智博";
	char *ptomohiro = tomohiro;
	printf("通常変数出力　　：%s\n", tomohiro);	// 
	printf("通常ポインタ出力：%s\n", ptomohiro);	// 
	printf("1文字出力：%c\n", *(ptomohiro));	// 予想通り文字化けする。
	printf("1文字出力：%c\n", tomohiro[0]);	// 予想通り文字化けする。
}

void stringStrong(char **asakuno) {
	printf("引数のアドレス：%p\n", asakuno);	// 0x7ffeeeb5bf20
	for( int ii = 0; 3 > ii; ii++ ) {
		printf("文字列：%s\n", asakuno[ii]);
	}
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

	//string();
	//stringStrong(asakuno);
	stringstring();

	return 0;
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=c noexpandtab: */
