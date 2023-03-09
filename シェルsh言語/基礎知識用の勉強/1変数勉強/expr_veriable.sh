#!/usr/bin/env bash
# 計算方法。

unset ans
ans=`expr 1 + 2`	# 加算。
echo "加算結果：${ans}"

unset ans
ans=`expr 5 - 1`
echo "減算結果：${ans}"

unset ans
ans=`expr 9 \* 8`	# エスケープさせる必要がある。
echo "乗算結果：${ans}"

unset ans
ans=`expr 7 / 3`
echo "除算結果：${ans}"

unset ans
#ans=`expr 2 \*\* 3`	expr: syntax error
echo "累乗結果：${ans}"

unset ans
ans=`expr 7 % 3`
echo "剰余結果：${ans}"

unset ans
file='asakuno.txt'
ans=`expr "$file" : '.*\(\..*\)'`
echo "拡張子：${ans}"


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
