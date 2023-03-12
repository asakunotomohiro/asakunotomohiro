#!/usr/bin/env bash

string='Hello$World 繰り返し処理.'

for ii in 0 1 2 3 4 5 6 7 8
do
	for jj in 1 2 3 4 5 6 7 8 9
	do
	printf '%3d' `expr "$ii" + "$jj"`
	done
	echo	# 改行
done
	# 以下、出力結果。
#		  1  2  3  4  5  6  7  8  9
#		  2  3  4  5  6  7  8  9 10
#		  3  4  5  6  7  8  9 10 11
#		  4  5  6  7  8  9 10 11 12
#		  5  6  7  8  9 10 11 12 13
#		  6  7  8  9 10 11 12 13 14
#		  7  8  9 10 11 12 13 14 15
#		  8  9 10 11 12 13 14 15 16
#		  9 10 11 12 13 14 15 16 17


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
