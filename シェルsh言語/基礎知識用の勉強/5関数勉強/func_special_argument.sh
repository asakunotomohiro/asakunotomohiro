#!/usr/bin/env bash

string='Hello$World 特殊パラメータ.'


asakuno_dollar_atmark()
(
	sub='特殊引数(すべての引数を右から左に引き継ぐ)'
	echo "$@"	# 朝来野 智博 asakuno 朝来野 tomohiro 智博
)
asakuno_dollar_atmark '朝来野 智博' asakuno 朝来野 tomohiro 智博

echo '-------------------------------'

asakuno_dollar_asterisk()
(
	sub='特殊引数(すべての引数を1つに連結)'
	echo "$*"	# 朝来野 智博 asakuno 朝来野 tomohiro 智博
)
asakuno_dollar_asterisk '朝来野 智博' asakuno 朝来野 tomohiro 智博

echo '-------------------------------'

asakuno_dollar_wellsign1()
(
	sub='特殊引数(引数の個数を得る1)'
	echo $#	# 5
	shift
	echo $#	# 4
)
asakuno_dollar_wellsign1 '朝来野 智博' asakuno 朝来野 tomohiro 智博

asakuno_dollar_wellsign2()
(
	sub='特殊引数(引数の個数を得る2)'
	echo $#	# 0
)
asakuno_dollar_wellsign2




exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
