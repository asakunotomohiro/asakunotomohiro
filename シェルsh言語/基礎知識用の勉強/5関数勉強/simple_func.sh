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


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
