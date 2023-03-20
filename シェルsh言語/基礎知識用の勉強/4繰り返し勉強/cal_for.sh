#!/usr/bin/env bash

string='Hello$World 繰り返し処理(指定回数条件あり).'

asakuno=0
for (( ii = 1; ii <= 100; ii++ )) {
	(( asakuno += ii ))
}
echo "合計値：${asakuno}"	# 5050

echo "------"



exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
