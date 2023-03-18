#!/usr/bin/env bash

string='Hello$World 繰り返し処理(無限ループ).'

tomohiro=1
asakuno1='asakuno'
for (( ;; ))
do
	eval echo \"\$asakuno$tomohiro\"	# asakuno
done


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
