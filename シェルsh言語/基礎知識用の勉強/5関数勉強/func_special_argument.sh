#!/usr/bin/env bash

string='Hello$World 特殊パラメータ.'

asakuno_dollar_asterisk()
(
	sub='特殊引数(すべての引数を1つに連結)'
	echo "$*"	# 朝来野 智博 asakuno 朝来野 tomohiro 智博
)
asakuno_dollar_asterisk '朝来野 智博' asakuno 朝来野 tomohiro 智博


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
