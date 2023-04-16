#!/usr/bin/env bash

string='Hello$World 条件判断.'


#	以下、if文のみ。
if [ "$string" == 'Hello$World 条件判断.' ]
then
	echo "${string}"	# Hello$World 条件判断.
fi


# 以下、elif文。
asakuno='朝来野'
if [ "$asakuno" == 'asakuno' ]
then
	echo "if文：${asakuno}"
elif [ "$asakuno" == '朝来野' ]
then
	echo "elif文：${asakuno}"	# 朝来野
fi


# 以下、else文。
asakuno='朝来野'
if [ "$asakuno" == 'asakuno' ]
then
	echo "if文：${asakuno}"
elif [ "$asakuno" == 'tomohiro' ]
then
	echo "elif文：${asakuno}"
else
	echo "else文：${asakuno}"	# 朝来野
fi

# 以下、test文言を使った条件文。
unset asakuno
tomohiro='智博'
if test "$asakuno" = '朝来野'; then
	echo "$asakuno"
elif test "$tomohiro" = '智博'; then
	echo "$tomohiro"	# 智博
else
	echo 'その他'
fi


# 以下、条件文にコマンドを埋め込むことも可能。
if who = 'asakuno'
then
	echo 'asakunoがログイン'
	# 以下、出力結果。
	#	asakunotomohiro tty??    Mar 10 13:57	←☆whoコマンド実行結果まで出力される。
	#	asakunoがログイン
fi

if who | grep '^asakuno' > /dev/null
then
	echo 'asakunoがログイン'
	# 以下、出力結果。	←☆whoコマンド結果をブラックホールに投げた。
	#	asakunoがログイン
fi

if who | grep -q '^asakuno'
then
	echo 'asakunoがログイン'
	# 以下、出力結果。	←☆grepコマンド結果を抑止。
	#	asakunoがログイン
fi


# 以下、条件式の評価[[]]
asakuno='あさくの'
if [[ "$asakuno" == '朝来野' ]]
then
	echo "if：$asakuno"
elif [[ "$asakuno" == 'あさくの' ]]
then
	echo "elif：$asakuno"	# あさくの
fi


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
