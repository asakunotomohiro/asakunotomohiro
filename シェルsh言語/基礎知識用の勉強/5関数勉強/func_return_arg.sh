#!/usr/bin/env bash

string='Hello$World 関数.'

(
	subfunc='サブシェル'
	echo "サブシェルto($subfunc)。"
	#return 8	←☆関数ではないため、戻り値はつけられない。
	#	/Users/asakunotomohiro/study勉強用Githubリポジトリ/シェルsh言語/基礎知識用の勉強/5関数勉強/func_return_arg.sh: 8 行: return: `return' は関数または source されたスクリプト内のみで利用できます
)
echo $?

echo '------------------------------'

asakuno_notarg_ret()
(
	sub='サブシェル'
	echo "関数の${sub}変数"
	return 8	# 戻り値として扱う値。
)
asakuno_notarg_ret	# 関数のサブシェル変数
echo "$?"	# 8

echo '------------------------------'



exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
