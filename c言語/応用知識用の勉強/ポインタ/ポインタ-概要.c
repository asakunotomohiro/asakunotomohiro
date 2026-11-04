#include <stdio.h>

int main()
{
	char *title = "ポインタ";
	printf("ここでは、%sの勉強をする。\n", title);

	int asakuno = 20220530;
	int *pasakuno;

	printf("asakuno ：%d--->%p\n", asakuno, &asakuno);
	pasakuno = &asakuno;
	printf("pasakuno：%d--->%p\n", *pasakuno, pasakuno);

	int tomohiro = 20220601;
	int *ptomohiro = &tomohiro;
	printf("tomohiro ：%d--->%p\n", tomohiro, &tomohiro);
	printf("ptomohiro：%d--->%p\n", *ptomohiro, ptomohiro);

	return 0;
}

/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=c noexpandtab: */
