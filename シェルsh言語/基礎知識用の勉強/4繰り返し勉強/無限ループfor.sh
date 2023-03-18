#!/usr/bin/env bash

string='Hello$World 繰り返し処理(無限ループ).'

tomohiro=1
asakuno1='asakuno'
for (( ;; ))
do
	eval echo \"\$asakuno$tomohiro\"	# asakuno
done

#for asakuno in `seq inf`	←☆この無限ループは無限ループではない(seqによって数字が出力されるのは内部で行われるだけで変数に代入されない)。
#do
#	echo "出力：$asakuno"
#done

exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
