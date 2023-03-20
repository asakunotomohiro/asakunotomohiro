#!/usr/bin/env bash
# 計算方法。
#	今回は、引数を必ずシングルクォートで囲む必要がある(そうしなければ、引数と認識してくれない)。

unset ans
let 'ans = 1 + 2'	# 加算。
echo "加算結果：${ans}"

unset ans
let 'ans = 5 - 1'
echo "減算結果：${ans}"

unset ans
let 'ans = 9 * 8'	# エスケープ不要なのは便利。
echo "乗算結果：${ans}"

unset ans
let 'ans = 7 / 3'
echo "除算結果：${ans}"

unset ans
let ans=7%3
echo "剰余結果：${ans}"

let '1 > 3'
echo $?	# 1

let '1 < 3'
echo $?	# 0


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
