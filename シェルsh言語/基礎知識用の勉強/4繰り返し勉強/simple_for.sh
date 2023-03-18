#!/usr/bin/env bash

string='Hello$World 繰り返し処理.'

ans=1
asakuno=(asakuno tomohiro study シェルの勉強 '\\\' '???')
#for tomohiro in "$asakuno"	←☆1つ目のみ取り出す。
#for tomohiro in $asakuno	←☆1つ目のみ取り出す。
#for tomohiro in (asakuno tomohiro study シェルの勉強 '\\\' '???')	←☆丸括弧が原因でエラーになる。
for tomohiro in asakuno tomohiro study '\\\' シェルの勉強 'a b c' '???'
do
	echo "${ans}つ目：${tomohiro}"
	ans=`expr $ans + 1`	# "$ans"記述が吉？
	# 以下、出力結果。
#		1つ目：asakuno
#		2つ目：tomohiro
#		3つ目：study
#		4つ目：\\\
#		5つ目：シェルの勉強
#		6つ目：a b c
#		7つ目：???
done

echo '-----------------------'

ans=1
for file in *
do
	echo "${ans}つ目：${file}"
	ans=`expr $ans + 1`	# "$ans"記述が吉？
	# 以下、出力結果。
#		1つ目：README.md
#		2つ目：helloWorld.sh
#		3つ目：基礎知識用の勉強
done

echo '-----------------------'

sum=0
ii=0
while [ "$ii" -le 10 ]
do
	sum=`expr "$sum" + "$ii"`
	ii=`expr "$ii" + 1`
done
echo "繰り返し条件後の結果：$sum"	# 55

echo '-----------------------'

sum=0
ii=0
until [ "$ii" -gt 10 ]
do
	sum=`expr "$sum" + "$ii"`
	ii=`expr "$ii" + 1`
done
echo "繰り返し条件後の結果：$sum"	# 55

exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
