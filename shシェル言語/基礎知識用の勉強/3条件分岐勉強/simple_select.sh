#!/usr/bin/env bash

string='Hello$World 条件判断.'


# 以下、select文(他言語ではswitch文という)。
select cmd in asakuno tomohiro who
do
	case $cmd in
		asakuno)
			echo 'asakunoを選択'
			;;
		tomohiro)
			echo 'tomohiroを選択'
			;;
		who)
			echo '私は誰だ？'
			;;
		*)
			echo 'その他'
			;;
		esac
			echo	# 空行
done


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
