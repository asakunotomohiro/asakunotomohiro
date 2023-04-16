#!/usr/bin/env bash

string='Hello$World 関数.'

(
	subfunc='サブシェル'
	echo "正確にはサブシェルという($subfunc)。"	# 正確にはサブシェルという(サブシェル)。
)

echo "サブシェルを抜けた($subfunc)。"	# サブシェルを抜けた()。

echo '------------------------------'

{
	groupfunc='グループコマンド'
	echo "グループシェル($groupfunc)。"	# グループシェル(グループコマンド)。
}

echo "グループシェルを抜けた($groupfunc)。"	# グループシェルを抜けた(グループコマンド)。

echo '------------------------------'

asakuno()
{
	func='シェル関数'
	echo "Hello $func."	# Hello シェル関数.
	return 9
}
echo "main関数($func)。"	# main関数()。	←☆先に呼び出したから無影響のようだ。
asakuno	# 関数呼び出し。
echo $?	# 9
echo "main関数($func)。"	# main関数()。	←☆あとから呼び出すことで影響する。


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
